RSpec.describe Services::CodeChecker do
  subject(:checker) { described_class.new(secret, guess) }

  describe '#check_code' do
    context 'when all digits match in correct positions' do
      let(:secret) { [1, 2, 3, 4] }
      let(:guess) { [1, 2, 3, 4] }

      it 'returns four pluses' do
        expect(checker.check_code).to eq('++++')
      end
    end

    context 'when some digits match in correct positions' do
      let(:secret) { [1, 2, 3, 4] }
      let(:guess) { [6, 2, 6, 4] }

      it 'returns pluses only for exact matches' do
        expect(checker.check_code).to eq('++')
      end
    end

    context 'when some digits match but in wrong positions' do
      let(:secret) { [1, 2, 3, 4] }
      let(:guess) { [4, 6, 2, 6] }

      it 'returns minuses only' do
        expect(checker.check_code).to eq('--')
      end
    end

    context 'when both exact and number matches exist' do
      let(:secret) { [1, 2, 3, 4] }
      let(:guess) { [1, 4, 2, 6] }

      it 'returns pluses first and then minuses' do
        expect(checker.check_code).to eq('+--')
      end
    end

    context 'when there are no matches at all' do
      let(:secret) { [1, 2, 3, 4] }
      let(:guess) { [6, 6, 6, 6] }

      it 'returns empty string' do
        expect(checker.check_code).to eq('')
      end
    end

    context 'when secret contains duplicated digits' do
      let(:secret) { [1, 1, 2, 2] }
      let(:guess) { [1, 2, 1, 2] }

      it 'counts matches correctly without double counting' do
        expect(checker.check_code).to eq('++--')
      end
    end
  end
end