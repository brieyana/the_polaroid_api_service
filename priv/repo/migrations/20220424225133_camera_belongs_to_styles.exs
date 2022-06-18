defmodule ThePolaroidApiService.Repo.Migrations.CameraBelongsToStyles do
  use Ecto.Migration

  def change do
    alter table(:cameras) do
      add :style_id, references(:styles)
    end
  end
end
