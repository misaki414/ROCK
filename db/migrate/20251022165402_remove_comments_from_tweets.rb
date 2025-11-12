class RemoveCommentsFromTweets < ActiveRecord::Migration[7.2]
  def change
    remove_column :tweets, :comments, :string
  end
end
