class Request
  def initialize(method:, host:)
    @host = host
    @method = method
  end

  def to_s
    "#{@method.upcase} / HTTP/1.1\r\nHost: #{@host}\r\nConnection: close\r\n\r\n"
  end
end
