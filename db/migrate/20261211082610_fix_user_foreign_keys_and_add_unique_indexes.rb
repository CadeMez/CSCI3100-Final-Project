class FixUserForeignKeysAndAddUniqueIndexes < ActiveRecord::Migration[7.1]
  def up
    replace_foreign_key :workspaces, :owner_id
    replace_foreign_key :notes, :author_id
    replace_foreign_key :follow_ups, :author_id
    replace_foreign_key :events, :creator_id

    add_index :memberships, [:user_id, :workspace_id], unique: true, if_not_exists: true
    add_index :invitations, [:event_id, :user_id], unique: true, if_not_exists: true
    change_column_default :invitations, :status, from: nil, to: "pending"
  end

  def down
    remove_index :memberships, column: [:user_id, :workspace_id]
    remove_index :invitations, column: [:event_id, :user_id]
    change_column_default :invitations, :status, from: "pending", to: nil

    replace_foreign_key :workspaces, :owner_id, :owners
    replace_foreign_key :notes, :author_id, :authors
    replace_foreign_key :follow_ups, :author_id, :authors
    replace_foreign_key :events, :creator_id, :creators
  end

  private

  def replace_foreign_key(table, column, target_table = :users)
    remove_foreign_key table, column: column
    add_foreign_key table, target_table, column: column
  end
end
