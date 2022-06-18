defmodule ThePolaroidApiServiceWeb.PageView do
  use ThePolaroidApiServiceWeb, :view

  def render("show.json", %{page: page}) do
    %{data: %{title: page.title}}
  end
end
