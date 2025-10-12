class CreateLinks < ActiveRecord::Migration[8.0]
  def change
    create_table :links do |t|
      t.text :original_url
      t.string :short_code
      t.integer :clicks_count
      t.string :session_id

      t.timestamps
    end
    add_index :links, :short_code
    add_index :links, :session_id
  end
end
