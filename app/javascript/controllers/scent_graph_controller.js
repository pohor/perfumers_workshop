import { Controller } from "@hotwired/stimulus"

const FAMILY_COLORS = {
  citrus: "#F5D76E", fresh: "#A8E6CF", green: "#7BC67E", aquatic: "#87CEEB",
  floral: "#F4A7BB", oriental: "#D4A06A", amber: "#E8B960", gourmand: "#C9956B",
  spicy: "#E07B54", woody: "#A0785A", chypre: "#8BA888", fougere: "#6B9B8A",
  musk: "#C8A2C8"
}

const LEVEL_CONFIG = [
  { radius: 28, opacity: 1.0,  fontSize: 11, showLabel: true,  fontWeight: 700 },
  { radius: 20, opacity: 0.95, fontSize: 10, showLabel: true,  fontWeight: 500 },
  { radius: 15, opacity: 0.80, fontSize: 9,  showLabel: true,  fontWeight: 400 },
  { radius: 11, opacity: 0.65, fontSize: 0,  showLabel: false, fontWeight: 400 },
  { radius: 8,  opacity: 0.50, fontSize: 0,  showLabel: false, fontWeight: 400 }
]

const RING_RADII = [0, 100, 180, 245, 300]

export default class extends Controller {
  static values = {
    graph: Object,
    centerId: Number,
    colors: { type: Object, default: {} }
  }

  connect() {
    this.tooltip = null
    this.draw()
  }

