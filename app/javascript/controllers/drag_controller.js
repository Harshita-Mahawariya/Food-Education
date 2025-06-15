import { Controller } from "@hotwired/stimulus"
import { Sortable } from "sortablejs"
import Rails from "@rails/ujs"

export default class extends Controller {
  connect() {
    this.sortable = Sortable.create(this.element,{
      onEnd: this.end.bind(this)
    })
  }

  end(event){
    let id = event.item.dataset.id
    let data = new FormData()
    const itemIds = [];
    let sorted_array = document.querySelectorAll('.attch_ids')

    sorted_array.forEach(item => itemIds.push(item.getAttribute('data-id')));

    data.append('position', itemIds)

    Rails.ajax({
      url: this.data.get('url').replace(':id', id),
      type: "PATCH",
      data: data
    });
  }
}