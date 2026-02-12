import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    families: Array,
    size: { type: Number, default: 1100 },
    interactive: { type: Boolean, default: true }
  }

  connect() {
    this.selection = null
    this.render()
  }

  render() {
    const size = this.sizeValue
    const cx = size / 2
    const cy = size / 2
    const outerR = size / 2 - 14
    const subgroupR = outerR * 0.62
    const innerR = outerR * 0.38
    const centerR = innerR * 0.55
    const families = this.familiesValue

    const totalNotes = families.reduce((sum, f) =>
      sum + f.subgroups.reduce((s, sg) => s + sg.notes.length, 0), 0)

    const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg")
    svg.setAttribute("viewBox", `0 0 ${size} ${size}`)
    svg.setAttribute("class", "scent-circle-svg")
    svg.style.width = "100%"
    svg.style.maxWidth = `${size}px`
    svg.style.height = "auto"

    const segmentLayer = document.createElementNS("http://www.w3.org/2000/svg", "g")
    const labelLayer = document.createElementNS("http://www.w3.org/2000/svg", "g")
    labelLayer.style.pointerEvents = "none"

    // Calculate proportional family angles
    let currentAngle = -Math.PI / 2
    const familyWeights = families.map(fam => {
      const noteCount = fam.subgroups.reduce((s, sg) => s + sg.notes.length, 0)
      return Math.max(noteCount, 1.5)
    })
    const totalWeight = familyWeights.reduce((s, w) => s + w, 0)

    families.forEach((fam, i) => {
      const familyArc = (familyWeights[i] / totalWeight) * 2 * Math.PI
      const startAngle = currentAngle
      const endAngle = startAngle + familyArc

      // ─── RING 1: Inner family segment ───
      const innerPath = this.arcPath(cx, cy, centerR + 1, innerR, startAngle, endAngle)
      const innerSeg = this.createPath(innerPath, fam.color, "#fff", 2)
      innerSeg.dataset.ring = "family"
      innerSeg.dataset.family = fam.family
      segmentLayer.appendChild(innerSeg)


      // Family label
      const labelAngle = startAngle + familyArc / 2
      const labelR = (centerR + innerR) / 2
      const lx = cx + labelR * Math.cos(labelAngle)
      const ly = cy + labelR * Math.sin(labelAngle)
      const labelDeg = (labelAngle * 180) / Math.PI
      const labelFlip = labelDeg > 0 && labelDeg < 180 ? 180 : 0

      const familyFontSize = size < 500 ? 7 : size < 800 ? 10 : 13
      const label = this.createText(lx, ly, fam.label.toUpperCase(), {
        fill: fam.textColor,
        fontSize: familyFontSize,
        fontWeight: "700",
        letterSpacing: "0.8"
      })
      label.setAttribute("text-anchor", "middle")
      label.setAttribute("transform", `rotate(${labelDeg + labelFlip}, ${lx}, ${ly})`)
      label.dataset.ring = "family-label"
      label.dataset.family = fam.family
      labelLayer.appendChild(label)

      if (this.interactiveValue) {
        innerSeg.style.cursor = "pointer"
        innerSeg.addEventListener("click", (e) => {
          e.stopPropagation()
          this.selectFamily(fam)
        })
        innerSeg.addEventListener("mouseenter", () => {
          if (!this.selection) this.hoverFamily(fam)
          const noteCount = fam.subgroups.reduce((s, sg) => s + sg.notes.length, 0)
          this.showTooltip(fam.label, `${noteCount} notes · ${fam.subgroups.length} subgroups`, fam.color)
        })
        innerSeg.addEventListener("mouseleave", () => {
          if (!this.selection) this.clearHover()
          this.hideTooltip()
        })
      }

      // ─── RING 2 & 3: Subgroups + Notes ───
      let subAngle = startAngle
      const totalSubNotes = fam.subgroups.reduce((s, sg) => s + sg.notes.length, 0)

      fam.subgroups.forEach((sg, si) => {
        const subWeight = Math.max(sg.notes.length, 0.8)
        const subArc = (subWeight / Math.max(totalSubNotes, 1)) * familyArc
        const subEnd = subAngle + subArc

        // Subgroup segment
        const subPath = this.arcPath(cx, cy, innerR + 1, subgroupR, subAngle, subEnd)
        const subSeg = this.createPath(subPath, this.lighten(fam.color, si % 2 === 0 ? 0.12 : 0.0), "#fff", 1.5)
        subSeg.dataset.ring = "subgroup"
        subSeg.dataset.family = fam.family
        subSeg.dataset.subgroup = sg.name
        segmentLayer.appendChild(subSeg)


        // Subgroup label
        const subMidAngle = subAngle + subArc / 2
        const subLabelR = (innerR + subgroupR) / 2
        const slx = cx + subLabelR * Math.cos(subMidAngle)
        const sly = cy + subLabelR * Math.sin(subMidAngle)
        const subDeg = (subMidAngle * 180) / Math.PI
        const subOnLeft = subDeg > 0 && subDeg < 180
        const subRotation = subOnLeft ? subDeg + 180 : subDeg
        const subAnchor = subOnLeft ? "end" : "start"

        const subArcPixels = subArc * subLabelR
        const subFontSize = size < 500 ? 5.5 : size < 800 ? 8 : 10
        if (subArcPixels > 18) {
          const subLabel = this.createText(slx, sly, sg.name, {
            fill: fam.textColor,
            fontSize: subFontSize,
            fontWeight: "600",
            letterSpacing: "0.3"
          })
          subLabel.setAttribute("text-anchor", subAnchor)
          subLabel.setAttribute("transform", `rotate(${subRotation}, ${slx}, ${sly})`)
          subLabel.style.opacity = "0.75"
          subLabel.dataset.ring = "subgroup-label"
          subLabel.dataset.family = fam.family
          subLabel.dataset.subgroup = sg.name
          labelLayer.appendChild(subLabel)
        }

        if (this.interactiveValue) {
          subSeg.style.cursor = "pointer"
          subSeg.addEventListener("click", (e) => {
            e.stopPropagation()
            this.selectSubgroup(fam, sg)
          })
          subSeg.addEventListener("mouseenter", () => {
            if (!this.selection) this.hoverSubgroup(fam, sg)
            this.showTooltip(sg.name, `${sg.notes.length} notes · ${fam.label}`, fam.color)
          })
          subSeg.addEventListener("mouseleave", () => {
            if (!this.selection) this.clearHover()
            this.hideTooltip()
          })
        }

        // ─── RING 3: Individual notes ───
        let noteAngle = subAngle
        sg.notes.forEach((note, j) => {
          const noteArc = subArc / Math.max(sg.notes.length, 1)
          const noteEnd = noteAngle + noteArc

          const notePath = this.arcPath(cx, cy, subgroupR + 1, outerR, noteAngle, noteEnd)
          const noteSeg = this.createPath(notePath, this.lighten(fam.color, 0.25 + (j % 2) * 0.1), "#fff", 0.8)
          noteSeg.dataset.ring = "note"
          noteSeg.dataset.family = fam.family
          noteSeg.dataset.subgroup = sg.name
          noteSeg.dataset.noteId = note.id
          noteSeg.dataset.noteName = note.name
          segmentLayer.appendChild(noteSeg)

          if (this.interactiveValue) {
            noteSeg.style.cursor = "pointer"
            noteSeg.addEventListener("click", (e) => {
              e.stopPropagation()
              this.selectNote(note, fam, sg)
            })
            noteSeg.addEventListener("mouseenter", () => {
              if (!this.selection) this.hoverNote(note, fam, sg)
              this.showTooltip(note.name, `${sg.name} · ${fam.label}`, fam.color)
            })
            noteSeg.addEventListener("mouseleave", () => {
              if (!this.selection) this.clearHover()
              this.hideTooltip()
            })
          }

          // Note label — radial text
          const nMidAngle = noteAngle + noteArc / 2
          const nLabelR = (subgroupR + outerR) / 2 + 2
          const nlx = cx + nLabelR * Math.cos(nMidAngle)
          const nly = cy + nLabelR * Math.sin(nMidAngle)
          const degrees = (nMidAngle * 180) / Math.PI
          const onLeftSide = degrees > 0 && degrees < 180
          const rotation = onLeftSide ? degrees + 180 : degrees
          const anchor = onLeftSide ? "end" : "start"

          const baseFontSize = size < 500 ? 5.5 : size < 800 ? 8 : 10
          const noteFontSize = totalNotes > 50 ? baseFontSize * 0.9 : baseFontSize

          const noteLabel = this.createText(nlx, nly, note.name, {
            fill: fam.textColor,
            fontSize: noteFontSize,
            fontWeight: "500"
          })
          noteLabel.setAttribute("text-anchor", anchor)
          noteLabel.setAttribute("transform", `rotate(${rotation}, ${nlx}, ${nly})`)
          noteLabel.dataset.ring = "note-label"
          noteLabel.dataset.family = fam.family
          noteLabel.dataset.subgroup = sg.name
          noteLabel.dataset.noteId = note.id
          labelLayer.appendChild(noteLabel)

          noteAngle = noteEnd
        })

        subAngle = subEnd
      })

      currentAngle = endAngle
    })

    // Assemble: segments first, then labels on top
    svg.appendChild(segmentLayer)

      // Ring divider circles
      ;[innerR, subgroupR].forEach(r => {
        const ring = document.createElementNS("http://www.w3.org/2000/svg", "circle")
        ring.setAttribute("cx", cx)
        ring.setAttribute("cy", cy)
        ring.setAttribute("r", r)
        ring.setAttribute("fill", "none")
        ring.setAttribute("stroke", "rgba(255,255,255,0.6)")
        ring.setAttribute("stroke-width", "1.5")
        ring.style.pointerEvents = "none"
        svg.appendChild(ring)
      })

    // Center circle — clickable to deselect
    const center = document.createElementNS("http://www.w3.org/2000/svg", "circle")
    center.setAttribute("cx", cx)
    center.setAttribute("cy", cy)
    center.setAttribute("r", centerR)
    center.setAttribute("fill", "#FAFAF8")
    center.setAttribute("stroke", "#E8E6E1")
    center.setAttribute("stroke-width", "1.5")
    center.style.cursor = "pointer"
    center.addEventListener("click", () => this.deselect())
    svg.appendChild(center)
    this.centerEl = center

    // Center text
    const centerFontSize = size < 500 ? 8 : size < 800 ? 12 : 16
    const ct1 = this.createText(cx, cy - 10, "FRAGRANCE", {
      fill: "#8C8C8C", fontSize: centerFontSize * 0.85, fontWeight: "400", letterSpacing: "2"
    })
    ct1.setAttribute("text-anchor", "middle")
    ct1.dataset.centerText = "true"
    svg.appendChild(ct1)
    this.centerText1 = ct1

    const ct2 = this.createText(cx, cy + 12, "WHEEL", {
      fill: "#6C6C6C", fontSize: centerFontSize, fontWeight: "600", letterSpacing: "2.5"
    })
    ct2.setAttribute("text-anchor", "middle")
    ct2.dataset.centerText = "true"
    svg.appendChild(ct2)
    this.centerText2 = ct2

    // Label layer on top
    svg.appendChild(labelLayer)
    this.labelLayer = labelLayer

    // Tooltip
    const tooltip = document.createElement("div")
    tooltip.className = "scent-circle-tooltip"
    tooltip.style.display = "none"
    this.tooltip = tooltip

    // Detail panel (shown on note selection)
    const detailPanel = document.createElement("div")
    detailPanel.className = "scent-circle-detail"
    detailPanel.style.display = "none"
    this.detailPanel = detailPanel

    this.element.innerHTML = ""
    const wrapper = document.createElement("div")
    wrapper.style.position = "relative"
    wrapper.style.display = "inline-block"
    wrapper.style.width = "100%"
    wrapper.style.maxWidth = `${size}px`
    wrapper.appendChild(svg)
    wrapper.appendChild(tooltip)
    wrapper.appendChild(detailPanel)
    this.element.appendChild(wrapper)
    this.svg = svg
  }

  // ─── Hover highlighting (soft dim, no click lock) ───

  hoverFamily(fam) {
    this.softDim()
    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")
    allPaths.forEach(p => {
      if (this.matchFamily(p, fam.family)) { p.style.opacity = "1"; p.style.filter = "none" }
    })
    allTexts.forEach(t => {
      if (this.matchFamily(t, fam.family)) t.style.opacity = "1"
    })
  }

  hoverSubgroup(fam, sg) {
    this.softDim()
    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")
    // Family ring
    allPaths.forEach(p => {
      if (p.dataset.ring === "family" && this.matchFamily(p, fam.family)) { p.style.opacity = "1"; p.style.filter = "none" }
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "family-label" && this.matchFamily(t, fam.family)) t.style.opacity = "1"
    })
    // Subgroup + its notes
    allPaths.forEach(p => {
      if ((p.dataset.ring === "subgroup" || p.dataset.ring === "note") &&
        this.matchSubgroup(p, fam.family, sg.name)) { p.style.opacity = "1"; p.style.filter = "none" }
    })
    allTexts.forEach(t => {
      if ((t.dataset.ring === "subgroup-label" || t.dataset.ring === "note-label") &&
        this.matchSubgroup(t, fam.family, sg.name)) t.style.opacity = "1"
    })
  }

  hoverNote(note, fam, sg) {
    this.softDim()
    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")
    // Family
    allPaths.forEach(p => {
      if (p.dataset.ring === "family" && this.matchFamily(p, fam.family)) { p.style.opacity = "1"; p.style.filter = "none" }
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "family-label" && this.matchFamily(t, fam.family)) t.style.opacity = "1"
    })
    // Subgroup
    allPaths.forEach(p => {
      if (p.dataset.ring === "subgroup" && this.matchSubgroup(p, fam.family, sg.name)) { p.style.opacity = "1"; p.style.filter = "none" }
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "subgroup-label" && this.matchSubgroup(t, fam.family, sg.name)) t.style.opacity = "1"
    })
    // Note
    allPaths.forEach(p => {
      if (p.dataset.ring === "note" && p.dataset.noteId == note.id) { p.style.opacity = "1"; p.style.filter = "saturate(1.2) brightness(1.05)" }
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "note-label" && t.dataset.noteId == note.id) t.style.opacity = "1"
    })
  }

  softDim() {
    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")
    allPaths.forEach(p => {
      p.style.transition = "opacity 0.25s, filter 0.25s"
      p.style.opacity = "0.25"
      p.style.filter = "saturate(0.4)"
    })
    allTexts.forEach(t => {
      t.style.transition = "opacity 0.25s"
      t.style.opacity = "0.15"
    })
  }

  clearHover() {
    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")
    allPaths.forEach(p => {
      p.style.transition = "opacity 0.25s, filter 0.25s"
      p.style.opacity = "1"
      p.style.filter = "none"
    })
    allTexts.forEach(t => {
      t.style.transition = "opacity 0.25s"
      t.style.opacity = t.dataset.ring === "subgroup-label" ? "0.75" : "1"
    })
  }

  // ─── Shared dim/restore helpers (for click selection) ───

  dimAll() {
    this.hideTooltip()
    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")
    allPaths.forEach(p => {
      p.style.transition = "opacity 0.4s, filter 0.4s"
      p.style.opacity = "0.12"
      p.style.filter = "saturate(0.3)"
    })
    allTexts.forEach(t => {
      t.style.transition = "opacity 0.4s"
      t.style.opacity = "0.1"
    })
  }

  highlightPath(el) {
    el.style.opacity = "1"
    el.style.filter = "saturate(1.2) brightness(1.05)"
  }

  highlightLabel(el) {
    el.style.opacity = "1"
  }

  matchFamily(el, family) {
    return el.dataset.family === family
  }

  matchSubgroup(el, family, subgroup) {
    return el.dataset.family === family && el.dataset.subgroup === subgroup
  }

  updateCenter(line1, line2, fam) {
    const sz = this.sizeValue
    this.centerText1.textContent = line1.toUpperCase()
    this.centerText1.setAttribute("fill", fam.textColor)
    this.centerText1.setAttribute("font-size", sz < 800 ? 10 : 14)
    this.centerText2.textContent = line2.toUpperCase()
    this.centerText2.setAttribute("fill", fam.textColor)
    this.centerText2.setAttribute("font-size", sz < 800 ? 8 : 10)
    this.centerEl.setAttribute("fill", fam.color + "30")
    this.centerEl.setAttribute("stroke", fam.color)
  }

  // ─── Select a whole family ───

  selectFamily(fam) {
    // Toggle off if same family
    if (this.selection && this.selection.type === "family" && this.selection.family === fam.family) {
      this.deselect()
      return
    }

    this.selection = { type: "family", family: fam.family }
    this.dimAll()

    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")

    // Highlight: family ring + all its subgroups + all its notes
    allPaths.forEach(p => {
      if (this.matchFamily(p, fam.family)) this.highlightPath(p)
    })
    allTexts.forEach(t => {
      if (this.matchFamily(t, fam.family)) this.highlightLabel(t)
    })

    const noteCount = fam.subgroups.reduce((s, sg) => s + sg.notes.length, 0)
    this.updateCenter(fam.label, `${noteCount} notes`, fam)

    this.showFamilyPanel(fam)
  }

  // ─── Select a subgroup ───

  selectSubgroup(fam, sg) {
    if (this.selection && this.selection.type === "subgroup" &&
      this.selection.family === fam.family && this.selection.subgroup === sg.name) {
      this.deselect()
      return
    }

    this.selection = { type: "subgroup", family: fam.family, subgroup: sg.name }
    this.dimAll()

    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")

    // Highlight: family ring
    allPaths.forEach(p => {
      if (p.dataset.ring === "family" && this.matchFamily(p, fam.family)) this.highlightPath(p)
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "family-label" && this.matchFamily(t, fam.family)) this.highlightLabel(t)
    })

    // Highlight: the subgroup + all its child notes
    allPaths.forEach(p => {
      if ((p.dataset.ring === "subgroup" || p.dataset.ring === "note") &&
        this.matchSubgroup(p, fam.family, sg.name)) {
        this.highlightPath(p)
      }
    })
    allTexts.forEach(t => {
      if ((t.dataset.ring === "subgroup-label" || t.dataset.ring === "note-label") &&
        this.matchSubgroup(t, fam.family, sg.name)) {
        this.highlightLabel(t)
      }
    })

    this.updateCenter(sg.name, `${sg.notes.length} notes · ${fam.label}`, fam)

    this.showSubgroupPanel(fam, sg)
  }

  // ─── Select a single note ───

  selectNote(note, fam, sg) {
    if (this.selection && this.selection.type === "note" && this.selection.noteId === note.id) {
      this.deselect()
      return
    }

    this.selection = { type: "note", family: fam.family, subgroup: sg.name, noteId: note.id }
    this.dimAll()

    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")

    // Family ring
    allPaths.forEach(p => {
      if (p.dataset.ring === "family" && this.matchFamily(p, fam.family)) this.highlightPath(p)
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "family-label" && this.matchFamily(t, fam.family)) this.highlightLabel(t)
    })

    // Subgroup ring
    allPaths.forEach(p => {
      if (p.dataset.ring === "subgroup" && this.matchSubgroup(p, fam.family, sg.name)) this.highlightPath(p)
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "subgroup-label" && this.matchSubgroup(t, fam.family, sg.name)) this.highlightLabel(t)
    })

    // Note — strong highlight
    allPaths.forEach(p => {
      if (p.dataset.ring === "note" && p.dataset.noteId == note.id) {
        p.style.opacity = "1"
        p.style.filter = "saturate(1.4) brightness(1.1)"
        p.setAttribute("stroke", fam.textColor)
        p.setAttribute("stroke-width", "3")
      }
    })
    allTexts.forEach(t => {
      if (t.dataset.ring === "note-label" && t.dataset.noteId == note.id) {
        this.highlightLabel(t)
        t.setAttribute("font-weight", "700")
        t.setAttribute("font-size", parseFloat(t.getAttribute("font-size")) * 1.2)
      }
    })

    // Highlight paired/suggested notes
    const pairedIds = (note.pairings || []).map(p => String(p.id))
    if (pairedIds.length > 0) {
      allPaths.forEach(p => {
        if (p.dataset.ring === "note" && pairedIds.includes(p.dataset.noteId)) {
          p.style.opacity = "1"
          p.style.filter = "saturate(1.1) brightness(1.05)"
          p.setAttribute("stroke", "#FFD700")
          p.setAttribute("stroke-width", "2.5")
          p.classList.add("paired-glow")
        }
      })
      allTexts.forEach(t => {
        if (t.dataset.ring === "note-label" && pairedIds.includes(t.dataset.noteId)) {
          t.style.opacity = "1"
          t.setAttribute("font-weight", "600")
        }
      })
      // Also lightly highlight families that contain paired notes
      const pairedFamilies = new Set()
      allPaths.forEach(p => {
        if (p.dataset.ring === "note" && pairedIds.includes(p.dataset.noteId)) {
          pairedFamilies.add(p.dataset.family)
        }
      })
      pairedFamilies.forEach(pf => {
        if (pf === fam.family) return // already highlighted
        allPaths.forEach(p => {
          if (p.dataset.ring === "family" && p.dataset.family === pf) {
            p.style.opacity = "0.5"
            p.style.filter = "saturate(0.7)"
          }
        })
        allTexts.forEach(t => {
          if (t.dataset.ring === "family-label" && t.dataset.family === pf) {
            t.style.opacity = "0.5"
          }
        })
      })
    }

    this.updateCenter(note.name, sg.name, fam)
    this.showNotePanel(note, fam, sg)
  }

  // ─── Deselect (restore all) ───

  deselect() {
    if (!this.selection) return
    this.selection = null

    const allPaths = this.svg.querySelectorAll("path")
    const allTexts = this.labelLayer.querySelectorAll("text")

    allPaths.forEach(p => {
      p.style.transition = "opacity 0.4s, filter 0.4s"
      p.style.opacity = "1"
      p.style.filter = "none"
      p.classList.remove("paired-glow")
      if (p.dataset.ring === "note") {
        p.setAttribute("stroke", "#fff")
        p.setAttribute("stroke-width", "0.8")
      }
    })
    allTexts.forEach(t => {
      t.style.transition = "opacity 0.4s"
      t.style.opacity = t.dataset.ring === "subgroup-label" ? "0.75" : "1"
      if (t.dataset.ring === "note-label") {
        t.setAttribute("font-weight", "500")
        const baseSize = this.sizeValue < 500 ? 5.5 : this.sizeValue < 800 ? 8 : 10
        const totalNotes = this.familiesValue.reduce((sum, f) =>
          sum + f.subgroups.reduce((s, sg) => s + sg.notes.length, 0), 0)
        t.setAttribute("font-size", totalNotes > 50 ? baseSize * 0.9 : baseSize)
      }
    })

    const sz = this.sizeValue
    const centerFontSize = sz < 500 ? 8 : sz < 800 ? 12 : 16
    this.centerText1.textContent = "FRAGRANCE"
    this.centerText1.setAttribute("fill", "#8C8C8C")
    this.centerText1.setAttribute("font-size", centerFontSize * 0.85)
    this.centerText2.textContent = "WHEEL"
    this.centerText2.setAttribute("fill", "#6C6C6C")
    this.centerText2.setAttribute("font-size", centerFontSize)
    this.centerEl.setAttribute("fill", "#FAFAF8")
    this.centerEl.setAttribute("stroke", "#E8E6E1")

    this.detailPanel.style.display = "none"
  }

  // ─── Detail panels ───

  showFamilyPanel(fam) {
    const subgroupList = fam.subgroups.map(sg =>
      `<span class="detail-char-tag" style="background:${fam.color}33;color:${fam.textColor}">${sg.name} (${sg.notes.length})</span>`
    ).join("")
    const noteCount = fam.subgroups.reduce((s, sg) => s + sg.notes.length, 0)

    this.detailPanel.innerHTML = `
      <div class="detail-name" style="color:${fam.textColor}">${fam.label}</div>
      <div class="detail-meta">${noteCount} notes · ${fam.subgroups.length} subgroups</div>
      <div class="detail-chars">${subgroupList}</div>
      <a href="/scent_notes?scent_family=${fam.family}" class="detail-link" style="color:${fam.textColor}">
        Browse all ${fam.label} notes <span>→</span>
      </a>
      <button class="detail-close" onclick="this.closest('.scent-circle-detail').style.display='none'">×</button>
    `
    this.detailPanel.style.display = "block"
    this.detailPanel.style.borderLeftColor = fam.color
  }

  showSubgroupPanel(fam, sg) {
    const noteList = sg.notes.map(n =>
      `<a href="/scent_notes/${n.slug || n.id}" class="detail-char-tag" style="background:${fam.color}33;color:${fam.textColor};text-decoration:none">${n.name}</a>`
    ).join("")

    this.detailPanel.innerHTML = `
      <div class="detail-route">
        <span class="detail-route-item" style="color:${fam.textColor}">${fam.label}</span>
        <span class="detail-route-sep">›</span>
        <span class="detail-route-item detail-route-active" style="color:${fam.textColor}">${sg.name}</span>
      </div>
      <div class="detail-name" style="color:${fam.textColor}">${sg.name}</div>
      <div class="detail-meta">${sg.notes.length} notes in ${fam.label}</div>
      <div class="detail-chars">${noteList}</div>
      <button class="detail-close" onclick="this.closest('.scent-circle-detail').style.display='none'">×</button>
    `
    this.detailPanel.style.display = "block"
    this.detailPanel.style.borderLeftColor = fam.color
  }

  showNotePanel(note, fam, sg) {
    const chars = (note.chars || []).map(c =>
      `<span class="detail-char-tag" style="background:${fam.color}33;color:${fam.textColor}">${c}</span>`
    ).join("")

    const harmonyColors = {
      complementary: "#4CAF50", contrasting: "#FF9800",
      bridging: "#2196F3", enhancing: "#9C27B0"
    }

    let pairingsHtml = ""
    if (note.pairings && note.pairings.length > 0) {
      const pairingTags = note.pairings.map(p => {
        const hColor = harmonyColors[p.harmonyType] || "#888"
        return `<span class="detail-pairing-tag" data-pairing-id="${p.id}" style="border-color:${hColor};color:${hColor};cursor:pointer" title="${p.harmonyType}">${p.name}</span>`
      }).join("")
      pairingsHtml = `
        <div class="detail-pairings">
          <div class="detail-pairings-label">Pairs well with</div>
          <div class="detail-pairings-list">${pairingTags}</div>
        </div>
      `
    }

    this.detailPanel.innerHTML = `
      <div class="detail-route">
        <span class="detail-route-item" style="color:${fam.textColor}">${fam.label}</span>
        <span class="detail-route-sep">›</span>
        <span class="detail-route-item">${sg.name}</span>
        <span class="detail-route-sep">›</span>
        <span class="detail-route-item detail-route-active" style="color:${fam.textColor}">${note.name}</span>
      </div>
      <div class="detail-name" style="color:${fam.textColor}">${note.name}</div>
      ${note.noteType ? `<div class="detail-meta"><span class="detail-type">${note.noteType} note</span>${note.volatility ? ` · <span>${note.volatility}</span>` : ""}</div>` : ""}
      ${chars ? `<div class="detail-chars">${chars}</div>` : ""}
      ${pairingsHtml}
      <a href="/scent_notes/${note.slug || note.id}" class="detail-link" style="color:${fam.textColor}">
        View full profile <span>→</span>
      </a>
      <button class="detail-close" onclick="this.closest('.scent-circle-detail').style.display='none'">×</button>
    `
    this.detailPanel.style.display = "block"
    this.detailPanel.style.borderLeftColor = fam.color

    // Wire up pairing tag clicks to select that note on the wheel
    this.detailPanel.querySelectorAll("[data-pairing-id]").forEach(tag => {
      tag.addEventListener("click", () => {
        const targetId = tag.dataset.pairingId
        this.selectNoteById(parseInt(targetId))
      })
    })
  }

  // Find a note by ID across all families and select it
  selectNoteById(noteId) {
    for (const fam of this.familiesValue) {
      for (const sg of fam.subgroups) {
        for (const note of sg.notes) {
          if (note.id === noteId) {
            this.selectNote(note, fam, sg)
            return
          }
        }
      }
    }
  }

  createPath(d, fill, stroke, strokeWidth) {
    const el = document.createElementNS("http://www.w3.org/2000/svg", "path")
    el.setAttribute("d", d)
    el.setAttribute("fill", fill)
    el.setAttribute("stroke", stroke)
    el.setAttribute("stroke-width", strokeWidth)
    el.style.transition = "opacity 0.2s"
    return el
  }

  createText(x, y, content, opts = {}) {
    const el = document.createElementNS("http://www.w3.org/2000/svg", "text")
    el.setAttribute("x", x)
    el.setAttribute("y", y)
    el.setAttribute("dominant-baseline", "central")
    el.setAttribute("fill", opts.fill || "#333")
    el.setAttribute("font-size", opts.fontSize || 10)
    el.setAttribute("font-weight", opts.fontWeight || "400")
    if (opts.letterSpacing) el.setAttribute("letter-spacing", opts.letterSpacing)
    el.style.pointerEvents = "none"
    el.style.fontFamily = "'Inter', sans-serif"
    el.textContent = content
    return el
  }

  arcPath(cx, cy, r1, r2, startAngle, endAngle) {
    const x1o = cx + r2 * Math.cos(startAngle)
    const y1o = cy + r2 * Math.sin(startAngle)
    const x2o = cx + r2 * Math.cos(endAngle)
    const y2o = cy + r2 * Math.sin(endAngle)
    const x1i = cx + r1 * Math.cos(endAngle)
    const y1i = cy + r1 * Math.sin(endAngle)
    const x2i = cx + r1 * Math.cos(startAngle)
    const y2i = cy + r1 * Math.sin(startAngle)
    const largeArc = endAngle - startAngle > Math.PI ? 1 : 0
    return `M ${x1o} ${y1o} A ${r2} ${r2} 0 ${largeArc} 1 ${x2o} ${y2o} L ${x1i} ${y1i} A ${r1} ${r1} 0 ${largeArc} 0 ${x2i} ${y2i} Z`
  }

  lighten(hex, amount) {
    const r = parseInt(hex.slice(1, 3), 16)
    const g = parseInt(hex.slice(3, 5), 16)
    const b = parseInt(hex.slice(5, 7), 16)
    const nr = Math.min(255, Math.round(r + (255 - r) * amount))
    const ng = Math.min(255, Math.round(g + (255 - g) * amount))
    const nb = Math.min(255, Math.round(b + (255 - b) * amount))
    return `#${nr.toString(16).padStart(2, "0")}${ng.toString(16).padStart(2, "0")}${nb.toString(16).padStart(2, "0")}`
  }

  showTooltip(title, subtitle, color) {
    if (!this.tooltip) return
    this.tooltip.innerHTML = `<strong>${title}</strong><br><small>${subtitle}</small>`
    this.tooltip.style.display = "block"
    this.tooltip.style.borderLeftColor = color

    this.element.addEventListener("mousemove", this._moveTooltip = (e) => {
      const rect = this.element.getBoundingClientRect()
      this.tooltip.style.left = `${e.clientX - rect.left + 12}px`
      this.tooltip.style.top = `${e.clientY - rect.top - 10}px`
    })
  }

  hideTooltip() {
    if (!this.tooltip) return
    this.tooltip.style.display = "none"
    if (this._moveTooltip) {
      this.element.removeEventListener("mousemove", this._moveTooltip)
    }
  }
}
