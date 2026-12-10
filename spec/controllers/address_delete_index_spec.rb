# frozen_string_literal: true

require 'rails_helper'

RSpec.describe AddressesController, type: :controller do
  [true, false].each do |associated|
    it "refreshes addresses after removal or retry (associated: #{associated})" do
      address = double('address')
      addresses = double('addresses')
      service = double('service', addresses: addresses)
      allow(Service).to receive(:find_by_id).with('1').and_return(service)
      allow(Address).to receive(:find_by_id).with('2').and_return(address)
      allow(addresses).to receive(:include?).with(address).and_return(associated)
      allow(Rails.configuration.x.algolia).to receive(:enabled).and_return(true)
      expect(addresses).to receive(:delete).with(address).ordered if associated
      expect(service).to receive(:reload).ordered.and_return(service)
      expect(service).to receive(:index!).ordered

      delete :destroy, params: { service_id: 1, id: 2 }
      expect(response.status).to eq(associated ? 204 : 200)
    end
  end
end
