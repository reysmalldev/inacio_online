// app/javascript/controllers/select_loader_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["select"]
  static values = { url: String }

  connect() {
    this.loadOptions()
  }

  async loadOptions() {
    try {
      console.log(this.urlValue)
      const response = await fetch(this.urlValue)
      const data = await response.json()
      
      this.selectTarget.innerHTML = '<option value="">Select the Father</option>'
      
      data.forEach(item => {
        const option = new Option(item.name, item.id)
        this.selectTarget.add(option)
      })
    } catch (error) {
      console.error("Failed to load BigSkills:", error)
    }
  }
}