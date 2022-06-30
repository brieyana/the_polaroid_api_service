defmodule ThePolaroidApiServiceWeb.FeatureView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.FeatureView

  def render("feature.json", %{feature: feature}) do
    %{
      name: feature.name
    }
  end

  def render("index.json", %{features: feature}) do
    render_many("feature.json", FeatureView, feature)
  end

  def render("show.json", %{feature: feature}) do
    render_one("film.json", FeatureView, feature)
  end
end
