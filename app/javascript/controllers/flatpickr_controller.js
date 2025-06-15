import { Controller } from "@hotwired/stimulus";
import flatpickr from "flatpickr";

export default class extends Controller {
  static targets = ["input"];

  connect() {
    flatpickr.localize({
      weekdays: {
        shorthand: ["日", "月", "火", "水", "木", "金", "土"],
        longhand: [
          "日曜日", "月曜日", "火曜日",
          "水曜日", "木曜日", "金曜日", "土曜日"
        ]
      },
      months: {
        shorthand: ["1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月"],
        longhand: ["1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月"]
      },
    });

    flatpickr(this.inputTarget, {
      dateFormat: "Y年m月", // Format for year-month
      minDate: "2025-01",
      // "locale": Japanese, // Use Japanese localization
      plugins: [new monthSelectPlugin({
        dateFormat: "Y年m月",
        shorthand: true,
      })],
      onChange: this.onDateChange.bind(this),
    });
  }

  onDateChange(selectedDates, dateStr) {
    const [year, month] = dateStr.split("年").map((str, index) => {
      return index === 1 ? str.replace("月", "").padStart(2, "0") : str;
    });

    // Update the Turbo frame by sending a GET request with the selected year and month
    const url = new URL(window.location);
    url.searchParams.set("month", `${year}/${month}`);

    Turbo.visit(url.toString(), { action: "replace" });
  }
}