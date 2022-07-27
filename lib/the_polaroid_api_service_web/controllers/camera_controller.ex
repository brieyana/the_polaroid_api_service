defmodule ThePolaroidApiServiceWeb.CameraController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Cameras

  def index(conn, %{}) do
    cameras = Cameras.get_cameras()

    render(conn, "index.json", cameras: cameras)
  end

  def get_cameras_by_feature(conn, %{"feature_name" => feature_name}) do
    cameras = Cameras.get_cameras_by_feature(feature_name)

    render(conn, "index.json", cameras: cameras)
  end

  def show(conn, %{"camera_id" => camera_id}) do
    camera =
      camera_id
      |> String.to_integer()
      |> Cameras.get_camera_by_id()

    render(conn, "show.json", camera: camera)
  end

  def get_random_camera(conn, %{}) do
    max = length(Cameras.get_cameras())

    camera =
      Enum.random(1..max)
      |> Cameras.get_camera_by_id()

    render(conn, "show.json", camera: camera)
  end
end
