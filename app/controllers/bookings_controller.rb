class BookingsController < ApplicationController
  def new
    @booking = Booking.new
    @passagers = params[:passager]
  end

  def create
  end

  def destroy
  end

  def show
  end

  private

  def booking_params
    # we probably get flight_ids by hidden fields or page parameters
    params.expect(booking: %i[flight_id passager email_address name])
  end
end
