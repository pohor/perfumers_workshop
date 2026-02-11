import { Controller } from "@hotwired/stimulus"

// ABC Scent Family color palette
const FAMILY_COLORS = {
  citrus: "#F4C430",
  floral: "#E88CB4",
  woody: "#8B6914",
  fresh: "#5BC0BE",
  oriental: "#D4763A",
  fougere: "#4A7C59",
  chypre: "#7B8B3A",
  gourmand: "#C4485B",
  aquatic: "#3A7BD5",
  green: "#6ABE45",
  spicy: "#D44B22",
  musk: "#B8A0C8",
  amber: "#C8963A"
}

export default class extends Controller {
  static values = {
    profile: Object,
    size: { type: Number, default: 180 },
    title: { type: String, default: "ABC" },
    subtitle: { type: String, default: "Profile" },
    unit: { type: String, default: "%" }
  }

  connect() {
    this.draw()
  }

  draw() {
    const profile = this.profileValue
    const entries = Object.entries(profile).filter(([, v]) => v > 0).sort((a, b) => b[1] - a[1])
    if (entries.length === 0) return

    const size = this.sizeValue
    const cx = size / 2
    const cy = size / 2
    const outerR = size / 2 - 4
    const innerR = outerR * 0.55
    const total = entries.reduce((s, [, v]) => s + v, 0)

    let svg = `<svg width="${size}" height="${size}" viewBox="0 0 ${size} ${size}" class="donut-chart">`

    // Draw segments
    let startAngle = -90 // start from top
    entries.forEach(([family, value]) => {
      const angle = (value / total) * 360
      const endAngle = startAngle + angle
      const color = FAMILY_COLORS[family] || "#999"

      if (angle >= 359.99) {
        // Full circle
        svg += `<circle cx="${cx}" cy="${cy}" r="${outerR}" fill="${color}" />`
        svg += `<circle cx="${cx}" cy="${cy}" r="${innerR}" fill="white" />`
      } else {
        const path = this.arcPath(cx, cy, outerR, innerR, startAngle, endAngle)
        svg += `<path d="${path}" fill="${color}" stroke="white" stroke-width="1.5" class="donut-segment" data-family="${family}" data-value="${value}" />`
      }
      startAngle = endAngle
    })

    // Inner white circle (donut hole)
    svg += `<circle cx="${cx}" cy="${cy}" r="${innerR}" fill="white" />`

    // Center label
    svg += `<text x="${cx}" y="${cy - 6}" text-anchor="middle" class="donut-center-label" font-size="11" font-weight="bold" fill="#333">${this.titleValue}</text>`
    svg += `<text x="${cx}" y="${cy + 10}" text-anchor="middle" class="donut-center-sub" font-size="9" fill="#777">${this.subtitleValue}</text>`

    svg += `</svg>`

    // Legend
    let legend = `<div class="donut-legend mt-2">`
    entries.forEach(([family, value]) => {
      const color = FAMILY_COLORS[family] || "#999"
      const label = family.charAt(0).toUpperCase() + family.slice(1)
      legend += `<a href="/scent_notes?scent_family=${family}" class="donut-legend-item d-flex align-items-center mb-1">
        <span class="donut-legend-swatch me-2" style="background:${color};width:12px;height:12px;border-radius:2px;display:inline-block;flex-shrink:0"></span>
        <span class="small">${label}</span>
        <span class="small text-muted ms-auto fw-bold">${value}${this.unitValue}</span>
      </a>`
    })
    legend += `</div>`

    this.element.innerHTML = svg + legend

    // Make donut segments clickable
    this.element.querySelectorAll(".donut-segment").forEach(seg => {
      seg.style.cursor = "pointer"
      seg.addEventListener("click", () => {
        window.location.href = `/scent_notes?scent_family=${seg.dataset.family}`
      })
    })
  }

  arcPath(cx, cy, outerR, innerR, startAngle, endAngle) {
    const toRad = (deg) => (deg * Math.PI) / 180
    const cos = Math.cos, sin = Math.sin

    const startOuter = { x: cx + outerR * cos(toRad(startAngle)), y: cy + outerR * sin(toRad(startAngle)) }
    const endOuter = { x: cx + outerR * cos(toRad(endAngle)), y: cy + outerR * sin(toRad(endAngle)) }
    const startInner = { x: cx + innerR * cos(toRad(endAngle)), y: cy + innerR * sin(toRad(endAngle)) }
    const endInner = { x: cx + innerR * cos(toRad(startAngle)), y: cy + innerR * sin(toRad(startAngle)) }

    const largeArc = (endAngle - startAngle) > 180 ? 1 : 0

    return [
      `M ${startOuter.x} ${startOuter.y}`,
      `A ${outerR} ${outerR} 0 ${largeArc} 1 ${endOuter.x} ${endOuter.y}`,
      `L ${startInner.x} ${startInner.y}`,
      `A ${innerR} ${innerR} 0 ${largeArc} 0 ${endInner.x} ${endInner.y}`,
      `Z`
    ].join(" ")
  }
}
