# frozen_string_literal: true

require 'rails_helper'

RSpec.describe InstructionsController, type: :controller do
  it 'refreshes the service after an instruction has persisted' do
    service = double('service')
    instruction = double('instruction', persisted?: true, service: service)
    expect(Instruction).to receive(:create).with(service_id: '33', instruction: 'Bring ID').ordered.and_return(instruction)
    allow(Rails.configuration.x.algolia).to receive(:enabled).and_return(true)
    expect(service).to receive(:reload).ordered.and_return(service)
    expect(service).to receive(:index!).ordered
    allow(InstructionsPresenter).to receive(:present).with(instruction).and_return(instruction: { id: 12,
                                                                                                  instruction: 'Bring ID' })

    post :create, params: { instruction: { service_id: 33, instruction: 'Bring ID' } }
    expect(response).to have_http_status(:created)
  end
end
