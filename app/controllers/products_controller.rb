class ProductsController < ApplicationController
    before_action :set_product, only: [:show, :update, :destroy]

    #retun all products in the db
    def index
        #local variable products declared
        products = Product.all
        render json: products
    end

    #Get a specific product by id - GET
    def show
        if @product
            render json: @product
        else
            render json: { error: 'Product not found' }, status: :not_found
        end
    end

    #create a new product - POST
    def create
        product = Product.new(product_params)

        if product.save
            render json: product, status: :created
        else
            render json: product.errors, status: :unprocessable_entity
        end
    end

    #update an existing product by id - PUT
    def update
        if @product.update(product_params)
            render json: @product
        else
            render json: @product.errors, status: :unprocessable_entity
        end
    end

    #delete an product by id - DESTROY/ DELETE
    def destroy
        @product.destroy
        render json: { message: 'Product was deleted successfully' }, status: :ok
    end

    
    private

    #set product by id for show, update and destroy actions
    def set_product
        @product = Product.find_by(id: params[:id])
    end
    
    #product_params - only name, description, price and available parameters allowed upon creation or when updating the product
    def product_params
        params.require(:product).permit(:name, :description, :price, :available)
    end
end
