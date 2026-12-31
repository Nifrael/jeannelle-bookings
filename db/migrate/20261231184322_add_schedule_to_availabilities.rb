class AddScheduleToAvailabilities < ActiveRecord::Migration[8.1]
  def change
    add_column :availabilities, :starts_at, :datetime
    add_column :availabilities, :ends_at, :datetime
    add_column :availabilities, :cancelled_at, :datetime
  end
end
