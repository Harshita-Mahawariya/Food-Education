import { Controller } from "@hotwired/stimulus";
import $ from "jquery";
import DataTable from "datatables.net-bs5";

export default class extends Controller {
  static targets = ["table"];

  connect() {
    if (this.tableTarget && !this.tableTarget.hasAttribute("data-initialized")) {
      this.initDataTable(this.tableTarget);
      this.tableTarget.setAttribute("data-initialized", "true");
    }
  }

  initDataTable(table) {
    if ($.fn.DataTable.isDataTable(table)) {
      $(table).DataTable().destroy();
    }

    const dataTableInstance = $(table).DataTable({
      paging: false,
      searching: true,
      ordering: true,
      order: [],
      responsive: true,
      autoWidth: false,
      columnDefs: [{ targets: -1, orderable: false }],
      language: {
        emptyTable: "該当データが存在しません。",
        zeroRecords: "該当データが存在しません。",
        info: "",
        infoEmpty: "",
        infoFiltered: "",
      },
      dom: "t",
    });

    $(table).removeClass("dataTable").addClass("table table-striped table-hover table-bordered fs-6");

    document.querySelector("#datatable-search")?.addEventListener("input", (event) => {
      dataTableInstance.search(event.target.value).draw();
    });

    return dataTableInstance;
  }
}