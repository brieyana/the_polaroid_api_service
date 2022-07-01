defmodule ThePolaroidApiServiceWeb.TypeController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Types

  def index(conn, %{}) do
    types = Types.get_types()

    render(conn, "index.json", types: types)
  end

  def show(conn, %{"type_id" => type_id}) do
    type =
      type_id
      |> String.to_integer()
      |> Types.get_type_by_id()

    render(conn, "show.json", type: type)
  end
end
