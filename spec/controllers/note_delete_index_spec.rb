# frozen_string_literal: true

require 'rails_helper'

RSpec.describe NotesController, type: :controller do
  %i[resource service].each do |owner_type|
    it "refreshes the #{owner_type} after deleting its note" do
      owner = double('owner')
      note = double('note', resource: nil, service: nil)
      allow(note).to receive(owner_type).and_return(owner)
      allow(Note).to receive(:find).with('12').and_return(note)
      allow(Rails.configuration.x.algolia).to receive(:enabled).and_return(true)
      expect(note).to receive(:delete).ordered
      expect(owner).to receive(:reload).ordered.and_return(owner)
      expect(owner).to receive(:index!).ordered

      delete :destroy, params: { id: 12 }
      expect(response).to have_http_status(:no_content)
    end
  end
end
