require "test_helper"

class GeolocationsControllerTest < ActionDispatch::IntegrationTest
  test "should create geolocation" do
    # Stub external response
    stub_request(:get, /api.ipstack.com/).to_return(
      status: 200,
      body: {
        ip: "134.201.250.155",
        country_name: "United States"
      }.to_json,
      headers: { 'Content-Type' => 'application/json'}
    )

    post geolocations_url, 
      params: { ip: "134.201.250.155" }, 
      headers: { "Authorization" => "Bearer secret123" },
      as: :json

    assert_response :created
    body = JSON.parse(response.body)
    assert_equal "134.201.250.155", body["ip"]
    assert_equal "United States", body["country"]  
  end
end
