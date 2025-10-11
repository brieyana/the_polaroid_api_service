defmodule ThePolaroidApiServiceWeb.CameraController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Cameras

  use Params

  defparams(
    camera_params(%{
      camera_id: :integer,
      feature_name: :string
    })
  )

  def index(conn, %{}) do
    cameras = Cameras.get_cameras()

    conn
    |> put_status(:ok)
    |> render("index.json", cameras: cameras)
  end

  def get_cameras_by_feature(conn, %{"feature_name" => feature_name}) do
    cameras = Cameras.get_cameras_by_feature(feature_name)

    conn
    |> put_status(:ok)
    |> render("index.json", cameras: cameras)
  end

  def show(conn, params) do
    changeset = camera_params(params)

    case changeset.valid? do
      true ->
        data = Params.data(changeset)

        camera =
          data.camera_id
          |> Cameras.get_camera_by_id()

        conn
        |> put_status(:ok)
        |> render("show.json", camera: camera)

      false ->
        conn
        |> resp(404, "Not found")
        |> send_resp()
    end
  end

  def get_random_camera(conn, %{}) do
    max = length(Cameras.get_cameras())

    camera =
      Enum.random(1..max)
      |> Cameras.get_camera_by_id()

    conn
    |> put_status(:ok)
    |> render("show.json", camera: camera)
  end
end
