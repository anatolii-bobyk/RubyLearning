RSpec.describe Services::CodeMaker do
  subject(:code_maker) { described_class.new }

  describe '#generate_secret_code' do
    it 'returns array of 4 digits' do
      code = code_maker.generate_secret_code

      expect(code.size).to eq(4)
    end

    it 'contains digits between 1 and 6' do
      code = code_maker.generate_secret_code

      expect(code).to all(be_between(1, 6))
    end
  end
end