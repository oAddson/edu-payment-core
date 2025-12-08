class ApplicationService
  def self.call(...)
    new(...).call
  end

  Result = Struct.new(:success?, :payload, :errors, keyword_init: true)

  def success(payload = {})
    Result.new(success?: true, payload: payload, errors: nil)
  end

  def failure(errors)
    Result.new(success?: false, payload: nil, errors: errors)
  end
end