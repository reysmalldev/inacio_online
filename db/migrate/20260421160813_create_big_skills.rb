class CreateBigSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :big_skills do |t|
      t.string :name
      t.string :icon_class_css

      t.timestamps
    end
  end
end
