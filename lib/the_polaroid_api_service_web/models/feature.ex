defmodule ThePolaroidApiService.Feature do
  import Ecto.Changeset
  use Ecto.Schema

  schema "features" do
    field :name, :string
    many_to_many :cameras, ThePolaroidApiService.Camera, join_through: "cameras_features"
  end

  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:name])
    |> validate_required([:name])
  end
end
