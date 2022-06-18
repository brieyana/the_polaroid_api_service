defmodule ThePolaroidApiServiceWeb.CameraView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.CameraView

  def render("camera.json", %{camera: camera}) do
    %{
      name: camera.name,
      release_year: camera.release_year
    }
  end

  def render("index.json", %{cameras: cameras}) do
    render_many(cameras, CameraView, "camera.json")
  end

  def render("show.json", %{camera: camera}) do
    render_one(camera, CameraView, "camera.json")
  end
end
