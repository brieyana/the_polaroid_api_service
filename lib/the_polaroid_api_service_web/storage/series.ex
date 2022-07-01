defmodule ThePolaroidApiServiceWeb.Storage.Series do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiServiceWeb.Series
  import Ecto.Query, only: [from: 2]

  @camera_assoc [:film, :type, :series, :style, :features]

  def get_series() do
    Repo.all(
      from s in Series,
        preload: [:type, cameras: ^@camera_assoc]
    )
  end

  def get_series_by_id(series_id) do
    Repo.one(
      from s in Series,
        where: s.id == ^series_id,
        select: s,
        preload: [:type, cameras: ^@camera_assoc]
    )
  end

  def get_series_by_name(series_name) do
    Repo.one(
      from s in Series,
        where: s.name == ^series_name,
        select: s,
        preload: [:type, cameras: ^@camera_assoc]
    )
  end
end
