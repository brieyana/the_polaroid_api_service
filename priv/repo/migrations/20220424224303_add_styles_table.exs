defmodule ThePolaroidApiService.Repo.Migrations.AddStylesTable do
  use Ecto.Migration

  def change do
    create table(:styles) do
      add :type, :string
    end
  end
end
