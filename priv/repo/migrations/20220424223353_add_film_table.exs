defmodule ThePolaroidApiService.Repo.Migrations.AddFilmTable do
  use Ecto.Migration

  def change do
    create table(:film) do
      add :type, :string
      add :image_width, :decimal
      add :image_height, :decimal
      add :photos_per_pack, :integer
      add :has_color, :boolean
      add :has_b_and_w, :boolean
      add :contains_battery, :boolean
      add :price, :decimal
      add :asa, :integer
    end
  end
end
