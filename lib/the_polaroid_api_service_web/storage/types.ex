defmodule ThePolaroidApiServiceWeb.Storage.Types do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiServiceWeb.Type
  import Ecto.Query, only: [from: 2]

  @camera_assoc [:film, :type, :series, :style, :features]

  def get_types() do
    Repo.all(
      from t in Type,
        preload: [:series, cameras: ^@camera_assoc]
    )
  end

  def get_type_by_id(type_id) do
    Repo.one(
      from t in Type,
        where: t.id == ^type_id,
        select: t,
        preload: [:series, cameras: ^@camera_assoc]
    )
  end

  def get_type_by_name(type_name) do
    Repo.one(
      from t in Type,
        where: t.name == ^type_name,
        select: t,
        preload: [:series, cameras: ^@camera_assoc]
    )
  end
end
