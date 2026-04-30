class LambdaClient
  include HTTParty

  BASE_URL = "https://okz9pba8zg.execute-api.eu-north-1.amazonaws.com/dev/double"

  def self.double(number)
    response = post(
      BASE_URL,
      headers: { "Content-Type" => "application/json" },
      body: { number: number }.to_json
    )

    JSON.parse(response.body)
  end
end
