class Api::v1::BrandsController < ApplicationRecord
  def index
  
  end

  # return products for a brand
  def products
    @brand_products = Brand.include(:products).where(id: params[:id])
    render json: { brand_products: @brand_products }, status: :ok
  end
end