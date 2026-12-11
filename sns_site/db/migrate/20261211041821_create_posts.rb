class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.integer :user_id
      t.string :title
      t.text :comment

      t.timestamps
    end
  end
end
