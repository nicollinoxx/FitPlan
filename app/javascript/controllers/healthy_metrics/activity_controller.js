import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["panel"]

  select({ target }) {
    this.panelTargets.forEach(panel => panel.hidden = panel.dataset.level !== target.value)
  }
}
