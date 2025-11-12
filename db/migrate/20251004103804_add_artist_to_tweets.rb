class AddArtistToTweets < ActiveRecord::Migration[7.2]
  def change
    add_column :tweets, :artist, :string
  end
end
