class StaticPagesController < ApplicationController

  def index
  end

  private
  def collection_params
    params.require(:id)
  end

end
