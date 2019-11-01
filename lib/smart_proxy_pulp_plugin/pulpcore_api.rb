# frozen_string_literal: true

require 'sinatra'
require 'smart_proxy_pulp_plugin/pulpcore_client'

module PulpProxy
  class PulpcoreApi < Sinatra::Base
    helpers ::Proxy::Helpers

    get '/status' do
      content_type :json
      PulpcoreClient.status.to_json
    rescue Net::HTTPExceptions => result
      log_halt result.code, "Pulp server at #{PulpcoreClient.pulp_url} returned an error: '#{result.message}'"
    rescue SocketError, Errno::ECONNREFUSED => e
      log_halt 503, "Communication error with '#{URI.parse(PulpcoreClient.pulp_url).host}': #{e.message}"
    end
  end
end
