alias ThePolaroidApiServiceWeb, as: ServiceWeb

defmodule ServiceWeb.Type do
  use Ecto.Schema

  schema "types" do
    field :name, :string
    has_many :series, ServiceWeb.Series
    has_many :cameras, ServiceWeb.Camera
  end
end
