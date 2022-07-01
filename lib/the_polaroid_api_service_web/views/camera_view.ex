defmodule ThePolaroidApiServiceWeb.CameraView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.CameraView
  alias ThePolaroidApiServiceWeb.FeatureView
  alias ThePolaroidApiServiceWeb.FilmView

  def render("camera.json", %{camera: camera}) do
    %{
      id: camera.id,
      name: camera.name,
      style: camera.style,
      type: camera.type,
      series: camera.series,
      film: present_film(camera.film),
      features: present_features(camera.features),
      release_year: camera.release_year,
      focal_length: camera.focal_length,
      shutter_speed: camera.shutter_speed,
      aperture: camera.aperture
    }
  end

  def render("index.json", %{cameras: cameras}) do
    render_many(cameras, CameraView, "camera.json")
  end

  def render("show.json", %{camera: camera}) do
    render_one(camera, CameraView, "camera.json")
  end

  def present_features(features) do
    FeatureView.render("index.json", features: features)
  end

  def present_film(film) do
    FilmView.render("index.json", film: film)
  end
end
