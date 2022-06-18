defmodule ThePolaroidApiService.Type do
  import Ecto.Changeset
  use Ecto.Schema

  schema "types" do
    field :name, :string
    has_many :series, ThePolaroidApiService.Series
    has_many :cameras, ThePolaroidApiService.Camera
  end

  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:name])
    |> validate_required([:name])
  end
end