  draw() {
    const { nodes, edges } = this.graphValue
    if (!nodes || nodes.length <= 1) {
      this.element.innerHTML = '<p class="text-muted text-center">Not enough connections to display.</p>'
      return
    }

    const svgSize = 680
    const cx = svgSize / 2
    const cy = svgSize / 2

    // Group nodes by level
    const levels = {}
    nodes.forEach(n => {
      if (!levels[n.level]) levels[n.level] = []
      levels[n.level].push(n)
    })

    // Build adjacency: for each node, find its parent (source in edges)
    const parentOf = {}
    const childrenOf = {}
    edges.forEach(e => {
      parentOf[e.target] = e.source
      if (!childrenOf[e.source]) childrenOf[e.source] = []
      childrenOf[e.source].push(e.target)
    })

    // Assign angular positions
    const positions = {}
    // Center node
    const centerNode = nodes.find(n => n.level === 0)
    if (centerNode) positions[centerNode.id] = { x: cx, y: cy }

    // For level 1+, distribute children around their parent's angle
    this.assignPositions(levels, parentOf, childrenOf, positions, cx, cy)

    // Build edge lookup for highlighting
    const edgeMap = {}
    edges.forEach(e => {
      if (!edgeMap[e.source]) edgeMap[e.source] = []
      if (!edgeMap[e.target]) edgeMap[e.target] = []
      edgeMap[e.source].push(e.target)
      edgeMap[e.target].push(e.source)
    })

    // Render SVG
    let svg = `<svg viewBox="0 0 ${svgSize} ${svgSize}" class="scent-graph-svg" style="width:100%;max-width:${svgSize}px;">`

    // Ring guides
    for (let i = 1; i <= 4; i++) {
      svg += `<circle cx="${cx}" cy="${cy}" r="${RING_RADII[i]}" fill="none" stroke="var(--pw-border-light)" stroke-width="0.5" stroke-dasharray="4 4" />`
    }

    // Edges
    edges.forEach((e, i) => {
      const p1 = positions[e.source]
      const p2 = positions[e.target]
      if (!p1 || !p2) return
      // Quadratic bezier toward center for curved edges
      const midX = (p1.x + p2.x) / 2
      const midY = (p1.y + p2.y) / 2
      const cpX = midX + (cx - midX) * 0.3
      const cpY = midY + (cy - midY) * 0.3
      const sourceNode = nodes.find(n => n.id === e.source)
      const levelOpacity = sourceNode ? LEVEL_CONFIG[Math.min(sourceNode.level, 4)].opacity * 0.4 : 0.2
      svg += `<path d="M ${p1.x} ${p1.y} Q ${cpX} ${cpY} ${p2.x} ${p2.y}"
        fill="none" stroke="var(--pw-text-tertiary)" stroke-width="1.2"
        opacity="${levelOpacity}" data-edge-source="${e.source}" data-edge-target="${e.target}"
        class="scent-graph-edge" />`
    })

    // Nodes (render higher levels first, center on top)
    const sortedNodes = [...nodes].sort((a, b) => b.level - a.level)
    sortedNodes.forEach(n => {
      const pos = positions[n.id]
      if (!pos) return
      const cfg = LEVEL_CONFIG[Math.min(n.level, 4)]
      const color = FAMILY_COLORS[n.family] || "#999"
      const noteTypeLetter = n.noteType ? n.noteType[0] : ""

      // Node circle
      svg += `<circle cx="${pos.x}" cy="${pos.y}" r="${cfg.radius}"
        fill="${color}" opacity="${cfg.opacity}" stroke="white" stroke-width="2"
        class="scent-graph-node" data-node-id="${n.id}" data-slug="${n.slug}"
        data-name="${this.escapeHtml(n.name)}" data-family="${n.family}"
        data-note-type="${n.noteType || ''}" data-level="${n.level}"
        data-abc='${JSON.stringify(n.abcProfile || {})}' style="cursor:pointer;" />`

      // Note type badge (T/M/B)
      if (cfg.radius >= 11 && noteTypeLetter) {
        svg += `<text x="${pos.x}" y="${pos.y + 3}" text-anchor="middle"
          font-size="${Math.max(cfg.radius * 0.6, 7)}" font-weight="700" fill="white"
          pointer-events="none" class="scent-graph-badge">${noteTypeLetter}</text>`
      }

      // Label
      if (cfg.showLabel) {
        const labelY = pos.y + cfg.radius + cfg.fontSize + 3
        svg += `<text x="${pos.x}" y="${labelY}" text-anchor="middle"
          font-size="${cfg.fontSize}" font-weight="${cfg.fontWeight}" fill="var(--pw-text)"
          pointer-events="none" class="scent-graph-label">${this.escapeHtml(this.truncName(n.name, n.level))}</text>`
      }
    })

    svg += `</svg>`

    // Tooltip container
    svg += `<div class="scent-graph-tooltip" style="display:none;"></div>`

    this.element.innerHTML = svg
    this.bindEvents(nodes, edges, edgeMap, positions)
  }

  assignPositions(levels, parentOf, childrenOf, positions, cx, cy) {
    // Level 1: evenly distribute around center
    const l1 = levels[1] || []
    l1.forEach((n, i) => {
      const angle = (i / l1.length) * Math.PI * 2 - Math.PI / 2
      positions[n.id] = {
        x: cx + RING_RADII[1] * Math.cos(angle),
        y: cy + RING_RADII[1] * Math.sin(angle)
      }
    })

    // Level 2+: cluster around parent's angle
    for (let level = 2; level <= 4; level++) {
      const nodesAtLevel = levels[level] || []
      // Group by parent
      const byParent = {}
      nodesAtLevel.forEach(n => {
        const pid = parentOf[n.id]
        if (!byParent[pid]) byParent[pid] = []
        byParent[pid].push(n)
      })

      Object.entries(byParent).forEach(([pid, children]) => {
        const parentPos = positions[parseInt(pid)]
        if (!parentPos) return
        const parentAngle = Math.atan2(parentPos.y - cy, parentPos.x - cx)
        const spread = Math.PI / (level * 2.5)

        children.forEach((n, i) => {
          const offset = (i - (children.length - 1) / 2) * spread / Math.max(children.length - 1, 1)
          const angle = parentAngle + offset
          positions[n.id] = {
            x: cx + RING_RADII[level] * Math.cos(angle),
            y: cy + RING_RADII[level] * Math.sin(angle)
          }
        })
      })
    }
  }

