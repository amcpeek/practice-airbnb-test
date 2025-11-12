import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["image", "fallback"]

  connect() {
    // Check if image is already broken (e.g., on page load)
    if (this.hasImageTarget && this.imageTarget.complete && this.imageTarget.naturalHeight === 0) {
      this.showFallback()
    }
  }

  handleError() {
    this.showFallback()
  }

  showFallback() {
    if (this.hasImageTarget) {
      this.imageTarget.style.display = 'none'
    }
    if (this.hasFallbackTarget) {
      this.fallbackTarget.style.display = 'flex'
    }
  }
}
