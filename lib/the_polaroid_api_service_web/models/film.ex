defmodule ThePolaroidApiService.Film do
  import Ecto.Changeset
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
    many_to_many :cameras, ThePolaroidApiService.Camera, join_through: "cameras_film"
  end

  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:type])
    |> validate_required([:type])
  end
end
