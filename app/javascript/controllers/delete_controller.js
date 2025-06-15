// controllers/delete_controller.js
import { Controller } from "@hotwired/stimulus";
import Swal from "sweetalert2";

export default class extends Controller {
  static targets = ["row"];

  delete(event) {
    event.preventDefault();

    const url = event.currentTarget.getAttribute("href");
    const rowElement = event.currentTarget.closest("tr") || event.currentTarget.closest("div");

    Swal.fire({
      text: "削除してもよろしいですか？",
      icon: "warning",
      showCancelButton: true,
      buttonsStyling: false,
      confirmButtonText: "はい、削除!",
      cancelButtonText: "いいえ、キャンセル",
      customClass: {
        confirmButton: "btn fw-bold btn-danger",
        cancelButton: "btn fw-bold btn-active-light-primary",
      },
    }).then((result) => {
      if (result.isConfirmed) {
        this.showLoader();
        this.deleteRecord(url, rowElement);
      }
    });
  }

  async deleteRecord(url, rowElement) {
    const csrfToken = document.querySelector('meta[name="csrf-token"]').getAttribute("content");
    try {
      const response = await fetch(url, {
        method: "DELETE",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": csrfToken,
        },
      });

      const result = await response.json();
      if (result.image_deleted) {
        rowElement.remove();
      } else if (result.question_deleted) {
        rowElement.remove();
      } else if (result.success !== false) {
        rowElement.remove();
      }

      this.hideLoader();

      if (result.success === false) {
        this.showErrorMessage(result.message);
      } else {
        this.showFlashMessage(result.message);
      }
    } catch (error) {
      console.error("Error:", error);
      this.hideLoader();
    }
  }

  showLoader() {
    // Implement loader logic
  }

  hideLoader() {
    // Implement logic to hide loader
  }

  showErrorMessage(message) {
    Swal.fire({
      text: message,
      icon: "error",
      buttonsStyling: false,
      confirmButtonText: "はい",
      customClass: {
        confirmButton: "btn fw-bold btn-danger",
      },
    });
  }

  showFlashMessage(message) {
    Swal.fire({
      text: message,
      icon: "success",
      confirmButtonText: "はい",
      buttonsStyling: false,
      customClass: {
        confirmButton: "btn fw-bold btn-danger",
      },
    });
  }
}
