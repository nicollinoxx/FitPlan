import { Controller } from "@hotwired/stimulus"
import "chart.js"

export default class extends Controller {
  static targets = ["canvas"]
  static values = { type: String, labels: Array, series: Array, unit: String }

  connect() {
    this.draw()

    this.observer = new MutationObserver(() => this.draw())
    this.observer.observe(document.documentElement, { attributeFilter: ["data-bs-theme"] })
  }

  disconnect() {
    this.observer.disconnect()
    this.chart.destroy()
  }

  draw() {
    this.chart?.destroy()

    const line = this.typeValue === "line"
    const text = this.#css("--bs-secondary-color")
    const category = { grid: { display: false }, border: { display: false }, ticks: { color: text, maxRotation: 0, autoSkipPadding: 16 } }
    const value = { beginAtZero: true, grid: { color: this.#css("--bs-border-color") }, border: { display: false }, ticks: { color: text, precision: 0 } }

    this.chart = new window.Chart(this.canvasTarget, {
      type: line ? "line" : "bar",
      data: { labels: this.labelsValue, datasets: this.seriesValue.map((serie) => this.#dataset(serie, line)) },
      options: {
        indexAxis: line ? "x" : "y",
        maintainAspectRatio: false,
        interaction: { mode: "index", intersect: false },
        scales: line ? { x: category, y: value } : { x: value, y: category },
        plugins: {
          legend: { display: this.seriesValue.length > 1, labels: { color: this.#css("--bs-body-color"), usePointStyle: true, boxWidth: 8 } },
          tooltip: { callbacks: { label: ({ dataset, parsed }) => `${dataset.label}: ${line ? parsed.y : parsed.x} ${this.unitValue}`.trim() } }
        }
      }
    })
  }

  #dataset({ name, values, accent }, line) {
    const color = this.#css(`--fp-series-${accent}`)

    if (!line) return { label: name, data: values, backgroundColor: color, borderRadius: 4, maxBarThickness: 22 }

    return { label: name, data: values, borderColor: color, backgroundColor: color, fill: { target: "origin", above: `${color}1a` }, tension: 0.35, pointRadius: values.length === 1 ? 4 : 0, pointHoverRadius: 5 }
  }

  #css(name) {
    return getComputedStyle(document.documentElement).getPropertyValue(name).trim()
  }
}
