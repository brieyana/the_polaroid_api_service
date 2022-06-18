defmodule ThePolaroidApiService.Camera do
  import Ecto.Changeset
  use Ecto.Schema

  schema "cameras" do
    field :name, :string
    field :release_year, :integer
    field :focal_length, :string
    field :shutter_speed, :string
    field :aperture, :string
    belongs_to :style, ThePolaroidApiService.Style
    belongs_to :type, ThePolaroidApiService.Type
    belongs_to :series, ThePolaroidApiService.Series
    many_to_many :film, ThePolaroidApiService.Film, join_through: "cameras_film"
    many_to_many :features, ThePolaroidApiService.Feature, join_through: "cameras_features"
  end

  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:name])
    |> validate_required([:name])
  end
end
