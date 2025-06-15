import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    storeId: String,
    storeNames: String,
    storeName: String,
    storeCode: String,
    storeAddress: String,
    applicationId: String,
    schoolName: String,
    schoolsName: String,
    status: Boolean,
    className: String,
    category: String,
    type: String,
    date: String,
    updateDate: String,
    classCount: Number,
    studentCount: Number,
    slotTime: String,
    timeRequired: String,
    slotBookings: Array,
  };

  open(event) {
    event.preventDefault();

    const button = event.currentTarget;

    //  Ensure Slot Bookings are Retrieved
    let slotBookingsForStore = [];
    try {
      slotBookingsForStore = JSON.parse(button.dataset.storeEditSlotBookings || "[]");
    } catch (error) {
      console.error("Error parsing slot bookings JSON:", error);
    }

    if (slotBookingsForStore.length === 0) {
      console.warn("No slot bookings available for this request.");
    }

    //  Get the specific slot ID from the button clicked
    const slotId = button.dataset.storeEditSlotId;

    //  Filter only the relevant slot
    let selectedSlot = slotBookingsForStore.find(slot => slot.id == slotId);

    if (!selectedSlot) {
      console.warn("No matching slot found for ID:", slotId);
      selectedSlot = {}; // Prevent undefined errors
    }

    //  Assign Values
    this.assignValue("storeId", button.dataset.storeEditStoreId);
    this.assignValue("storeNames", button.dataset.storeEditStoreName);
    this.assignValue("storeName", button.dataset.storeEditStoreName);
    this.assignValue("storeCode", button.dataset.storeEditStoreCode);
    this.assignValue("storeAddress", button.dataset.storeEditStoreAddress);
    this.assignValue("applicationId", button.dataset.storeEditApplicationId);
    this.assignValue("schoolName", button.dataset.storeEditSchoolName);
    this.assignValue("schoolsName", button.dataset.storeEditSchoolsName);
    this.assignValue("className", button.dataset.storeEditClassName);
    this.assignValue("category", button.dataset.storeEditCategory);
    this.assignValue("type", button.dataset.storeEditType);
    this.assignValue("date", button.dataset.storeEditDate);
    this.assignValue("updateDate", button.dataset.storeEditUpdateDate);
    this.assignValue("status", button.dataset.storeEditStatus);
    this.assignValue("classCount", button.dataset.storeEditClassCount, true);
    this.assignValue("studentCount", button.dataset.storeEditStudentCount, true);
    this.assignValue("timeRequired", button.dataset.storeEditTimeRequired);
    this.assignValue("slotTime", selectedSlot.slot_time || "N/A");
    this.assignValue("slotBookings", [selectedSlot]); //  Only store the selected slot

    //  Populate Modal Content
    this.updateText("modal-application-id-store", this.applicationIdValue);
    this.updateText("modal-school-name-store", this.schoolNameValue);
    this.updateText("modal-schools-name-store", this.schoolsNameValue);
    this.updateText("modal-class-name-store", this.classNameValue);
    this.updateText("modal-category-store", this.categoryValue);
    this.updateText("modal-type-store", this.typeValue);
    this.updateText("modal-application-date-store", this.dateValue);
    this.updateText("modal-application-update-date-store", this.updateDateValue);
    this.updateText("modal-status-store", this.statusValue);
    this.updateText("modal-class-count-store", this.classCountValue);
    this.updateText("modal-student-count-store", this.studentCountValue);
    this.updateText("modal-slot-time-store", this.slotTimeValue);
    this.updateText("modal-time-required-store", this.timeRequiredValue);
    this.updateText("modal-store-id-store", this.storeIdValue);
    this.updateText("modal-store-names-store", this.storeNamesValue);
    this.updateText("modal-store-name-store", this.storeNameValue);
    this.updateText("modal-store-code-store", this.storeCodeValue);
    this.updateText("modal-store-address-store", this.storeAddressValue);

    //  Populate Slot Bookings
    this.updateSlotBookings();

    //  Show Modal
    const modalElement = document.getElementById("editStoreModal");
    if (modalElement) {
      const modalInstance = new bootstrap.Modal(modalElement, { keyboard: false });
      modalInstance.show();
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

  updateSlotBookings() {
    const container = document.getElementById("slot-bookings-horizontal-store");
    if (!container) {
      console.warn("Slot Bookings Container Not Found");
      return;
    }

    container.innerHTML = ""; // Clear previous slot data

    if (this.slotBookingsValue.length > 0) {
      const booking = this.slotBookingsValue[0]; //  Only use the selected slot
      let formattedDate = booking.booking_date ? new Date(booking.booking_date).toLocaleDateString() : "N/A";

      let html = `
        <h6 class="fw-bold">希望の日時</h6>
        <div class="row">
          <div class="col-md-4 text-muted">クラス数</div>
            <div class="col-md-8">
              <p>${booking.number_of_classes || "N/A"}</p>
            </div>
          <div class="col-md-4 text-muted">授業日</div>
            <div class="col-md-8">
              <p>${formattedDate}</p>
            </div>
          <div class="col-md-4 text-muted">授業時間</div>
            <div class="col-md-8">
              <p>${booking.slot_time || "N/A"}</p>
            </div>
          <div class="col-md-4 text-muted">学年</div>
            <div class="col-md-8">
              <p>${booking.grade || "N/A"}</p>
            </div>
          <div class="col-md-4 text-muted">クラス</div>
            <div class="col-md-8">
              <p>${booking.klass || "N/A"}</p>
            </div>
          <div class="col-md-4 text-muted">参加児童の総人数</div>
            <div class="col-md-8">
              <p>${booking.students_count || "0"}</p>
            </div>
          <div class="col-md-4 text-muted">ステータス</div>
            <div class="col-md-8 text-primary">
              <p class="text-primary">${booking.status ? "授業待ち" : "受付中"}</p>
            </div>
        </div>
      `;

      container.innerHTML = html;
    } else {
      container.innerHTML = `<p class="text-muted text-center">No slot bookings available.</p>`;
    }
  }
}