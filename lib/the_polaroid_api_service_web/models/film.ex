alias ThePolaroidApiServiceWeb, as: ServiceWeb

defmodule ServiceWeb.Film do
  use Ecto.Schema

  schema "film" do
    field :type, :string
    field :image_width, :decimal
    field :image_height, :decimal
    field :photos_per_pack, :integer
    field :has_color, :boolean
    field :has_b_and_w, :boolean
    field :contains_battery, :boolean
    field :price, :decimal
    field :asa, :integer
    many_to_many :cameras, ServiceWeb.Camera, join_through: "cameras_film"
  end
end
