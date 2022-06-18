defmodule Ecto.Series do
  import Ecto.Changeset
  use Ecto.Schema

  schema "series" do
    field :name, :string
    belongs_to :type, ThePolaroidApiService.Type
    has_many :cameras, ThePolaroidApiService.Camera
  end

  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:name])
    |> validate_required([:name])
  end
end
