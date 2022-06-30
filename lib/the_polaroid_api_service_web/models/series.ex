alias ThePolaroidApiServiceWeb, as: ServiceWeb

defmodule ServiceWeb.Series do
  use Ecto.Schema

  schema "series" do
    field :name, :string
    belongs_to :type, ServiceWeb.Type
    has_many :cameras, ServiceWeb.Camera
  end
end
