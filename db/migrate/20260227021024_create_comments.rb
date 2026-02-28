class CreateComments < ActiveRecord::Migration[7.1]
  def change
    create_table :comments do |t|
      # テキストのためのカラムを追加
      t.text :content, null: false
      # userおよびprototypeを参照するための外部キー（references型）
      t.references :user,      null: false, foreign_key: true
      t.references :prototype, null: false, foreign_key: true
      t.timestamps
    end
  end
end
