import { Controller } from "@hotwired/stimulus"
import "bootstrap"

export default class extends Controller {
  static targets = ["dialog", "title", "body"]

  show({ params: { title, body } }) {
    this.titleTarget.textContent = title
    this.bodyTarget.textContent = body

    window.bootstrap.Modal.getOrCreateInstance(this.dialogTarget).show()
  }
}
