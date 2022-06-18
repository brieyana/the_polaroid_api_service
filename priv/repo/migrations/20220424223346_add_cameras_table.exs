defmodule ThePolaroidApiService.Repo.Migrations.AddCamerasTable do
  use Ecto.Migration

  def change do
    create table(:cameras) do
      add :name, :string
      add :release_year, :integer
      add :focal_length, :string
      add :shutter_speed, :string
      add :aperture, :string
    end
  end
end
