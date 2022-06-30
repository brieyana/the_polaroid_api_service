alias ThePolaroidApiServiceWeb, as: ServiceWeb

defmodule ServiceWeb.Feature do
  use Ecto.Schema

  schema "features" do
    field :name, :string
    many_to_many :cameras, ServiceWeb.Camera, join_through: "cameras_features"
  end
end
