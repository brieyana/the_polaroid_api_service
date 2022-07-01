defmodule ThePolaroidApiServiceWeb.SeriesController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Series

  def index(conn, %{}) do
    series = Series.get_series()

    render(conn, "index.json", series: series)
  end

  def show(conn, %{"series_id" => series_id}) do
    series =
      series_id
      |> String.to_integer()
      |> Series.get_series_by_id()

    render(conn, "show.json", series: series)
  end
end
