defmodule ThePolaroidApiServiceWeb.FilmController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Film

  def index(conn, _params) do
    film = Film.get_film()

    render(conn, "index.json", film: film)
  end

  def show(conn, %{"film_id" => film_id}) do
    film =
      film_id
      |> String.to_integer()
      |> Film.get_film_by_id()

    render(conn, "show.json", film: film)
  end
end
