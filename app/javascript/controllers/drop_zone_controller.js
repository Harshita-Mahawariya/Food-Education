import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["imageField", "gallery", "errorMessage"];

  connect() {

    if (this.element) {
      this.element.ondragover = (e) => e.preventDefault();
      this.element.ondragend = (e) => e.preventDefault();
      this.element.ondrop = (e) => this.handleDrop(e);
    }
  }

  // Trigger file input click
  click() {
    if (this.hasImageFieldTarget) {
      this.imageFieldTarget.click();
    } else {
      console.error("File input target not found.");
    }
  }

  // Handle file input change
  change(event) {
    if (event.target.files) {
      this.displayImages(event.target.files);
    }
  }

  // Handle drag-and-drop file upload
  handleDrop(event) {
    event.preventDefault();
    const files = event.dataTransfer.files;

    if (files) {
      this.displayImages(files);

      // Assign the dropped files to the hidden input field
      const dataTransfer = new DataTransfer();
      Array.from(files).forEach((file) => dataTransfer.items.add(file));
      this.imageFieldTarget.files = dataTransfer.files;
    }
  }

  // Display images in the gallery
  displayImages(files) {
    const validImageTypes = ["image/jpeg", "image/png", "image/webp", "image/jpg"];
    this.galleryTarget.innerHTML = ""; // Clear the gallery

    Array.from(files).forEach((file) => {
      if (validImageTypes.includes(file.type)) {
        this.checkImageDimensions(file, (isValidSize) => {
          if (isValidSize) {
            this.errorMessageTarget.style.display = "none";

            const reader = new FileReader();
            reader.onload = (event) => {
              const img = document.createElement("img");
              img.src = event.target.result;
              img.width = 200;
              img.height = 200;
              img.style.borderRadius = "15px";
              img.style.margin = "2px";
              this.galleryTarget.appendChild(img);
            };
            reader.readAsDataURL(file);
          } else {
            this.errorMessageTarget.style.display = "block";
            this.errorMessageTarget.textContent = "Invalid image dimensions. Image must not be 360x261.";
          }
        });
      }
    });
  }

  // Check image dimensions
  checkImageDimensions(file, callback) {
    const img = new Image();
    img.onload = function () {
      const width = this.width;
      const height = this.height;
      const isValidSize = width !== 360 || height !== 261;
      callback(isValidSize);
    };
    img.src = URL.createObjectURL(file);
  }
}
