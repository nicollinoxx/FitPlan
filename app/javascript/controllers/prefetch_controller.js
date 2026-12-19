import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { margin: { type: String, default: "1200px" } }

  connect() {
    this.observer = new IntersectionObserver(([entry]) => {
      if (entry.isIntersecting) this.#load()
    }, { rootMargin: this.marginValue })

    this.observer.observe(this.element)
  }

  disconnect() {
    this.observer.disconnect()
  }

  #load() {
    this.observer.disconnect()
    this.element.loading = "eager"
  }
}
