class CreateSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :skills do |t|
      t.string :name
      t.float :proficiency
      t.string :icon_class_css
      t.references :big_skill, null: false, foreign_key: true

      t.timestamps
    end
  end
end
