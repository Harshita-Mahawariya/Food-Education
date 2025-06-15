import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    id: Number,
    applicationId: String,
    name: String,
    className: String,
    category: String,
    type: String,
    date: String,
    classCount: Number,
    studentCount: Number,
    attachmentUrl: String,
    durationTime: String,
    slotTime: String,
    priority: Number,
    slotBookings: Array
  };

  openModal(event) {
    event.preventDefault();

    const button = event.currentTarget;
    const selectedPriority = parseInt(button.dataset.reservationApprovalPriorityValue, 10);
    const slotBookingsForPriority = JSON.parse(button.dataset.reservationApprovalSlotBookingsValue || "[]");

    // Extract & Assign Data
    this.assignValue("id", button.dataset.reservationApprovalIdValue);
    this.assignValue("applicationId", button.dataset.reservationApprovalApplicationIdValue);
    this.assignValue("name", button.dataset.reservationApprovalNameValue);
    this.assignValue("className", button.dataset.reservationApprovalClassValue);
    this.assignValue("category", button.dataset.reservationApprovalCategoryValue);
    this.assignValue("type", button.dataset.reservationApprovalTypeValue);
    this.assignValue("date", button.dataset.reservationApprovalDateValue);
    this.assignValue("classCount", button.dataset.reservationApprovalClassCountValue, true);
    this.assignValue("studentCount", button.dataset.reservationApprovalStudentCountValue, true);
    this.assignValue("attachmentUrl", button.dataset.reservationApprovalAttachmentUrl);
    this.assignValue("durationTime", button.dataset.reservationApprovalDurationValue);
    this.assignValue("slotTime", button.dataset.reservationApprovalSlotTime);
    this.assignValue("priority", selectedPriority);
    this.assignValue("slotBookings", slotBookingsForPriority);

    // Populate Modal Content
    this.updateText("modal-application-id", this.applicationIdValue);
    this.updateText("modal-school-name", this.nameValue);
    this.updateText("modal-school-name-content", this.nameValue);
    this.updateText("modal-class-name", this.classNameValue);
    this.updateText("modal-category", this.categoryValue);
    this.updateText("modal-class-type", this.typeValue);
    this.updateText("modal-application-date", this.dateValue);
    this.updateText("modal-class-count", this.classCountValue);
    this.updateText("modal-student-count", this.studentCountValue);
    this.updateText("modal-duration", this.durationTimeValue);
    this.updateSlotBookings(selectedPriority);

    document.getElementById("modal-hidden-priority").value = selectedPriority || "";

    // Handle Attachment Display
    this.updateAttachment();

    // Show Modal
    const modalElement = document.getElementById("approvalModal");
    if (modalElement) {
      const modal = new bootstrap.Modal(modalElement);
      modal.show();
    }
  }

  assignValue(key, data, isNumber = false) {
    if (data !== undefined && data !== null) {
      this[`${key}Value`] = isNumber ? parseInt(data, 10) || 0 : data;
    }
  }

  updateText(elementId, value) {
    const element = document.getElementById(elementId);
    if (element) {
      element.textContent = value || "N/A";
    }
  }

  updateAttachment() {
    const attachmentContainer = document.getElementById("modal-attachment-url");
    if (!attachmentContainer) return;

    if (this.attachmentUrlValue && /\.(jpeg|jpg|png|gif)$/i.test(this.attachmentUrlValue)) {
      attachmentContainer.innerHTML = `<img src="${this.attachmentUrlValue}" class="img-fluid border rounded" alt="Attachment">`;
    } else {
      attachmentContainer.innerHTML = `<span class="text-muted">No media uploaded</span>`;
    }
  }
  updateSlotBookings(priority) {
      const container = document.getElementById("slot-bookings-horizontal");
      if (!container) return;

      container.innerHTML = ""; // Clear previous slot data

      if (this.slotBookingsValue.length > 0) {
          let html = `
              <div class="d-flex flex-nowrap overflow-auto">
          `;

          this.slotBookingsValue.forEach((booking, index) => {
              html += `
                  <div class="slot-booking-card p-3" style="min-width: 300px;">
                      <h6 class="fw-bold mb-3">第${index + 1}希望の日時</h6>
                      <div class="d-flex flex-column">
                          <div class="w-100 d-flex py-1">
                              <span class="text-muted col-md-6">クラス数：</span> <span class="col-md-6">${booking.number_of_classes}</span>
                          </div>
                          <div class="w-100 d-flex py-1">
                              <span class="text-muted col-md-6">実施日：</span> <span class="col-md-6 fw-bold">${new Date(booking.booking_date).toLocaleDateString()}</span>
                          </div>
                          <div class="w-100 d-flex py-1">
                              <span class="text-muted col-md-6">授業時間：</span> <span class="col-md-6 fw-bold">${booking.slot_time}</span>
                          </div>
                          <div class="w-100 d-flex py-1">
                              <span class="text-muted col-md-6">学年：</span> <span class="col-md-6">${booking.grade}</span>
                          </div>
                          <div class="w-100 d-flex py-1">
                              <span class="text-muted col-md-6">クラス：</span> <span class="col-md-6">${booking.klass}</span>
                          </div>
                          <div class="w-100 d-flex py-1">
                              <span class="text-muted col-md-6">参加児童の総人数：</span> <span class="col-md-6">${booking.students_count}</span>
                          </div>
                      </div>
                  </div>
              `;
          });

          html += `</div>`;
          container.innerHTML = html;
      } else {
          container.innerHTML = `<p class="text-muted text-center">No slot bookings available.</p>`;
      }
  }

  confirmApproval(event) {
    event.preventDefault();

    let applicationIdElement = document.getElementById("modal-application-id");
    if (!applicationIdElement) {
      console.error("Application ID element not found");
      return;
    }

    let applicationId = applicationIdElement.innerText.trim();

    let hiddenField = document.getElementById("modal-hidden-application-id");
    if (!hiddenField) {
      console.error("Hidden field not found");
      return;
    }

    hiddenField.value = applicationId;

    let priorityField = document.getElementById("modal-hidden-priority");

    if (!priorityField) {
      console.error("One or more hidden fields not found");
      return;
    }

    // Preserve the priorityValue before form submission
    if (!this.priorityValue || this.priorityValue === 0) {
      this.priorityValue = Number(priorityField.value);
    }

    priorityField.value = this.priorityValue; // Ensures it retains correct value

    this.element.closest("form").submit();
  }

}