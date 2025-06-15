import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="tinymce"
export default class extends Controller {
  connect() {
    this.initEditor();
  }
  // Disconnects to controller
  disconnect() {
    this.destroyEditor();
  }
  // Editor's functionality 
  initEditor() {
    if (this.element.value.trim() !== "") {
      this.element.value = this.element.value.trim(); // Ensure clean HTML content
    }
    // Options and design
    tinymce.init({
      target: this.element, // Use `target` instead of `selector`
      height: 300,
      plugins: "link image code",
      word_wrap: true,
      skin: false,
      content_css: false,
      toolbar: "undo redo | importword exportword exportpdf | revisionhistory | aidialog aishortcuts | blocks fontsizeinput | bold italic | align numlist bullist | link image | table math media pageembed | lineheight  outdent indent | strikethrough forecolor backcolor formatpainter removeformat | charmap emoticons checklist | code fullscreen preview | save print | pagebreak anchor codesample footnotes mergetags | addtemplate inserttemplate | addcomment showcomments | ltr rtl casechange | spellcheckdialog a11ycheck",
    });
  }
  // Destory once data is deleted
  destroyEditor() {
    if (tinymce.get(this.element.id)) {
      tinymce.get(this.element.id).remove();
    }
  }
}
