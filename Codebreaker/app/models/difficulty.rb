module Models
  class Difficulty
    attr_reader :name, :attempts, :hints

    PRESETS = [
      { name: 'Easy', attempts: 15, hints: 2 },
      { name: 'Medium', attempts: 10, hints: 1 },
      { name: 'Hell', attempts: 5, hints: 1 }
    ].freeze

    def initialize(name, attempts, hints)
      @name = name
      @attempts = attempts
      @hints = hints
    end

    def self.all
      PRESETS.map do |preset|
        new(preset[:name], preset[:attempts], preset[:hints])
      end
    end

    def self.find_by_name(name)
      preset = PRESETS.find { |p| p[:name].casecmp?(name) }
      return nil unless preset

      new(preset[:name], preset[:attempts], preset[:hints])
    end

  end
end