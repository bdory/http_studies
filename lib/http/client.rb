require 'socket'
require_relative 'request'
require_relative 'response'

socket = TCPSocket.new 'www.example.com', 80
socket.write(Request.new(method: 'get', host: 'www.example.com'))
response = Response.new
while line = socket.gets
  response.build_payload(line)
end
socket.close
puts response.status_line
puts response.headers
puts response.body

