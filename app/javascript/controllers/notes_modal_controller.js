import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    id: Number,
    applicationId: String,
    name: String,
    memo: String,
    support: String,
    bookingId: Number
  };

  toggleForm(event) {
    const isChecked = event.target.checked;
    const formContainer = document.getElementById("notesFormContainer");
    const showButton = document.getElementById("showNotesButton");

    if (isChecked) {
      formContainer.classList.remove("d-none");
      showButton.classList.add("d-none");
    } else {
      formContainer.classList.add("d-none");
      showButton.classList.remove("d-none");
    }
  }

  showForm() {
    document.getElementById("notesFormContainer").classList.remove("d-none");
    document.getElementById("showNotesButton").classList.add("d-none");

    // Also ensure the toggle switch is checked
    document.getElementById("toggleNotesForm").checked = true;
  }

  openModal(event) {
    event.preventDefault();

    const button = event.currentTarget;

    // Explicitly reset before assigning new value
    this.bookingIdValue = null;

    this.assignValue("id", button.dataset.notesModalIdValue);
    this.assignValue("applicationId", button.dataset.notesModalApplicationIdValue);
    this.assignValue("name", button.dataset.notesModalNameValue);
    this.assignValue("memo", button.dataset.notesModalMemoValue);
    this.assignValue("support", button.dataset.notesModalSupportValue);
    this.assignValue("bookingId", button.dataset.notesModalBookingIdValue);

    this.updateText("notes-modal-application-id", this.applicationIdValue);
    this.updateText("notes-modal-school-name", this.nameValue);
    this.updateText("notes-modal-memo", this.memoValue);
    this.updateText("notes-modal-support", this.supportValue);
    this.updateText("notes-modal-booking-id", this.bookingIdValue);

    this.updateInput("notes-modal-memo-input", this.memoValue);
    this.updateInput("notes-modal-support-input", this.supportValue);

    // **Update hidden input fields**
    document.getElementById("modal-hidden-application-id").value = this.applicationIdValue || "";
    document.getElementById("modal-hidden-booking-id").value = this.bookingIdValue || "";

    const modalElement = document.getElementById("notesModal");
    if (!modalElement) {
      console.error("Modal element not found in DOM!");
      return;
    }

    let modal = bootstrap.Modal.getInstance(modalElement);
    if (!modal) {
      modal = new bootstrap.Modal(modalElement, { backdrop: "static", keyboard: false });
    }
    modal.show();
  }

  assignValue(key, data) {
    if (data !== undefined && data !== null) {
      this[`${key}Value`] = data;
    }
  }

  updateText(elementId, value) {
    const element = document.getElementById(elementId);
    if (element) {
      element.innerHTML = value ? value.replace(/\n/g, "<br>") : "N/A";
    }
  }

  updateInput(elementId, value) {
    const input = document.getElementById(elementId);
    if (input) {
      input.value = value || "";
    }
  }

  updateMemo() {
    if (this.hasMemoTarget) {
      this.memoTarget.value = document.querySelector("#notes-modal-memo")?.textContent.trim() || "";
    }
    if (this.hasSupportTarget) {
      this.supportTarget.value = document.querySelector("#notes-modal-support")?.textContent.trim() || "";
    }
  }

  submitForm(event) {
    event.preventDefault();

    let applicationIdField = document.getElementById("modal-hidden-application-id");
    let bookingIdField = document.getElementById("modal-hidden-booking-id");

    if (!applicationIdField || !bookingIdField) {
      console.error("One or more hidden fields not found");
      return;
    }

    // Preserve the bookingIdValue before form submission
    if (!this.bookingIdValue || this.bookingIdValue === 0) {
      this.bookingIdValue = Number(bookingIdField.value);
    }

    applicationIdField.value = this.applicationIdValue;
    bookingIdField.value = this.bookingIdValue; // Ensures it retains correct value

    this.element.closest("form").submit();
  }

}
