class Response
  def initialize
    @payload = []
  end

  def build_payload(line)
    @payload << line
  end

  def status_line
    'status line: ' + "\n" + @payload.first
  end

  def headers
    @blank_line_separator = @payload.find_index { |i| i == "\r\n" }
    'headers: ' + "\n" + @payload.slice(1, @blank_line_separator - 1).join
  end

  def body
    'body: ' + "\n" + @payload[@blank_line_separator + 2]
  end
end

