defmodule ThePolaroidApiService.Repo do
  use Ecto.Repo,
    otp_app: :the_polaroid_api_service,
    adapter: Ecto.Adapters.Postgres
end
