class CreateClassSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :class_sessions do |t|
      t.string :name
      t.integer :day
      t.time :start_time

      t.timestamps
    end
  end
end
