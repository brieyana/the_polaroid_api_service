defmodule ThePolaroidApiServiceWeb.Storage.Cameras do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiServiceWeb.Camera
  alias ThePolaroidApiServiceWeb.Storage.Features
  import Ecto.Query, only: [from: 2]

  @camera_assoc [:film, :type, :series, :style, :features]

  def get_cameras do
    Repo.all(
      from c in Camera,
        preload: ^@camera_assoc
    )
  end

  def get_cameras_by_feature(feature_name) do
    Features.get_feature_by_name(feature_name).cameras
  end

  def get_camera_by_id(camera_id) do
    Repo.one(
      from c in Camera,
        where: c.id == ^camera_id,
        select: c,
        preload: ^@camera_assoc
    )
  end
end
