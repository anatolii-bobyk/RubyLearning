require 'yaml'
require 'fileutils'

module Repositories
  class StatsRepository
    FILE_PATH = File.expand_path('../../data/stats.yml', __dir__)

    DIFFICULTY_ORDER = {
      'Hell' => 3,
      'Medium' => 2,
      'Easy' => 1
    }.freeze

    def all
      load_data.map { |row| Models::GameResult.new(**row) }
    end

    def save(result)
      data = load_data
      data << result.to_h
      write_data(data)
    end

    def sorted
      all.sort_by do |result|
        [
          -DIFFICULTY_ORDER[result.difficulty],
          result.attempts_used,
          result.hints_used
        ]
      end
    end

    private

    def load_data
      return [] unless File.exist?(FILE_PATH)

      YAML.load_file(FILE_PATH) || []
    end

    def write_data(data)
      FileUtils.mkdir_p(File.dirname(FILE_PATH))
      File.write(FILE_PATH, YAML.dump(data))
    end
  end
end