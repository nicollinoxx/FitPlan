import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["source"]
  static values = {
    title: String,
    ignore: { type: Array, default: ["button", "form", ".btn", "[data-bs-toggle]", "img[src*='illustration']", "svg", "footer"] }
  }

  disconnect() {
    this.#clear()
  }

  print() {
    this.#clear()

    const content = this.sourceTarget.cloneNode(true)
    content.querySelectorAll(this.ignoreValue.join(",")).forEach((el) => el.remove())

    const title = document.createElement("h1")
    title.className = "h3 mb-4 fw-bold"
    title.textContent = this.titleValue

    const sheet = document.createElement("div")
    sheet.id = "print-sheet"
    sheet.dataset.bsTheme = "light"
    sheet.append(title, content)
    this.printSheet = sheet

    const style = document.createElement("style")
    style.textContent = `
      #print-sheet { display: none; }
      @media print {
        @page { margin: 1.5cm; }
        body > *:not(#print-sheet) { display: none !important; }
        html, body { height: auto !important; min-height: 0 !important; margin: 0 !important; padding: 0 !important; overflow: visible !important; background: #fff !important; }
        #print-sheet { display: block; background: #fff; color: #000; }
        #print-sheet article { break-inside: avoid; }
        #print-sheet * { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
      }`

    this.printStyle = style

    document.head.append(style)
    document.body.append(sheet)
    window.print()
  }

  #clear() {
    this.printSheet?.remove()
    this.printStyle?.remove()
  }
}
