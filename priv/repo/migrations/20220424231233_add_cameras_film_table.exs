defmodule ThePolaroidApiService.Repo.Migrations.AddCamerasFilmTable do
  use Ecto.Migration

  def change do
    create table(:cameras_film) do
      add :camera_id, references(:cameras)
      add :film_id, references(:film)
    end

    create unique_index(:cameras_film, [:camera_id, :film_id])
  end
end
