require 'spec_helper'

describe AdresyController do
  it '/autocompleter' do
    get('/autocompleter').should route_to('adresy#autocompleter')
  end

  it '/' do
    get('/').should route_to('uvod#index')
  end

  it '/adresy/-1' do
    get('/adresy/-1').should route_to('adresy#show', id: '-1')
  end

  it '/adresy/123.xml' do
    get('/adresy/123.xml').should route_to('adresy#show', id: '123', format: 'xml')
  end
end
