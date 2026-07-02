class RoomChannel < ApplicationCable::Channel
  state_attr_accessor :room

  def subscribed
    if self.room = find_room
      stream_for room
    else
      reject
    end
  end

  private
    def find_room
      current_user.rooms.find_by(id: params[:room_id])
    end
end
