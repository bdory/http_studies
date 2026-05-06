require 'socket'
require_relative 'request'

socket = TCPSocket.new 'www.example.com', 80
socket.write(Request.new(method: 'get', host: 'www.example.com'))
while line = socket.gets
  puts line
end
socket.close
