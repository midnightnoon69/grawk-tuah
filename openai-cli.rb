require 'dotenv/load'

class OpenAIClient
    def initialize
        @http = Net::HTTP.new(URI.parse(ENV['OPENAI_BASE_URI']).host, URI.parse(ENV['OPENAI_BASE_URI']).port)
        @http.use_ssl = true
    end

    def send_request(prompt)
        request = Net::HTTP::Post.new("#{ENV['OPENAI_BASE_URI']}/responses")
        request['Content-Type'] = 'application/json'
        request['Authorization'] = "Bearer #{ENV['OPENAI_API_KEY']}"
        request.body = {
            model: ENV['OPENAI_MODEL'],
            input: prompt,
            max_tokens: 500
        }.to_json

        response = @http.request(request)
        if response.is_a?(Net::HTTPSuccess)
            JSON.parse(response.body).dig('choices', 0, 'message', 'content') || "No response content."
        else
            "OpenAI Error: #{response.code} #{response.message}"
        end
    rescue StandardError => e
        "Error: #{e.message}"
    end
end