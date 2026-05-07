require_relative '../app/autoload'
require 'simplecov'

SimpleCov.start do
  enable_coverage :branch
  minimum_coverage 95
end

RSpec.configure do |config|
  config.order = :random
  Kernel.srand config.seed
end
