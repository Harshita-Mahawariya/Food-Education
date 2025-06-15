import { Controller } from "@hotwired/stimulus";
import $ from "jquery";
import DataTable from "datatables.net";
import "datatables.net-bs5";

export default class extends Controller {
  static targets = ["table"];

  connect() {
    if (!this.data.has("initialized")) {
      this.initializeDataTable();
      this.data.set("initialized", "true");
    }
  }

  initializeDataTable() {
    $(this.tableTarget).DataTable({
      ordering: true,
      paging: false,
      searching: false,
      info: false,
      columnDefs: [
        { targets: 0, orderable: true },
        { targets: "_all", orderable: false },
      ],
      language: {
        emptyTable: "該当データが存在しません。",
        zeroRecords: "該当データが存在しません。",
        info: "",
        infoEmpty: "",
        infoFiltered: "",
      },
    });
  }
}