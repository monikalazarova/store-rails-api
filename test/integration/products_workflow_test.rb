require "test_helper"

class ProductWorkflowTest < ActionDispatch::IntegrationTest

    #Create a new product
    test "should create a new product" do
        post"/products", params: {
            product: {
                name: "Test Product Name",
                description: "Testing the Description",
                price: 99.99,
                available: true
            }
        }, as: :json

        assert_response :created
        json_response = JSON.parse(response.body)
        assert_equal "Test Product Name", json_response["name"]
        assert_equal true, json_response["available"]
    end

    #Edit an existing product
    test "should update a product" do
        product = Product.create!(
            name: "Test Old Name",
            description: "Testing the Description",
            price: 99.99,
            available: true
        )

        patch "/products/#{product.id}", params: {
            product: {
                name:"Test Updated Name",
                available: false
            }
        }, as: :json

        assert_response :success
        product.reload
        assert_equal "Test Updated Name", product.name
        assert_equal false, product.available
    end

    #Delete a product
    test "should delete a product" do
        product = Product.create!(
            name: "Test Delete Name",
            description: "Testing the Description",
            price: 99.99,
            available: true
        )

        assert_difference("Product.count", -1) do
            delete "/products/#{product.id}", as: :json
        end

        #expecting a response message and not 204 no content
        assert_response :success
        json_response = JSON.parse(response.body)
        assert_equal "Product was deleted successfully", json_response["message"]
    end

    #Fetch all products
    test "should get products" do
        get "/products", as: :json
        assert_response :success
        assert_match "application/json", @response.media_type
    end
end