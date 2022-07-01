defmodule ThePolaroidApiServiceWeb.Storage.Styles do
  alias ThePolaroidApiService.Repo
  alias ThePolaroidApiServiceWeb.Style
  import Ecto.Query, only: [from: 2]

  @camera_assoc [:film, :type, :series, :style, :features]

  def get_styles() do
    Repo.all(
      from s in Style,
        preload: [:type, cameras: ^@camera_assoc]
    )
  end

  def get_style_by_id(style_id) do
    Repo.one(
      from s in Style,
        where: s.id == ^style_id,
        select: s,
        preload: [:type, cameras: ^@camera_assoc]
    )
  end

  def get_style_by_name(style_name) do
    Repo.one(
      from s in Style,
        where: s.name == ^style_name,
        select: s,
        preload: [:type, cameras: ^@camera_assoc]
    )
  end
end
