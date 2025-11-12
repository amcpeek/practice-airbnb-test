require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    skip "Invalid route helper"
    get users_new_url
    assert_response :success
  end

  test "should get create" do
    skip "Invalid route helper"
    get users_create_url
    assert_response :success
  end

  test "should get show" do
    skip "Invalid route helper"
    get users_show_url
    assert_response :success
  end

  test "should get edit" do
    skip "Invalid route helper"
    get users_edit_url
    assert_response :success
  end

  test "should get updat" do
    skip "Invalid route helper"
    get users_updat_url
    assert_response :success
  end
end
