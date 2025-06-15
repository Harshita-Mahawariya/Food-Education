import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["flashMessage"];

  connect() {
    // Check if there's a flash message and start the fade-out process
    if (this.flashMessageTarget) {
      this.fadeOutFlashMessage();
    }
  }

  fadeOutFlashMessage() {
    // Add a delay of 4 seconds before starting to fade out
    setTimeout(() => {
      this.flashMessageTarget.style.transition = "opacity 1s ease-out"; // Smooth transition for opacity
      this.flashMessageTarget.style.opacity = 0; // Start fading out

      // Remove the element from DOM after the fade-out animation ends (1 second)
      setTimeout(() => {
        this.flashMessageTarget.remove();
      }, 1000);
    }, 4000); // Wait for 4 seconds before fading out
  }
}
