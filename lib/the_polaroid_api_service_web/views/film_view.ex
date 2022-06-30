defmodule ThePolaroidApiServiceWeb.FilmView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.FilmView

  def render("film.json", %{film: film}) do
    %{
      type: film.type,
      photos_per_pack: film.photos_per_pack,
      price: film.price,
      asa: film.asa,
      image_width: film.image_width,
      image_height: film.image_height,
      has_color: film.has_color,
      contains_battery: film.contains_battery
    }
  end

  def render("index.json", %{film: film}) do
    render_many("film.json", FilmView, film)
  end

  def render("show.json", %{film: film}) do
    render_one("film.json", FilmView, film)
  end
end
