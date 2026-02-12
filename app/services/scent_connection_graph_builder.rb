class ScentConnectionGraphBuilder
  # BFS limits per level: center → L1 → L2 → L3 → L4
  CHILDREN_PER_LEVEL = [0, 6, 4, 3, 2].freeze
  MAX_DEPTH = 4
  MAX_NODES = 35
  MIN_SIMILARITY = 0.65
  # Lower threshold for cross-note-type matches (top↔base etc.)
  MIN_SIMILARITY_CROSS_TYPE = 0.40

  # note_type enum values
  NOTE_TYPES = %w[top middle base].freeze

  def initialize(scent_note)
    @center = scent_note
    @all_notes = ScentNote.where.not(abc_profile: [nil, "", "{}", "null"])
                          .select(:id, :name, :scent_family, :note_type, :abc_profile, :slug)
    @profiles = {}
    @note_types = {}
    @all_notes.each do |n|
      @profiles[n.id] = parse_profile(n.abc_profile)
      @note_types[n.id] = n.note_type
    end
    @visited = Set.new
  end

  def build
    return { nodes: [], edges: [] } unless @profiles[@center.id]&.any?

    nodes = []
    edges = []

    queue = [[@center.id, 0]]
    @visited.add(@center.id)
    nodes << node_hash(@center, 0)

    while queue.any? && nodes.size < MAX_NODES
      current_id, level = queue.shift
      next if level >= MAX_DEPTH

      children_limit = CHILDREN_PER_LEVEL[level + 1] || 2
      best = find_diverse_connections(current_id, children_limit)

      best.each do |candidate_id, score|
        break if nodes.size >= MAX_NODES
        next if @visited.include?(candidate_id)
        @visited.add(candidate_id)

        candidate = @all_notes.find { |n| n.id == candidate_id }
        next unless candidate

        nodes << node_hash(candidate, level + 1)
        edges << { source: current_id, target: candidate_id, score: score.round(3) }
        queue << [candidate_id, level + 1]
      end
    end

    { nodes: nodes, edges: edges }
  end

  private

  def parse_profile(abc_profile)
    return {} if abc_profile.blank?
    data = abc_profile.is_a?(String) ? JSON.parse(abc_profile) : abc_profile
    data.transform_values(&:to_f)
  rescue JSON::ParserError
    {}
  end

  def node_hash(note, level)
    {
      id: note.id,
      name: note.name,
      family: note.scent_family,
      noteType: note.note_type&.humanize,
      level: level,
      slug: note.respond_to?(:slug) ? note.slug : note.id,
      abcProfile: @profiles[note.id] || {}
    }
  end

  # Select connections ensuring note-type diversity.
  # For a limit of N, reserve at least 1 slot per note type that differs
  # from the source, then fill remaining slots by best score.
  def find_diverse_connections(note_id, limit)
    profile_a = @profiles[note_id]
    return [] unless profile_a&.any?

    source_type = @note_types[note_id]

    # Score all candidates (use lower threshold to allow cross-type matches)
    all_scored = []
    @profiles.each do |other_id, profile_b|
      next if other_id == note_id || @visited.include?(other_id)
      next unless profile_b.any?

      shared = profile_a.keys & profile_b.keys
      next if shared.size < 1

      sim = cosine_similarity(profile_a, profile_b)
      next if sim < MIN_SIMILARITY_CROSS_TYPE

      all_scored << [other_id, sim, @note_types[other_id]]
    end

    return [] if all_scored.empty?

    # Group by note type
    by_type = all_scored.group_by { |_, _, nt| nt }
    by_type.each_value { |arr| arr.sort_by! { |_, s, _| -s } }

    selected = []

    # First: reserve 1 slot for each note type different from source
    other_types = NOTE_TYPES - [source_type]
    other_types.each do |nt|
      candidates = by_type[nt]
      next unless candidates&.any?
      selected << candidates.shift
    end

    # Fill remaining slots with best scores above the normal threshold
    remaining = limit - selected.size
    if remaining > 0
      leftover = all_scored
        .select { |_, s, _| s >= MIN_SIMILARITY }
        .sort_by { |_, s, _| -s }
      leftover.each do |entry|
        break if selected.size >= limit
        next if selected.any? { |s| s[0] == entry[0] }
        selected << entry
      end
    end

    selected.map { |id, score, _| [id, score] }
  end

  def cosine_similarity(a, b)
    keys = (a.keys | b.keys)
    dot = keys.sum { |k| (a[k] || 0) * (b[k] || 0) }
    mag_a = Math.sqrt(keys.sum { |k| (a[k] || 0)**2 })
    mag_b = Math.sqrt(keys.sum { |k| (b[k] || 0)**2 })
    return 0.0 if mag_a.zero? || mag_b.zero?
    dot / (mag_a * mag_b)
  end
end
