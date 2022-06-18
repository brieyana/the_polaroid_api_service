defmodule ThePolaroidApiService.Repo.Migrations.CameraBelongsToType do
  use Ecto.Migration

  def change do
    alter table(:cameras) do
      add :type_id, references(:types)
    end
  end
end
