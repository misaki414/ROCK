class AddSongToTweets < ActiveRecord::Migration[7.2]
  def change
    add_column :tweets, :song, :string
  end
end
