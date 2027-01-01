class CreateDocument < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.references :client, null: false, foreign_key: true
      t.string :kind, null: false
      t.datetime :checked_at, null: false

      t.timestamps
    end
  end
end
