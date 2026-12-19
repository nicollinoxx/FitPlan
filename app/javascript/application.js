import "@hotwired/turbo-rails"
import "trix"
import "@rails/actiontext"

import "controllers"
import "channels/presence_channel"

import "chartkick"
import "Chart.bundle"
import * as bootstrap from "bootstrap"

const serviceWorker = document.querySelector('meta[name="service-worker"]')?.content
if (serviceWorker && "serviceWorker" in navigator) {
  navigator.serviceWorker.register(serviceWorker, { scope: "/" })
}
