RSpec.describe Validators::NameValidator do
  describe '.valid?' do
    it 'returns true for valid names' do
      expect(described_class.valid?('Anatolii')).to be true
      expect(described_class.valid?('Ihor')).to be true
    end

    it 'returns false for too short names' do
      expect(described_class.valid?('Jo')).to be false
    end

    it 'returns false for too long names' do
      long_name = 'a' * 21
      expect(described_class.valid?(long_name)).to be false
    end

    it 'returns false for non-string values' do
      expect(described_class.valid?(nil)).to be false
      expect(described_class.valid?(123)).to be false
    end
  end
end