require "test_helper"
require "webmock/minitest"
require "support/retrieve/musicbrainz"
require "support/retrieve"
require "support/web_mock_music_brainz"

module WebMockExternalApis
  def self.setup
    WebMock.enable!
    WebMock
      .stub_request(:any, /musicbrainz.org/)
      .to_return_json(body: ->(request) {
                        mad = request.uri.path.match(%r|/([a-z-]+)/([a-f0-9-]{36})|)
                        inc = request.uri.query_values["inc"].split(" ")
                        Retrieve::Musicbrainz.new.pathname_for(mad[1], mad[2], inc)
                      })
  end
end
