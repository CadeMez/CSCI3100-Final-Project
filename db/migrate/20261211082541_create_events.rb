class CreateEvents < ActiveRecord::Migration[7.1]
  def change
    create_table :events do |t|
      t.references :workspace, null: false, foreign_key: true
      t.references :creator, null: false, foreign_key: { to_table: :users }
      t.string :title
      t.datetime :starts_at
      t.datetime :ends_at
      t.boolean :cancelled

      t.timestamps
    end
  end
end
