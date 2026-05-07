require 'tmpdir'

RSpec.describe Repositories::StatsRepository do
  let(:temp_dir) { Dir.mktmpdir }
  let(:file_path) { File.join(temp_dir, 'stats.yml') }
  let(:repository) { described_class.new }

  before do
    stub_const("#{described_class}::FILE_PATH", file_path)
  end

  after do
    FileUtils.remove_entry temp_dir
  end

  describe '#save and #all' do
    it 'saves and loads game results' do
      result = Models::GameResult.new(
        name: 'Anatolii',
        difficulty: 'Easy',
        attempts_total: 15,
        attempts_used: 5,
        hints_total: 2,
        hints_used: 1
      )

      repository.save(result)

      all = repository.all
      expect(all.size).to eq(1)
      expect(all.first.name).to eq('Anatolii')
    end
  end

  describe '#sorted' do
    it 'sorts results by difficulty, attempts used, hints used' do
      repository.save(
        Models::GameResult.new(
          name: 'EasyGuy',
          difficulty: 'Easy',
          attempts_total: 15,
          attempts_used: 5,
          hints_total: 2,
          hints_used: 1
        )
      )

      repository.save(
        Models::GameResult.new(
          name: 'HellGuy',
          difficulty: 'Hell',
          attempts_total: 5,
          attempts_used: 1,
          hints_total: 1,
          hints_used: 0
        )
      )

      sorted = repository.sorted
      expect(sorted.first.difficulty).to eq('Hell')
    end
  end
end