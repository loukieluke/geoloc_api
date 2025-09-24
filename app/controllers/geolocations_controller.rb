class GeolocationsController < ApplicationController
    before_action :set_geolocation, only: [:show, :destroy]

    def create
        ip_or_url = params[:ip] || params[:url]
        return render json: { error: "Missing ip or url" }, status: :bad_request unless ip_or_url

        service = IpstackService.new
        result = service.lookup(ip_or_url)

        if result.nil? || result["error"]
            return render json: { error: "Geolocation lookup failed" }, status: :unprocessable_entity
        end

        geolocation = Geolocation.create(
            ip: result["ip"],
            url: params[:url],
            country: result["country_name"],
            region: result["region_name"],
            latitude: result["latitude"],
            longitude: result["longitude"],
            raw_response: result
        )

        render json: geolocation, status: :created
    end

    # GET /geolocations/:id
    def show
        render json: @geolocation
    end

    # DELETE /geolocations/:id
    def destroy
        @geolocation.destroy
        head :no_content
    end

    private

    def set_geolocation
        @geolocation = Geolocation.find(params[:id])
    rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
    end
end
