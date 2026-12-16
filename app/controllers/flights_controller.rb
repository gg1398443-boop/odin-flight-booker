class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |airport| [airport.code, airport.id]}
    @datetime_options = Flight.all.map { |flight| [date_formatted(flight.datetime), flight.id]}
    
    search = params[:search]
    if search.present?
      keys = %i[departure_id arrival_id passager_number datetime]
      
      object = Hash.new
      @search_params = Hash.new
      keys.each do |key|
        value = params[:search].values_at(key)[0]
        
        @search_params[key] = value
        if value != ""
          object[key] = value
        end
      end

      @flights = Flight.filter(object)
    else
      @flights = Flight.all
      @search_params = {}
    end

    if params[:format]
      @flight = Flight.find_by(id: params[:format])
    end
    p "PARAMETERS HERE BRO:"
    p params
  end

  private

  def date_formatted(date)
    date.strftime("%m/%d/%Y")
  end

  def nil_to_empty(object)
    object.map { |element| element ? element : "" }
  end
end
