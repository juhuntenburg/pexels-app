class StaticPagesController < ApplicationController

  def index
    @photos = []

    if collection_params[:id]
      client = Pexels::Client.new(ENV["pexel_key"])
      @photos = client.collections[collection_params[:id], type: 'photos'].media
      @title = client.collections.all.collections.find(collection_params[:id]).first.title
    end
  end

  private
  def collection_params
    params.permit(:id)
  end

end
