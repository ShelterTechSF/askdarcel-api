# frozen_string_literal: true

require 'rails_helper'

RSpec.describe InstructionsController, type: :controller do
  it 'refreshes the service after an instruction update succeeds' do
    service = double('service')
    instruction = double('instruction', service: service)
    allow(Instruction).to receive(:find).with('12').and_return(instruction)
    expect(instruction).to receive(:instruction=).with('Bring ID').ordered
    expect(instruction).to receive(:save).ordered.and_return(true)
    allow(Rails.configuration.x.algolia).to receive(:enabled).and_return(true)
    expect(service).to receive(:reload).ordered.and_return(service)
    expect(service).to receive(:index!).ordered
    allow(InstructionsPresenter).to receive(:present).with(instruction).and_return(instruction: { id: 12,
                                                                                                  instruction: 'Bring ID' })

    put :update, params: { id: 12, instruction: { instruction: 'Bring ID' } }
    expect(response).to have_http_status(:ok)
  end
end
