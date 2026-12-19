import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.observer = new ResizeObserver(() => this.#publish())
    this.observer.observe(this.element)
  }

  disconnect() {
    this.observer.disconnect()
    document.documentElement.style.removeProperty("--topbar-height")
  }

  #publish() {
    document.documentElement.style.setProperty("--topbar-height", `${this.element.offsetHeight}px`)
  }
}
