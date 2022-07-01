defmodule ThePolaroidApiServiceWeb.Storage.Features do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiServiceWeb.Feature
  import Ecto.Query, only: [from: 2]

  @camera_assoc [:film, :type, :series, :style, :features]

  def get_features() do
    Repo.all(
      from f in Feature,
        preload: [cameras: ^@camera_assoc]
    )
  end

  def get_feature_by_id(feature_id) do
    Repo.one(
      from f in Feature,
        where: f.id == ^feature_id,
        select: f,
        preload: [cameras: ^@camera_assoc]
    )
  end

  def get_feature_by_name(feature_name) do
    Repo.one(
      from f in Feature,
        where: f.name == ^feature_name,
        select: f,
        preload: [cameras: ^@camera_assoc]
    )
  end
end
