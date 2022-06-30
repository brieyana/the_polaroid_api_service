alias ThePolaroidApiServiceWeb, as: ServiceWeb

defmodule ServiceWeb.Camera do
  use Ecto.Schema

  schema "cameras" do
    field :name, :string
    field :release_year, :integer
    field :focal_length, :string
    field :shutter_speed, :string
    field :aperture, :string
    belongs_to :style, ServiceWeb.Style
    belongs_to :type, ServiceWeb.Type
    belongs_to :series, ServiceWeb.Series
    many_to_many :film, ServiceWeb.Film, join_through: "cameras_film"
    many_to_many :features, ServiceWeb.Feature, join_through: "cameras_features"
  end
end
