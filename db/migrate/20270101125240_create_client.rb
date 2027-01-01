class CreateClient < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :name
      t.string :status

      t.timestamps
    end
  end
end
