defmodule ThePolaroidApiServiceWeb.StyleController do
  use ThePolaroidApiServiceWeb, :controller
  alias ThePolaroidApiServiceWeb.Storage.Styles

  def index(conn, %{}) do
    styles = Styles.get_styles()

    render(conn, "index.json", styles: styles)
  end

  def show(conn, %{"style_id" => style_id}) do
    style =
      style_id
      |> String.to_integer()
      |> Styles.get_style_by_id()

    render(conn, "show.json", style: style)
  end
end
