defmodule ThePolaroidApiServiceWeb.FeatureController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Features

  def index(conn, _params) do
    features = Features.get_features()

    render(conn, "index.json", features: features)
  end

  def show(conn, %{"feature_id" => feature_id}) do
    feature =
      feature_id
      |> String.to_integer()
      |> Features.get_feature_by_id()

    render(conn, "show.json", feature: feature)
  end
end
