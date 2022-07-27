defmodule ThePolaroidApiServiceWeb.Router do
  use ThePolaroidApiServiceWeb, :router
  require Logger
  use Plug.ErrorHandler

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, {ThePolaroidApiServiceWeb.LayoutView, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", ThePolaroidApiServiceWeb do
    pipe_through :browser
    get "/", CameraController, :get_random_camera
  end

  scope "/api", ThePolaroidApiServiceWeb do
    pipe_through :api

    resources("/cameras", CameraController,
      only: [:show, :index],
      param: "camera_id"
    )

    get("/cameras/feature/:feature_name", CameraController, :get_cameras_by_feature)

    resources("/film", FilmController,
      only: [:show, :index],
      param: "film_id"
    )

    resources("/features", FeatureController,
      only: [:show, :index],
      param: "feature_id"
    )

    resources("/series", SeriesController,
      only: [:show, :index],
      param: "series_id"
    )

    resources("/style", StyleController,
      only: [:show, :index],
      param: "style_id"
    )

    resources("/type", TypeController,
      only: [:show, :index],
      param: "type_id"
    )
  end

  def handle_errors(conn, %{kind: _kind, reason: _reason, stack: _stack} = error) do
    Logger.error("Unhandled error: #{inspect(error)}")
    send_resp(conn, conn.status, "Something went wrong")
  end

  # Enables LiveDashboard only for development
  #
  # If you want to use the LiveDashboard in production, you should put
  # it behind authentication and allow only admins to access it.
  # If your application does not have an admins-only section yet,
  # you can use Plug.BasicAuth to set up some basic authentication
  # as long as you are also using SSL (which you should anyway).
  if Mix.env() in [:dev, :test] do
    import Phoenix.LiveDashboard.Router

    scope "/" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: ThePolaroidApiServiceWeb.Telemetry
    end
  end

  # Enables the Swoosh mailbox preview in development.
  #
  # Note that preview only shows emails that were sent by the same
  # node running the Phoenix server.
  if Mix.env() == :dev do
    scope "/dev" do
      pipe_through :browser

      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
