defmodule ThePolaroidApiService.Repo.Migrations.SeriesBelongsToType do
  use Ecto.Migration

  def change do
    alter table(:series) do
      add :type_id, references(:types)
    end
  end
end
