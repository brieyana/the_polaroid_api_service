defmodule ThePolaroidApiServiceWeb.CameraView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.CameraView
  alias ThePolaroidApiServiceWeb.FilmView
  alias ThePolaroidApiServiceWeb.FeatureView

  def render("camera.json", %{camera: camera}) do
    %{
      name: camera.name,
      style: camera.style,
      type: camera.type,
      series: camera.series,
      film: FilmView.render("index.json", film: camera.film),
      features: FeatureView.render("index.json", features: camera.features),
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
end
