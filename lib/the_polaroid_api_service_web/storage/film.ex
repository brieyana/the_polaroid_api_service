defmodule ThePolaroidApiServiceWeb.Storage.Film do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiServiceWeb.Film
  import Ecto.Query, only: [from: 2]

  @camera_assoc [:film, :type, :series, :style, :features]

  def get_film() do
    Repo.all(
      from f in Film,
        preload: [cameras: ^@camera_assoc]
    )
  end

  def get_film_by_id(film_id) do
    Repo.one(
      from f in Film,
        where: f.id == ^film_id,
        select: f,
        preload: [cameras: ^@camera_assoc]
    )
  end

  def get_film_by_name(film_name) do
    Repo.one(
      from f in Film,
        where: f.name == ^film_name,
        select: f,
        preload: [cameras: ^@camera_assoc]
    )
  end
end
