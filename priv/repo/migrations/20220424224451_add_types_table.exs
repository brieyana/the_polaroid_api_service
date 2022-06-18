defmodule ThePolaroidApiService.Repo.Migrations.AddTypesTable do
  use Ecto.Migration

  def change do
    create table(:types) do
      add :name, :string
    end
  end
end
