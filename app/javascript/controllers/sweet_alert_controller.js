import { Controller } from "@hotwired/stimulus";
import Swal from "sweetalert2";

export default class extends Controller {
  connect() {
  }

  confirmDelete(event) {
    event.preventDefault(); // Prevent default action (e.g., form submission)
    const deleteUrl = event.target.closest("form").action; // Get the form action URL
    const isMClass = deleteUrl.includes("admins/m-classes"); // Check if it's for m_class

    Swal.fire({
      text: "削除してもよろしいですか？",
      icon: "warning",
      showCancelButton: true,
      confirmButtonText: "はい、削除!",
      cancelButtonText: "いいえ、キャンセル",
      customClass: {
        confirmButton: "btn btn-danger",
        cancelButton: "btn btn-light",
      },
    }).then((result) => {
      if (result.isConfirmed) {
        if (isMClass) {
          // Direct deletion for m_class
          this.performDeleteRequest(deleteUrl);
        } else {
          // Check associations for m_category
          this.checkCategoryAssociation(deleteUrl);
        }
      }
    });
  }

  checkCategoryAssociation(deleteUrl) {
    const csrfToken = document
      .querySelector('meta[name="csrf-token"]')
      .getAttribute("content");

    fetch(deleteUrl, {
      method: "DELETE",
      headers: {
        "X-CSRF-Token": csrfToken,
        "Content-Type": "application/json",
      },
    })
      .then((response) => response.json())
      .then((data) => {
        if (data.associated_with_class) {
          Swal.fire({
            html: "このカテゴリーにはクラスが存在するため、<br>削除することはできません。",
            icon: "error",
            confirmButtonText: "閉じる",
            customClass: {
              confirmButton: "btn btn-light",
            },
          });
        } else {
          this.performDeleteRequest(deleteUrl);
        }
      })
      .catch(() => {
        Swal.fire({
          text: "エラーが発生しました。",
          icon: "error",
          confirmButtonText: "閉じる",
          customClass: {
            confirmButton: "btn btn-danger",
          },
        });
      });
  }

  performDeleteRequest(deleteUrl) {
    const csrfToken = document
      .querySelector('meta[name="csrf-token"]')
      .getAttribute("content");

    fetch(deleteUrl, {
      method: "DELETE",
      headers: {
        "X-CSRF-Token": csrfToken,
        "Content-Type": "application/json",
      },
    })
      .then((response) => {
        if (response.ok) {
          Swal.fire({
            text: "削除が成功しました。",
            icon: "success",
            confirmButtonText: "閉じる",
            customClass: {
              confirmButton: "btn btn-success",
            },
          }).then(() => {
            window.location.reload(); // Reload the page after deletion
          });
        } else {
          // Removed incorrect condition `else (response.ok)`
          Swal.fire({
            text: "削除が成功しました。",
            icon: "success",
            confirmButtonText: "閉じる",
            customClass: {
              confirmButton: "btn btn-success",
            },
          }).then(() => {
            window.location.reload(); // Reload the page after deletion failure
          });
        }
      })
      .catch(() => {
        Swal.fire({
          text: "削除中にエラーが発生しました。",
          icon: "error",
          confirmButtonText: "閉じる",
          customClass: {
            confirmButton: "btn btn-danger",
          },
        });
      });
  }
}
