import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["option"]

  connect() {
    this.media = window.matchMedia("(prefers-color-scheme: dark)")
    this.media.addEventListener("change", this.handler = () => this.#update()); this.#update()
  }

  disconnect() {
    this.media?.removeEventListener("change", this.handler)
  }

  system() {
    const next = this.#systemTheme
    this.element.dataset.bsTheme = next
    localStorage.removeItem("theme")
    this.#syncOptions()
    this.#syncCookie()
  }

  choose({ params: { theme } }) {
    theme === "system" ? this.system() : this.#apply(theme)
  }

  #apply(theme) {
    this.element.dataset.bsTheme = theme
    localStorage.setItem("theme", theme)
    this.#syncOptions()
    this.#syncCookie()
  }

  #update() {
    const storedTheme = localStorage.getItem("theme");
    const theme = storedTheme || this.#systemTheme
    this.element.dataset.bsTheme = theme
    this.#syncOptions()
    this.#syncCookie()
  }

  #syncCookie() {
    this.#remember(localStorage.getItem("theme"))
  }

  #syncOptions() {
    const chosen = localStorage.getItem("theme") || "system"
    this.optionTargets.forEach(option => {
      option.setAttribute("aria-pressed", option.dataset.themeThemeParam === chosen)
    })
  }

  optionTargetConnected() {
    this.#syncOptions()
  }

  get #systemTheme() {
    return this.media.matches ? "dark" : "light"
  }

  #remember(theme) {
    document.cookie = theme
      ? `theme=${theme}; path=/; max-age=${60 * 60 * 24 * 365}; SameSite=Lax`
      : "theme=; path=/; max-age=0; SameSite=Lax"
  }
}
