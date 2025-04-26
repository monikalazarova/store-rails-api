require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  #running before each test case - loads the fixture called :one from the products.yml file; assigns the fixture object to an instance variable - @product that will be availbale in every test 
  setup do 
    @product = products(:one)
  end

  # writing the tests for the actions
  test "should get index and also should return all the products" do
    #calls GET /products
    get products_url, as: :json 
    assert_response :success

    #parse json into Ruby array of hashes
    json_response = JSON.parse(response.body)

    #ensure that it is an array of products
    assert_kind_of Array, json_response

    #ensure all products are present compares the json response to the db count
    assert_equal Product.count, json_response.size, "Not all products are present"
  end

  test "should show full product details" do 
    #GET /products/:id
    # send the request as json type and expect a json response
    get product_url(@product), as: :json
    # check the response code (200 - ok)
    assert_response :success

    #convert the json to a Ruby hash so keys can be accessed
    json = JSON.parse(response.body)

    #verify that the attributes returned are matching the fixture product
    assert_equal @product.name, json["name"]
    assert_equal @product.description, json["description"]
    assert_equal @product.price.to_s, json["price"].to_s # convert both to string to avoid errors - creates consistency 
    assert_equal @product.available, json["available"]
  end

  test "should create product" do
    #ensure creation of new product by checking if Product.count increases
    assert_difference("Product.count") do
      #a post request to /products with valid params
      post products_url, params: {
        product: {
          name: "New Product",
          description: "New Product to be created",
          price: 130.00,
          available: true
        }
      }, as: :json
    end

    #checks the response status if it is 201 Created
    assert_response :created
  end

  test "should not create invalid product" do
    invalid_product = products (:invalid_product_data)
    #post requst with invalid data
    post products_url, params: {
      product: {
        name: invalid_product.name, # shorter than requested
        description: invalid_product.description, # not valid
        price: invalid_product.price, # invalid price - negative
        available: invalid_product.available # invalid available status when product is created
      }
    }, as: :json
    
    #expected response - 422 unprocessable entity
    assert_response :unprocessable_entity
  end

  test "should update product" do
    #patch request to update the name
    patch product_url(@product), params: {
      product: { name: "New Updated Name" }
    }, as: :json

    assert_response :success
    #reload the product to see the change
    @product.reload
    #assert the name was updated
    assert_equal "New Updated Name", @product.name
  end

  test "should destroy product and return succes message for the deletion" do
    #assert product count decreases by 1
    assert_difference("Product.count", -1) do
      #delete request; as: :json - send and expect JSON request/response
      delete product_url(@product), as: :json
    end

    #ensures it returns HTTP status 200 - due to the message
    assert_response :success

    #access to the message in the response
    json = JSON.parse(response.body)
    assert_equal "Product was deleted successfully", json["message"]
  end

end
