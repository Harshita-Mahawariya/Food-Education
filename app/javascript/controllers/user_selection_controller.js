import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    id: Number,
    applicationId: String,
    date: String,
    name: String,
    userSchool: String,
    lastDate: String,
    status: String,
    className: String,
    categoryName: String,
    classType: String,
    classDuration: String,
    totalNoOfClass: String,
    numberOfStudent: String,
    numberOfClass: String,
    classDate: String,
    classTime: String,
    grade: String,
    class: String,
    totalParticipants: String,
    slotStatus: String,
    personInCharge: Array,
    support: String,
    slotId: Number
  };

  connect() {
    // Re-initialize select2 after TurboStream updates the content
    this.initializeSelect2();
  }

  openModal(event) {
    event.preventDefault();

    const button = event.currentTarget;
    const modalElement = document.getElementById("userModal");

    // Extract & Assign Data
    this.assignValue("id", button.dataset.userSelectionIdValue);
    this.assignValue("applicationId", button.dataset.userSelectionApplicationIdValue);
    this.assignValue("date", button.dataset.userSelectionDateValue);
    this.assignValue("name", button.dataset.userSelectionNameValue);
    this.assignValue("userSchool", button.dataset.userSelectionUserSchoolValue);
    this.assignValue("lastDate", button.dataset.userSelectionLastDateValue);
    this.assignValue("status", button.dataset.userSelectionStatusValue);
    this.assignValue("className", button.dataset.userSelectionClassNameValue);
    this.assignValue("categoryName", button.dataset.userSelectionCategoryNameValue);
    this.assignValue("classType", button.dataset.userSelectionClassTypeValue);
    this.assignValue("classDuration", button.dataset.userSelectionClassDurationValue);
    this.assignValue("totalNoOfClass", button.dataset.userSelectionTotalNumberOfClassValue);
    this.assignValue("numberOfStudent", button.dataset.userSelectionNumberOfStudentValue);
    this.assignValue("numberOfClass", button.dataset.userSelectionNumberOfClassValue);
    this.assignValue("classDate", button.dataset.userSelectionClassDateValue);
    this.assignValue("classTime", button.dataset.userSelectionClassTimeValue);
    this.assignValue("grade", button.dataset.userSelectionGradeValue);
    this.assignValue("class", button.dataset.userSelectionClassValue);
    this.assignValue("totalParticipants", button.dataset.userSelectionTotalParticipantsValue);
    this.assignValue("slotStatus", button.dataset.userSelectionSlotStatusValue);
    this.assignValue("personInCharge", JSON.parse(button.dataset.userSelectionPersonInChargeValue));
    this.assignValue("support", button.dataset.userSelectionSupportValue);
    this.assignValue("slotId", button.dataset.userSelectionSlotIdValue);

    this.updateText("modal-user-booking-id", this.idValue);
    this.updateText("modal-user-application-id", this.applicationIdValue);
    this.updateText("modal-date", this.dateValue);
    this.updateText("modal-user-school-name", this.nameValue);
    this.updateText("modal-user-school-name-data", this.userSchoolValue);
    this.updateText("modal-user-last-date", this.lastDateValue);
    this.updateText("modal-user-status", this.statusValue);
    this.updateText("modal-user-class-name", this.classNameValue);
    this.updateText("modal-user-category-name", this.categoryNameValue);
    this.updateText("modal-user-class-type", this.classTypeValue);
    this.updateText("modal-user-class-duration", this.classDurationValue);
    this.updateText("modal-user-total-number-of-class", this.totalNoOfClassValue);
    this.updateText("modal-user-number-of-student", this.numberOfStudentValue);
    this.updateText("modal-user-number-of-class", this.numberOfClassValue);
    this.updateText("modal-user-class-date", this.classDateValue);
    this.updateText("modal-user-class-time", this.classTimeValue);
    this.updateText("modal-user-grade", this.gradeValue);
    this.updateText("modal-user-class", this.classValue);
    this.updateText("modal-user-total-participants", this.totalParticipantsValue);
    this.updateText("modal-user-slot-status", this.slotStatusValue);

    this.updateMultiSelect("modal-user-person-in-charge", this.personInChargeValue);
    this.updateInput("modal-user-support", this.supportValue);

    document.getElementById("modal-user-hidden-booking-id").value = this.idValue;
    document.getElementById("modal-user-hidden-slot-id").value = this.slotIdValue;

    // Show Modal
    if (typeof window.bootstrap !== "undefined") {
      const modal = new window.bootstrap.Modal(modalElement);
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

  updateInput(elementId, value) {
    const input = document.getElementById(elementId);
    if (input) {
      input.value = value || "";
    }
  }

  updateMultiSelect(elementId, values) {
    const select = document.getElementById(elementId);
    if (select) {
      const selectedValues = values.map(String);

      // Mark matching options as selected
      Array.from(select.options).forEach(option => {
        option.selected = selectedValues.includes(option.value);
      });

      // Reinitialize select2
      // If using Select2, update UI
      $(select).val(selectedValues).trigger("change");
      this.initializeSelect2();
    }
  }

  initializeSelect2() {
    const selectElements = this.element.querySelectorAll('[data-control="select2"]');
    if (selectElements.length > 0) {
      selectElements.forEach(select => {
        $(select).select2({
          width: '100%',
          placeholder: select.dataset.placeholder || "Select options",
        });
      });
    }
  }

  submitForm(event) {
    event.preventDefault();

    const hiddenBookingIdField = document.getElementById("modal-user-hidden-booking-id");
    const hiddenSlotIdField = document.getElementById("modal-user-hidden-slot-id");

    if (!hiddenBookingIdField || !hiddenSlotIdField) {
      console.error("Hidden booking ID field not found");
      return;
    }

    if (!this.idValue || this.idValue === 0 && !this.slotIdValue || this.slotIdValue === 0) {
      this.idValue = Number(hiddenBookingIdField.value);
      this.slotIdValue = Number(hiddenSlotIdField.value);
    }

    hiddenBookingIdField.value = this.idValue;
    hiddenSlotIdField.value = this.slotIdValue;

    this.element.closest("form").submit();
  }
}
