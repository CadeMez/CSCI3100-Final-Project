class CreateFollowUps < ActiveRecord::Migration[7.1]
  def change
    create_table :follow_ups do |t|
      t.references :contact, null: false, foreign_key: true
      t.references :author, null: false, foreign_key: { to_table: :users }
      t.string :description
      t.date :due_on

      t.timestamps
    end
  end
end
