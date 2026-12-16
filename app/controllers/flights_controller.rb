class FlightsController < ApplicationController
  def index
    if params[:query]
      @flights = Flight.all.filter { |element| element.departure.code.include?(params[:query])}
    else
      @flights = Flight.all

      # this will do for departure and arrival
      # both are airports after all
      @airport_options = Airport.all.map { |airport| [airport.code, airport.id]}

      @datetime_options = Flight.all.map { |flight| [flight.datetime, flight.id]}
    end
  end
end
