class CreateGeolocations < ActiveRecord::Migration[8.0]
  def change
    create_table :geolocations do |t|
      t.string :ip
      t.string :url
      t.string :country
      t.string :region

      t.timestamps
    end
  end
end
