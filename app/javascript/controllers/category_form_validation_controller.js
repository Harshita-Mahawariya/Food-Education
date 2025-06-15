import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["form", "submitButton", "imageInput", "imagePreview", "removeImageButton", "removeImageInput"];

  // Connecting image preview and remove button (Harshita - 13-02-2025)
  connect() {
    this.imagePreviewTargets.forEach((preview, index) => {
      if (preview.src && !preview.classList.contains("d-none")) {
        this.removeImageButtonTargets[index].classList.remove("d-none"); // Show remove button (Harshita - 13-02-2025)
        preview.dataset.originalSrc = preview.src; // Store original image path (Harshita - 13-02-2025)
      }
    });

    this.validator = FormValidation.formValidation(this.formTarget, {
      fields: {
        "m_category[category_code]": {
          validators: {
            notEmpty: {
              message: "カテゴリコードは必須です。"
            },
            regexp: {
              regexp: /^(?!\s)(.*\S.*)(?<!\s)$/,
              message: '当者名の前後に空白を含めることはできません。'
            },
            integer: {
              message: "カテゴリ コードは数値である必要があります。"
            }
          }
        },
        "m_category[category_name]": {
          validators: {
            notEmpty: {
              message: "カテゴリ名は必須です。"
            },
            regexp: {
              regexp: /^(?!\s)(.*\S.*)(?<!\s)$/,
              message: 'カテゴリ名の先頭または末尾にスペースは使用できません。'
            },
            stringLength: {
              max: 100,
              message: "カテゴリ名は100文字を超えることはできません。"
            }
          }
        },
        "m_category[subtitle]": {
          validators: {
            notEmpty: {
              message: "字幕が必要です。"
            },
            regexp: {
              regexp: /^(?!\s)(.*\S.*)(?<!\s)$/,
              message: 'サブタイトルはスペースで始まったり終わったりすることはできません。'
            },
            stringLength: {
              max: 200,
              message: "サブタイトルは200文字を超えることはできません。"
            }
          }
        },
        "m_category[banner_image]": {
          validators: {
            file: {
              extension: "png", // png extension allowed for banner image from start and model also have validation for png extension only (Harshita - 13-02-2025)
              message: "PNG画像のみが許可されます。"
            }
          }
        },
        "m_category[other_comments]": {
          validators: {
            regexp: {
              regexp: /^(?!\s)(.*\S.*)(?<!\s)$/,
              message: 'コメントはスペースで始まったり終わったりすることはできません。'
            },
            stringLength: {
              max: 200,
              message: "その他のコメントは200文字以内です。"
            }
          }
        },
        "m_category[priority]": {
          validators: {
            notEmpty: {
              message: "優先順位が必要です。"
            },
            integer: {
              message: "優先度は数値でなければなりません。"
            },
            between: {
              min: 1,
              max: 99,
              message: "優先度は1から99の範囲で入力してください。"
            }
          }
        },
        "m_category[m_category_gift_info_attributes][present_image]": {
          validators: {
            file: {
              extension: "png", // png extension allowed for banner image from start and model also have validation for png extension only (Harshita - 13-02-2025)
              message: "PNG画像のみが許可されます。"
            }
          }
        }
      },
      plugins: {
        trigger: new FormValidation.plugins.Trigger(),
        submitButton: new FormValidation.plugins.SubmitButton(),
        autoFocus: new FormValidation.plugins.AutoFocus(),
        bootstrap: new FormValidation.plugins.Bootstrap5({
          rowSelector: '.fv-row',
          eleInvalidClass: '',
          eleValidClass: ''
        })
      }
    });
  }

  validateBeforeSubmit(event) {
    event.preventDefault();
    this.validator.validate().then((status) => {
      if (status === "Valid") {
        this.formTarget.submit();
      }
    });
  }

  // Image preview event for Banner and Present image (Harshita - 13-02-2025)
  previewImage(event) {
    const input = event.target;
    const index = this.imageInputTargets.indexOf(input);
    const file = input.files[0];

    if (file && file.type === "image/png") {
      const reader = new FileReader();
      reader.onload = (e) => {
        this.imagePreviewTargets[index].src = e.target.result;
        this.imagePreviewTargets[index].classList.remove("d-none"); // Show image (Harshita - 13-02-2025)
        this.removeImageButtonTargets[index].classList.remove("d-none"); // Show remove button (Harshita - 13-02-2025)
      };
      reader.readAsDataURL(file);
    } else {
      this.imagePreviewTargets[index].classList.add("d-none"); // Hide preview (Harshita - 13-02-2025)
      this.removeImageButtonTargets[index].classList.add("d-none"); // Hide remove button (Harshita - 13-02-2025)
    }
  }

  // Remove image from image preview if user clicks on remove and restore initial image if it exists (Harshita - 13-02-2025)
  removeImage(event) {
    const button = event.target.closest("button");
    const index = this.removeImageButtonTargets.indexOf(button);

    if (this.imageInputTargets[index].files.length > 0) {
      // If a new image was selected, clear it (Harshita - 13-02-2025)
      this.imageInputTargets[index].value = ""; // Clear input file (Harshita - 13-02-2025)

      if (this.imagePreviewTargets[index].dataset.originalSrc) {
        // Restore original image if it exists
        this.imagePreviewTargets[index].src = this.imagePreviewTargets[index].dataset.originalSrc;
        this.imagePreviewTargets[index].classList.remove("d-none"); // Show original image (Harshita - 13-02-2025)
        this.removeImageButtonTargets[index].classList.remove("d-none"); // Keep remove button visible (Harshita - 13-02-2025)
        this.removeImageInputTargets[index].value = ""; // Ensure it's not marked for deletion (Harshita - 13-02-2025)
      } else {
        // If no original image, hide everything (Harshita - 13-02-2025)
        this.imagePreviewTargets[index].src = "";
        this.imagePreviewTargets[index].classList.add("d-none");
        this.removeImageButtonTargets[index].classList.add("d-none");
        this.removeImageInputTargets[index].value = "true"; // Mark for deletion (Harshita - 13-02-2025)
      }
    } else {
      // If no new image was selected, mark the original for deletion (Harshita - 13-02-2025)
      this.imagePreviewTargets[index].src = "";
      this.imagePreviewTargets[index].classList.add("d-none");
      this.removeImageButtonTargets[index].classList.add("d-none");
      this.imageInputTargets[index].value = ""; // Clear input file (Harshita - 13-02-2025)
      this.removeImageInputTargets[index].value = "true"; // Mark for deletion (Harshita - 13-02-2025)
    }
  }
}