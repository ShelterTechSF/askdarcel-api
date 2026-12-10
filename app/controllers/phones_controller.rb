# frozen_string_literal: true

class PhonesController < ApplicationController
  def destroy
    phone = Phone.find params[:id]
    phone.delete

    return unless Rails.configuration.x.algolia.enabled && phone.resource

    resource = phone.resource.reload
    resource.index!
    resource.services.each(&:index!)
  end
end
