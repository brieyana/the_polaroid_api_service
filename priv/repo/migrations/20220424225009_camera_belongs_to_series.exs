defmodule ThePolaroidApiService.Repo.Migrations.CameraBelongsToSeries do
  use Ecto.Migration

  def change do
    alter table(:cameras) do
      add :series_id, references(:series)
    end
  end
end
