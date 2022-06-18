defmodule ThePolaroidApiService.Repo.Migrations.AddCamerasFeaturesTable do
  use Ecto.Migration

  def change do
    create table(:cameras_features) do
      add :camera_id, references(:cameras)
      add :feature_id, references(:features)
    end

    create unique_index(:cameras_features, [:camera_id, :feature_id])
  end
end
