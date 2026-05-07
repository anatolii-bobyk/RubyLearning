RSpec.describe Services::HintProvider do
  subject(:provider) { described_class.new(secret, total_hints) }

  let(:secret) { [1, 2, 3, 4] }
  let(:total_hints) { 2 }

  describe '#take' do
    context 'when hints are available' do
      it 'returns a digit from the secret code' do
        hint = provider.take
        expect(secret).to include(hint)
      end
    end

    context 'when same hint is taken multiple times' do
      it 'returns different digits' do
        first_hint = provider.take
        second_hint = provider.take

        expect(first_hint).not_to eq(second_hint)
      end
    end

    context 'when no hints left' do
      it 'returns nil' do
        provider.take
        provider.take

        expect(provider.take).to be_nil
      end
    end
  end
end