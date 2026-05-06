require 'socket'

socket = TCPSocket.new 'www.example.com', 80
socket.write("GET / HTTP/1.1\r\nHost: www.example.com\r\nConnection: close\r\n\r\n")
while line = socket.gets
  puts line
end
socket.close
