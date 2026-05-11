Rails.application.routes.draw do
  # Rails 8 health check (used by Kamal proxy healthcheck)
  get "up" => "rails/health#show", as: :rails_health_check

  resources :zrusene_prvky do
    get "nacti/:datum" => "zrusene_prvky#nacti", on: :collection
  end
  get "help/zrusene_prvky/popis_sluzby" => "zrusene_prvky#help"
  get "uvod/index"

  match "/adresy/autocompleter_test" => "adresy#autocompleter_test", via: %i[get post]
  match "adresy" => "adresy#index", via: %i[get post]
  resources :adresy do
    get "ukaz_na_mape", on: :collection
    get "ukaz_na_nasi_mape", on: :collection
    get "vyhledavani", on: :collection
  end
  match "autocompleter" => "adresy#autocompleter", via: %i[get post]

  resources :katastralni_uzemi
  match "katastralni_uzemi" => "katastralni_uzemi#naseptavac", via: %i[get post]
  match "katuz_validator" => "katastralni_uzemi#validator", via: %i[get post]

  resources :parcely
  match "naseptavac" => "parcely#naseptavac", via: %i[get post]
  match "validator" => "parcely#validator", via: %i[get post]
  match "parcely" => "parcely#index", via: %i[get post]

  root "uvod#index"
end
