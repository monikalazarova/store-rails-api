require "test_helper"

class ProductTest < ActiveSupport::TestCase

  test "should not save product without name" do
    product = Product.new(
      description: "There is no name for this product",
      price: 100.00,
      available: true
    )
    assert_not product.save, "Saved the product without a name"
  end

  test "should not save product without description" do
    product = Product.new(
      name: "No description", 
      price: 100.00,
      available: true
    )
    assert_not product.save, "Saved the product without description"
  end

  test "should not save product without price" do
    product = Product.new(
      name: "No price", 
      description: "The price is missing",
      available: true
    )
    assert_not product.save, "Saved the product without price"
  end

  test "should not save product with price <= 0" do
    product = Product.new(
      name: "Price is not valid", 
      description: "The price should be greater than zero",
      price: -100.00,
      available: true
    )
    assert_not product.save, "Saved the product with price <= 0"
  end

  test "should not save product when availability is false" do
    product = Product.new(
      name: "The product is not available", 
      description: "The product doesn't have availability",
      price: 100.00,
      available: false
    )
    assert_not product.save, "Saved the product with availability set to false"
  end

  test "should save product when availability is true" do
    product = Product.new(
      name: "The product is available", 
      description: "The product has availability",
      price: 100.00,
      available: true
    )
    assert product.save, "Did not save the product with availability set to true"
  end

  #test the length of the name
  test "should not save product with name shorter than 5 characters" do
    product = Product.new(
      name: "Nope", 
      description: "The description has enough characters based on the validation",
      price: 100.00,
      available: true
    )
    assert_not product.save, "Saved the product with a name that is less than 5 characters"
  end

  test "should not save product with name greater than 50 characters" do
    product = Product.new(
      name: "Nope" * 13, 
      description: "The description has enough characters based on the validation",
      price: 100.00,
      available: true
    )
    assert_not product.save, "Saved the product with a name that is longer than 50 characters"
  end

  test "should save product with valid name length" do
    product = Product.new(
      name: "Product name - valid", 
      description: "The description has enough characters based on the validation",
      price: 100.00,
      available: true
    )
    assert product.save, "Did not save the product with a valid name length"
  end

  #test the length of the description
  test "should not save product with description shorter than 20 characters" do
    product = Product.new(
      name: "The name is valid as per validation", 
      description: "Not enough char",
      price: 100.00,
      available: true
    )
    assert_not product.save, "Saved the product with a description that is less than 20 characters"
  end

  test "should not save product with description longer than 500 characters" do
    product = Product.new(
      name: "Valid Name", 
      description: "Too longgg" * 51,
      price: 100.00,
      available: true
    )
    assert_not product.save, "Saved the product with a description that is longer than 500 characters"
  end

  test "should save product with valid description length" do
    product = Product.new(
      name: "Product name - valid", 
      description: "The description has enough characters",
      price: 100.00,
      available: true
    )
    assert product.save, "Did not save the product with a valid description length"
  end

  #valid products should be saved
  test "should save product that is valid" do
    product = Product.new(
      name: "Product name - valid", 
      description: "The description has enough characters based on the validation",
      price: 100.00,
      available: true
    )
    assert product.save, "Did not save a product that is valid"
  end

end
