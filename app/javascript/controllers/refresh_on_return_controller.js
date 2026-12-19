import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
  connect() {
    document.addEventListener("visibilitychange", this.reload)
  }

  disconnect() {
    document.removeEventListener("visibilitychange", this.reload)
  }

  reload = () => {
    if (document.visibilityState === "visible") Turbo.visit(window.location.href, { action: "replace" })
  }
}
