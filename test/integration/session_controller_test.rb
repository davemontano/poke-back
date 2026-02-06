require "test_helper"

class SessionControllerTest < ActionDispatch::IntegrationTest
  test "should create new session" do
    post session_path, params: { email_address: users(:one).email_address, password: "password" }
    assert_response :success
  end

  test "should not create session with invalid credentials" do
    post session_path, params: { email_address: users(:one).email_address, password: "invalid" }
    assert_response :unauthorized
  end

  test "should destroy session" do
    assert_changes -> { Session.count } do
      delete session_path, headers: { "Authorization" => "Bearer #{sessions(:one).token}" }
    end
    assert_nil Current.session
    assert_response :success
  end

  test "should not destroy session with an invalid token" do
    delete session_path, headers: { "Authorization" => "Bearer invalid" }
    assert_response :unauthorized
  end
end
