D = Steep::Diagnostic

target :app do
  signature 'sig'

  check 'app/hyperstack'

  configure_code_diagnostics(D::Ruby.strict)
  configure_code_diagnostics do |hash|
    hash[D::Ruby::FallbackAny] = :hint
    hash[D::Ruby::UnresolvedOverloading] = :hint
  end
end