  bindEvents(nodes, edges, edgeMap, positions) {
    const svg = this.element.querySelector("svg")
    const tooltipEl = this.element.querySelector(".scent-graph-tooltip")

    // Click to navigate
    this.element.querySelectorAll(".scent-graph-node").forEach(circle => {
      circle.addEventListener("click", () => {
        const slug = circle.dataset.slug
        if (slug) window.location.href = `/scent_notes/${slug}`
      })

      // Hover: highlight edges + show tooltip
      circle.addEventListener("mouseenter", (e) => {
        const nodeId = parseInt(circle.dataset.nodeId)
        const connected = edgeMap[nodeId] || []

        // Highlight connected edges
        this.element.querySelectorAll(".scent-graph-edge").forEach(edge => {
          const src = parseInt(edge.dataset.edgeSource)
          const tgt = parseInt(edge.dataset.edgeTarget)
          if (src === nodeId || tgt === nodeId) {
            edge.setAttribute("stroke", FAMILY_COLORS[circle.dataset.family] || "#666")
            edge.setAttribute("stroke-width", "2.5")
            edge.setAttribute("opacity", "0.8")
          } else {
            edge.setAttribute("opacity", "0.05")
          }
        })

        // Dim other nodes
        this.element.querySelectorAll(".scent-graph-node").forEach(other => {
          const otherId = parseInt(other.dataset.nodeId)
          if (otherId !== nodeId && !connected.includes(otherId)) {
            other.setAttribute("opacity", "0.2")
          }
        })

        // Show tooltip
        const name = circle.dataset.name
        const family = circle.dataset.family
        const noteType = circle.dataset.noteType
        const abc = JSON.parse(circle.dataset.abc || "{}")
        const abcStr = Object.entries(abc)
          .sort((a, b) => b[1] - a[1])
          .slice(0, 3)
          .map(([k, v]) => `${k}: ${v}%`)
          .join(", ")

        tooltipEl.innerHTML = `
          <strong>${name}</strong><br>
          <span style="color:var(--pw-text-secondary);">${family} · ${noteType || "—"}</span>
          ${abcStr ? `<br><small>${abcStr}</small>` : ""}
        `
        tooltipEl.style.display = "block"
        this.positionTooltip(e, tooltipEl)
      })

      circle.addEventListener("mousemove", (e) => {
        this.positionTooltip(e, tooltipEl)
      })

      circle.addEventListener("mouseleave", () => {
        // Reset edges
        this.element.querySelectorAll(".scent-graph-edge").forEach(edge => {
          const src = parseInt(edge.dataset.edgeSource)
          const srcNode = nodes.find(n => n.id === src)
          const levelOpacity = srcNode ? LEVEL_CONFIG[Math.min(srcNode.level, 4)].opacity * 0.4 : 0.2
          edge.setAttribute("stroke", "var(--pw-text-tertiary)")
          edge.setAttribute("stroke-width", "1.2")
          edge.setAttribute("opacity", String(levelOpacity))
        })
        // Reset nodes
        this.element.querySelectorAll(".scent-graph-node").forEach(other => {
          const lvl = parseInt(other.dataset.level)
          other.setAttribute("opacity", String(LEVEL_CONFIG[Math.min(lvl, 4)].opacity))
        })
        tooltipEl.style.display = "none"
      })
    })
  }

  positionTooltip(event, tooltipEl) {
    const rect = this.element.getBoundingClientRect()
    const x = event.clientX - rect.left + 14
    const y = event.clientY - rect.top - 10
    tooltipEl.style.left = `${x}px`
    tooltipEl.style.top = `${y}px`
  }

  truncName(name, level) {
    const max = level === 0 ? 20 : level === 1 ? 14 : 10
    return name.length > max ? name.substring(0, max - 1) + "…" : name
  }

  escapeHtml(str) {
    return str.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;")
  }
}
