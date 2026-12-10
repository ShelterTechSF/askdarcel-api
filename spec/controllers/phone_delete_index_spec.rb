# frozen_string_literal: true

require 'rails_helper'

RSpec.describe PhonesController, type: :controller do
  it 'refreshes the resource and every child service after deleting a phone' do
    resource = double('resource')
    service = double('service')
    phone = double('phone', resource: resource)
    allow(Phone).to receive(:find).with('12').and_return(phone)
    allow(Rails.configuration.x.algolia).to receive(:enabled).and_return(true)
    expect(phone).to receive(:delete).ordered
    expect(resource).to receive(:reload).ordered.and_return(resource)
    expect(resource).to receive(:index!).ordered
    allow(resource).to receive(:services).and_return([service])
    expect(service).to receive(:index!)

    delete :destroy, params: { id: 12 }
    expect(response).to have_http_status(:no_content)
  end
end
