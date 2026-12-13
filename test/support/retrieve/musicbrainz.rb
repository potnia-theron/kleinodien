module Retrieve
  class Musicbrainz
    BASE_PATH = %w[test webmock musicbrainz.org ws 2].freeze

    # def from_uri(uri)
    #   mad = uri.match(%r|/([a-z-]+)/([a-f0-9-]{36})|)
    # end

    def pathname_for(kind, code, inc)
      query = inc.sort.join("+")

      filename = File
        .join(*BASE_PATH, kind.to_s, code)
        .then { "#{it}_inc_#{query}.json" }

      Pathname.new(filename)
    end

    # def call(kind, code, inc)
    def call(...)
      pathname_for(...).read
      # query = inc.sort.join("+")

      # filename = File
      #   .join(*BASE_PATH, kind.to_s, code)
      #   .then { "#{it}_inc_#{query}.json" }

      # Pathname.new(filename).read
    end
  end
end
