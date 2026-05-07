RSpec.describe Models::Difficulty do
  describe '.all' do
    it 'returns list of available difficulties' do
      names = described_class.all.map(&:name)

      expect(names).to contain_exactly('Easy', 'Medium', 'Hell')
    end
  end

  describe '.find_by_name' do
    context 'when difficulty exists' do
      it 'returns difficulty object' do
        difficulty = described_class.find_by_name('Easy')

        expect(difficulty.attempts).to eq(15)
        expect(difficulty.hints).to eq(2)
      end
    end

    context 'when difficulty does not exist' do
      it 'returns nil' do
        expect(described_class.find_by_name('Unknown')).to be_nil
      end
    end
  end
end