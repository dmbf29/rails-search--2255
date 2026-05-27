class MoviesController < ApplicationController
  def index
    if params[:query].present?
      # 1. Looking for an exact title match
      # @movies = Movie.where(title: params[:query])
      # 2. Only searching for a title
      # @movies = Movie.where("title ILIKE ?", "%#{params[:query]}%")
      # 3. Search multiple columns
      # @movies = Movie.where("title ILIKE ? OR synopsis ILIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
      # @movies = Movie.where("title ILIKE :search OR synopsis ILIKE :search", search: "%#{params[:query]}%")
      # 4. Look in multiple tables
      # @movies = Movie.joins(:director).where(
      #   "movies.title ILIKE :search OR
      #   movies.synopsis ILIKE :search OR
      #   directors.first_name ILIKE :search OR
      #   directors.last_name ILIKE :search", search: "%#{params[:query]}%"
      # )
      # 5. Use a custom PG Search method
      @movies = Movie.search(params[:query])
    else
      @movies = Movie.all
    end
  end
end
