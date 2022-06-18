defmodule ThePolaroidApiService.Repo.Migrations.AddSeriesTable do
  use Ecto.Migration

  def change do
    create table(:series) do
      add :name, :string
    end
  end
end
