RSpec.describe Validators::CodeValidator do
  describe '.valid?' do
    it 'returns true for valid guesses' do
      expect(described_class.valid?('1234')).to be true
      expect(described_class.valid?('6666')).to be true
    end

    it 'returns false for wrong length' do
      expect(described_class.valid?('123')).to be false
      expect(described_class.valid?('12345')).to be false
    end

    it 'returns false for invalid characters' do
      expect(described_class.valid?('abcd')).to be false
      expect(described_class.valid?('7890')).to be false
    end

    it 'returns false for non-string values' do
      expect(described_class.valid?(nil)).to be false
    end
  end
end