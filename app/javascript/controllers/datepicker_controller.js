import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.element.textContent = "Hello World!"
    // flatpickr(this.element, {
    //   dateFormat: 'Y/m/d',
    //   disableMobile: true
    // });
  }
}
