class Api::v1::BrandsController < ApplicationRecord
  def index
  
  end

  # return products for a brand
  def products
    Brand.include(:products).where(id: params[:id])
  end
end