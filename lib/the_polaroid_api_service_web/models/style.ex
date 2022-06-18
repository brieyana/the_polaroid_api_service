defmodule ThePolaroidApiService.Style do
  import Ecto.Changeset
  use Ecto.Schema

  schema "styles" do
    field :type, :string
    has_many :cameras, ThePolaroidApiService.Camera
  end

  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:type])
    |> validate_required([:type])
  end
end
