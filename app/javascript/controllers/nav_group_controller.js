import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { name: String }

  remember() {
    const state = this.element.open ? "open" : "closed"
    document.cookie = `${this.nameValue}=${state}; path=/; max-age=${60 * 60 * 24 * 365}; SameSite=Lax`
  }
}
