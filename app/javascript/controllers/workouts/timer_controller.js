import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["display"]
  static values = { seconds: Number }

  connect() {
    this.remaining = this.secondsValue
    this.render()
  }

  start() {
    if (this.timer) return

    this.element.dataset.running = ""

    this.timer = setInterval(() => {
      if (--this.remaining < 0) return this.finish()

      this.render()
    }, 1000)
  }

  toggle() {
    this.timer ? this.pause() : this.start()
  }

  pause() {
    clearInterval(this.timer)
    this.timer = null
    delete this.element.dataset.running
  }

  stop() {
    this.pause()
    this.remaining = this.secondsValue
    this.render()
  }

  finish() {
    this.stop()
    this.element.querySelector(".completion-button")?.click()
  }

  render() {
    const minutes = String(Math.floor(this.remaining / 60)).padStart(2, "0")
    const seconds = String(this.remaining % 60).padStart(2, "0")

    this.displayTarget.textContent = `${minutes}:${seconds}`
  }
}
