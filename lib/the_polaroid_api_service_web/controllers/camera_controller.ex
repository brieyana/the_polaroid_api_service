defmodule ThePolaroidApiServiceWeb.CameraController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Cameras

  def index(conn, _params) do
    cameras = Cameras.get_all_cameras()

    render(conn, "index.json", cameras: cameras)
  end

  def show(conn, params) do
    id = params["id"] |> String.to_integer()
    camera = Cameras.get_camera_by_id(id)

    render(conn, "show.json", camera: camera)
  end
end
