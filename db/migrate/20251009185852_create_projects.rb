class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :name
      t.string :stage
      t.integer :priority
      t.date :eta
      t.date :next_activity_date

      t.timestamps
    end
  end
end
