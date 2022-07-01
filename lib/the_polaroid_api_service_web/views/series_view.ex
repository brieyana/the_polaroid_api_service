defmodule ThePolaroidApiServiceWeb.SeriesView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.SeriesView

  def render("series.json", %{series: series}) do
    %{
      id: series.id,
      name: series.name
    }
  end

  def render("index.json", %{series: series}) do
    render_many(series, SeriesView, "series.json")
  end

  def render("show.json", %{series: series}) do
    render_one(series, SeriesView, "series.json")
  end
end
