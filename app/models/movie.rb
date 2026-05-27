class Movie < ApplicationRecord
  belongs_to :director
  include PgSearch::Model

  # pg_search_scope method is included from the gem
  # search is the name of the custom method i'm creating -> Movie.search
  pg_search_scope :search,
                  against: %i[title synopsis],
                  associated_against: {
                    director: %i[first_name last_name]
                  },
                  using: {
                    tsearch: { prefix: true } # partial matching
                  }
end
