class LowerCamelTransformer < Blueprinter::Transformer
  def transform(hash, object, options)
    hash.deep_transform_keys! { |key| key.to_s.camelize(:lower).to_sym }
  end
end