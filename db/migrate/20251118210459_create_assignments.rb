class CreateAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :assignments do |t|
      t.references :project, null: false, foreign_key: true
      t.references :staff, null: false, foreign_key: true
      t.integer :hours

      t.timestamps
    end
  end
end
