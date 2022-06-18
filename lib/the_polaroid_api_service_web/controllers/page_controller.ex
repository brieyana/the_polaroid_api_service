defmodule ThePolaroidApiServiceWeb.PageController do
  use ThePolaroidApiServiceWeb, :controller

  def show(conn, _params) do
    page = %{title: "foo"}

    render(conn, "show.json", page: page)
  end
end
