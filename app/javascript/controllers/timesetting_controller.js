import { Controller } from "@hotwired/stimulus";
import flatpickr from "flatpickr";

export default class extends Controller {
  static targets = ["form", "startTime", "endTime", "submitButton"];

  connect() {
    this.initializeFlatpickr();
    this.initializeValidation();
    this.validateAllPanels(); // Initial validation check
  }

  initializeFlatpickr() {
    this.startTimeTargets.forEach((startInput, index) => {
      const endInput = this.endTimeTargets[index];
      const meridian = startInput.closest("[data-meridian]").dataset.meridian;
      const timeRange = this.getTimeRange(meridian);

      flatpickr(startInput, {
        enableTime: true,
        noCalendar: true,
        dateFormat: "H:i",
        time_24hr: true,
        disableMobile: true,
        minTime: timeRange.minTime,
        maxTime: timeRange.maxTime,
        onChange: () => {
          if (endInput) {
            endInput._flatpickr.set("minTime", startInput.value || null);
          }
          this.validateAllPanels();
        },
      });

      flatpickr(endInput, {
        enableTime: true,
        noCalendar: true,
        dateFormat: "H:i",
        time_24hr: true,
        disableMobile: true,
        minTime: timeRange.minTime,
        maxTime: timeRange.maxTime,
        onChange: () => {
          if (startInput) {
            startInput._flatpickr.set("maxTime", endInput.value || null);
          }
          this.validateAllPanels();
        },
      });
    });
  }

  clearTime(event) {
    const panelId = event.currentTarget.dataset.panelId;
    const startTimeInput = document.querySelector(
      `input[name="m_class[m_class_settings_attributes][${panelId}][start_time]"]`
    );
    const endTimeInput = document.querySelector(
      `input[name="m_class[m_class_settings_attributes][${panelId}][end_time]"]`
    );

    if (startTimeInput) startTimeInput.value = "";
    if (endTimeInput) endTimeInput.value = "";

    // Clear error messages
    this.clearErrorMessages(startTimeInput, endTimeInput);

    // Revalidate fields if validator exists
    if (this.validator) {
      this.validator.revalidateField(startTimeInput.name);
      this.validator.revalidateField(endTimeInput.name);
    }

    this.validateAllPanels();
  }

  clearErrorMessages(startInput, endInput) {
    const startErrorContainer = startInput.closest(".fv-row")?.querySelector(".fv-error-message");
    const endErrorContainer = endInput.closest(".fv-row")?.querySelector(".fv-error-message");

    if (startErrorContainer) startErrorContainer.textContent = "";
    if (endErrorContainer) endErrorContainer.textContent = "";
  }

  validateAllPanels() {
    let hasErrors = false;
    let allEmpty = true;

    this.startTimeTargets.forEach((startInput, index) => {
      const endInput = this.endTimeTargets[index];

      //  Check if at least one panel has values
      if (startInput.value || endInput.value) {
        allEmpty = false;
      }

      if (!this.validateTime(startInput, endInput)) {
        hasErrors = true;
      }
    });

    //  Enable the submit button if all fields are empty
    this.updateSubmitButtonState(hasErrors, allEmpty);
  }

  validateTime(startInput, endInput) {
    const startValue = startInput.value;
    const endValue = endInput.value;

    const startErrorContainer = startInput.closest(".fv-row").querySelector(".fv-error-message");
    const endErrorContainer = endInput.closest(".fv-row").querySelector(".fv-error-message");

    // Clear previous errors
    startErrorContainer.textContent = "";
    endErrorContainer.textContent = "";

    //  If both are empty, return true (no error) and allow submission
    if (!startValue && !endValue) {
      return true;
    }

    // Validation: Start time is missing but end time is present
    if (!startValue && endValue) {
      startErrorContainer.textContent = "開始時間は必須です。";
      return false;
    }

    // Validation: End time is missing but start time is present
    if (startValue && !endValue) {
      endErrorContainer.textContent = "終了時間は必須です。";
      return false;
    }

    // If both are missing, return without error but do not enable submission
    if (!startValue && !endValue) return false;

    const [startHour, startMinute] = startValue.split(":").map(Number);
    const [endHour, endMinute] = endValue.split(":").map(Number);

    const startTimeInMinutes = startHour * 60 + startMinute;
    const endTimeInMinutes = endHour * 60 + endMinute;

    // Validation: Start Time and End Time are the same
    if (startTimeInMinutes === endTimeInMinutes) {
      endErrorContainer.textContent = "開始時間と終了時間は同じにできません。";
      return false;
    }

    // Validation: End Time is before Start Time
    if (startTimeInMinutes > endTimeInMinutes) {
      endErrorContainer.textContent = "終了時間は開始時間より後でなければなりません。";
      return false;
    }

    // Validation: Check if time slot overlaps
    if (!this.isTimeSlotAvailable(startTimeInMinutes, endTimeInMinutes, startInput)) {
      endErrorContainer.textContent = "選択した時間が既存のクラスと重なっている";
      return false;
    }

    return true;
  }

  isTimeSlotAvailable(startTime, endTime, currentInput) {
    const currentPanelId = currentInput.name.match(/\[(\d+)\]\[start_time\]/)[1];
    const meridian = currentInput.closest("[data-meridian]")?.dataset.meridian;

    const existingSlots = [];

    this.startTimeTargets.forEach((startInput, index) => {
      const panelId = startInput.name.match(/\[(\d+)\]\[start_time\]/)[1];

      if (panelId !== currentPanelId) {
        const panelMeridian = startInput.closest("[data-meridian]")?.dataset.meridian;
        if (panelMeridian === meridian) {
          const startValue = startInput.value;
          const endValue = this.endTimeTargets[index]?.value;

          if (startValue && endValue) {
            const [startHour, startMinute] = startValue.split(":").map(Number);
            const [endHour, endMinute] = endValue.split(":").map(Number);

            const panelStartTime = startHour * 60 + startMinute;
            const panelEndTime = endHour * 60 + endMinute;

            existingSlots.push({ start: panelStartTime, end: panelEndTime });
          }
        }
      }
    });

    for (let slot of existingSlots) {
      if (
        (startTime >= slot.start && startTime < slot.end) ||
        (endTime > slot.start && endTime <= slot.end) ||
        (startTime <= slot.start && endTime >= slot.end)
      ) {
        return false;
      }
    }

    return true;
  }

  updateSubmitButtonState(hasErrors, allEmpty) {
    if (allEmpty) {
      this.submitButtonTarget.disabled = false; //  Enable the button if everything is empty
      return;
    }

    if (hasErrors) {
      this.submitButtonTarget.disabled = true;
      return;
    }

    let isValid = true;

    this.startTimeTargets.forEach((startInput, index) => {
      const endInput = this.endTimeTargets[index];
      const startValue = startInput.value;
      const endValue = endInput.value;

      if ((!startValue && endValue) || (startValue && !endValue)) {
        isValid = false;
      }

      const startErrorContainer = startInput.closest(".fv-row").querySelector(".fv-error-message");
      const endErrorContainer = endInput.closest(".fv-row").querySelector(".fv-error-message");

      if (
        startErrorContainer.textContent.trim() !== "" ||
        endErrorContainer.textContent.trim() !== ""
      ) {
        isValid = false;
      }
    });

    this.submitButtonTarget.disabled = !isValid;
  }

  getTimeRange(meridian) {
    if (meridian === "AM") {
      return { minTime: "06:00", maxTime: "12:00" };
    } else if (meridian === "PM") {
      return { minTime: "12:00", maxTime: "20:00" };
    }
    return { minTime: "00:00", maxTime: "23:59" };
  }
}
