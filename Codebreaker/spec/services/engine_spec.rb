RSpec.describe Services::GameEngine do
  let(:difficulty) { Models::Difficulty.find_by_name('Easy') }
  let(:engine) { described_class.new(difficulty) }

  describe '#guess' do
    context 'when guess is correct' do
      it 'marks services as won' do
        allow(engine).to receive(:secret).and_return([1, 2, 3, 4])

        engine.guess([1, 2, 3, 4])

        expect(engine).to be_won
      end
    end

    context 'when guess is incorrect' do
      it 'decreases attempts' do
        allow(engine).to receive(:secret).and_return([1, 2, 3, 4])

        expect { engine.guess([6, 6, 6, 6]) }
          .to change(engine, :attempts_left).by(-1)
      end
    end
  end

  describe '#hint' do
    it 'returns a digit from secret code' do
      allow(engine).to receive(:secret).and_return([1, 2, 3, 4])

      expect([1, 2, 3, 4]).to include(engine.hint)
    end
  end

  describe '#lose?' do
    it 'returns true when no attempts left' do
      allow(engine).to receive(:secret).and_return([1, 2, 3, 4])

      difficulty.attempts.times do
        engine.guess([6, 6, 6, 6])
      end

      expect(engine).to be_lost
    end
  end
end