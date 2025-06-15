import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["form", "submitButton", "classType", "youtubeField", "youtubeUrl"];

  connect() {
    // Initialize form validation FIRST
    this.validator = FormValidation.formValidation(this.formTarget, {
      fields: {
        "m_class[class_number]": {
          validators: {
            notEmpty: { message: "クラス番号は必須です。" },
            integer: { message: "クラス番号は数値でなければなりません。" },
            between: { min: 1, max: 999999, message: "クラス番号は6桁の数字で入力してください。" },
            stringLength: { min: 1, max: 6, message: "クラス番号はちょうど6桁である必要があります。" }
          }
        },
        "m_class[class_name]": {
          validators: {
            notEmpty: { message: "クラス名は必須です。" },
            stringLength: { max: 100, message: "クラス名は100文字を超えることはできません。" },
            regexp: { regexp: /^(?!\s)(.*\S.*)(?<!\s)$/, message: "クラス名の先頭または末尾にスペースを含めることはできません。" }
          }
        },
        "m_class[priority]": {
          validators: {
            notEmpty: { message: "優先度は必須です。" },
            integer: { message: "優先度は数値でなければなりません。" },
            between: { min: 1, max: 99, message: "優先度は1から99の範囲で入力してください。" }
          }
        },
        "m_class[detail_information_url]": {
          validators: { uri: { message: "有効なURLを入力してください。" } }
        },
        "m_class[time_required]": {
          validators: {
            notEmpty: { message: "必要な時間が必要です。" },
            stringLength: { max: 100, message: "所要時間は100文字以内です。" }
          }
        },
        "m_class[class_content]": {
          validators: { notEmpty: { message: "クラスの内容は必須です。" } }
        },
        "m_class[youtube_url]": {
          validators: {
            uri: { message: "有効なURLを入力してください。" },
            notEmpty: { message: "YoutubeのURLは必須です。" }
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

    // Add event listener to revalidate YouTube URL on input only when visible
    this.youtubeUrlTarget.addEventListener('input', () => {
      if (!this.youtubeFieldTarget.classList.contains('d-none')) {
        this.validator.revalidateField('m_class[youtube_url]');
      }
    });

    // Call toggleYoutubeUrl AFTER initializing the validator
    this.toggleYoutubeUrl();
  }

  toggleYoutubeUrl() {
    const selectedOption = this.classTypeTarget.options[this.classTypeTarget.selectedIndex].text.trim();

    if (selectedOption === "動画") {
      this.youtubeFieldTarget.classList.remove("d-none");  // Show YouTube field
      this.youtubeUrlTarget.disabled = false;  // Enable input

      // Enable YouTube field validations
      this.validator.enableValidator("m_class[youtube_url]", "notEmpty");
      this.validator.enableValidator("m_class[youtube_url]", "uri");
    } else {
      this.youtubeFieldTarget.classList.add("d-none");  // Hide YouTube field
      this.youtubeUrlTarget.disabled = true;  // Disable input

      // Only clear the value if it wasn't in edit mode
      if (!this.formTarget.dataset.editMode) {
        this.youtubeUrlTarget.value = '';  // Clear input only if not editing
      }

      // Disable YouTube field validations
      this.validator.disableValidator("m_class[youtube_url]", "notEmpty");
      this.validator.disableValidator("m_class[youtube_url]", "uri");

      // Clear any existing validation errors
      this.validator.resetField("m_class[youtube_url]");
    }
  }


  validateBeforeSubmit(event) {
    event.preventDefault();

    // Skip YouTube validation if the field is hidden
    if (this.youtubeFieldTarget.classList.contains('d-none')) {
      this.validator.disableValidator("m_class[youtube_url]", "notEmpty");
      this.validator.disableValidator("m_class[youtube_url]", "uri");
    } else {
      this.validator.enableValidator("m_class[youtube_url]", "notEmpty");
      this.validator.enableValidator("m_class[youtube_url]", "uri");
    }

    // Validate the form
    this.validator.validate().then((status) => {
      if (status === "Valid") {
        this.formTarget.submit();
      }
    });
  }
}