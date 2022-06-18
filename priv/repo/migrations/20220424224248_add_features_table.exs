defmodule ThePolaroidApiService.Repo.Migrations.AddFeaturesTable do
  use Ecto.Migration

  def change do
    create table(:features) do
      add :name, :string
    end
  end
end
