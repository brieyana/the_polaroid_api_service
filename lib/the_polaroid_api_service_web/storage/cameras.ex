defmodule ThePolaroidApiServiceWeb.Storage.Cameras do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiService.Camera
  import Ecto.Query, only: [from: 2]

  def get_all_cameras do
    Repo.all(Camera)
  end

  def get_camera_by_id(camera_id) do
    query =
      from c in ThePolaroidApiService.Camera,
        where: c.id == ^camera_id,
        select: c

    camera = Repo.one(query)
  end
end
