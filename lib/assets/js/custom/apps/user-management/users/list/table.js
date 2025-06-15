// "use strict";

// var KTUsersList = function () {
//     // Define shared variables
//     var table = $('.kt_table');
//     var datatable;
//     var toolbarBase;
//     var toolbarSelected;
//     var selectedCount;
//     // Private functions
//     var initUserTable = function () {
//       // Set date data order
//       // Init datatable --- more info on datatables: https://datatables.net/manual/
//       if ($( ".kt_table > .dataTables_paginate" ).length == 1){
//        $( ".kt_table > .dataTables_paginate" ).remove()
//       }
//       // var datatable_des = $(table).DataTable().destroy();
//       var colunm_length = $(".kt_table > tbody > tr:first > td").length - 1
//       datatable = $(table).DataTable({
//         "oLanguage": {
//           "sEmptyTable": "該当データが存在しません。"
//         },
//         "info": false,
//         'order': [],
//         "pageLength": 10,
//         "lengthChange": false,
//         "bDestroy": true,
//         'columnDefs': [
//           // Disable ordering on column 0 (checkbox)
//           { orderable: false, targets: colunm_length }, // Disable ordering on column 6 (actions)
//         ]
//       });
//     }

//     // Search Datatable --- official docs reference: https://datatables.net/reference/api/search()
//     var handleSearchDatatable = () => {
//         const filterSearch = document.querySelector('[data-kt-user-table-filter="search"]');
//         if (filterSearch != null){
//           filterSearch.addEventListener('keyup', function (e) {
//             datatable.search(e.target.value).draw();
//           });
//         }
//     }
//     return {
//         // Public functions
//       init: function () {
//         if (!table) {
//           return;
//         }
//         initUserTable();
//         handleSearchDatatable();
//       }
//     }
// }();

// var count = 1
// // On document ready
// KTUtil.onDOMContentLoaded(function () {
//   if (count == 1){
//     KTUsersList.init();
//   }
//   count = count + 1;
// });
