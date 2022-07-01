defmodule ThePolaroidApiServiceWeb.StyleView do
  use ThePolaroidApiServiceWeb, :view
  alias ThePolaroidApiServiceWeb.StyleView

  def render("style.json", %{style: style}) do
    %{
      id: style.id,
      name: style.type
    }
  end

  def render("index.json", %{styles: style}) do
    render_many(style, StyleView, "style.json")
  end

  def render("show.json", %{style: style}) do
    render_one(style, StyleView, "style.json")
  end
end
