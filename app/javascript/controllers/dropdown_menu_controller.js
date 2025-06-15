import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  connect() {
    // Re-initialize KTMenu when the controller is connected
    if (typeof KTMenu !== "undefined") {
      KTMenu.init();
    }
  }
}