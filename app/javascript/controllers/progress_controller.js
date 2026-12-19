import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { percentage: Number }

  connect() {
    requestAnimationFrame(() => this.element.style.width = `${this.percentageValue}%`)
  }
}
