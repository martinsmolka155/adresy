require 'rails_helper'

RSpec.describe 'UvodController', type: :request do
  describe 'GET /uvod/index' do
    it 'returns 200' do
      get '/uvod/index'
      expect(response).to have_http_status(200)
    end
  end
end
