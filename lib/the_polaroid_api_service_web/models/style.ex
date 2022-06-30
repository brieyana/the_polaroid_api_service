alias ThePolaroidApiServiceWeb, as: ServiceWeb

defmodule ServiceWeb.Style do
  use Ecto.Schema

  schema "styles" do
    field :type, :string
    has_many :cameras, ServiceWeb.Camera
  end
end
