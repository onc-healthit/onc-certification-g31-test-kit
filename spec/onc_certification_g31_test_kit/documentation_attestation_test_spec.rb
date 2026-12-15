# @note includes RSpec shared context 'when testing a runnable'
RSpec.describe ONCCertificationG31TestKit::DocumentationAttestationTest do
  let(:suite_id) { 'g31_certification' }
  let(:test) { described_class }

  it 'is marked as an attestation' do
    expect(test.attestation?).to be(true)
  end

  it 'verifies the (g)(31) requirement 7 documentation requirement' do
    expect(test.verifies_requirements).to eq(['170.315(g)(31)_HTI-4@7'])
  end

  describe 'Health IT Module demonstrated that complete technical documentation accompanies its ' \
           'supported API server capabilities.' do
    it 'passes when the tester attests the documentation is complete' do
      result = run(test, g31_documentation_supported: 'true')

      expect(result.result).to eq('pass'), result.result_message
    end

    it 'fails when the tester attests the documentation is not complete' do
      result = run(test, g31_documentation_supported: 'false')

      expect(result.result).to eq('fail'), result.result_message
      expect(result.result_message).to include('did not demonstrate')
    end

    it 'skips when the tester does not answer the attestation' do
      result = run(test)

      expect(result.result).to eq('skip'), result.result_message
    end
  end

  describe 'attestation notes' do
    def messages_for(result)
      Inferno::Repositories::Messages.new.messages_for_result(result.id)
    end

    it 'adds an info message containing the notes when notes are provided' do
      notes = 'Documentation is published at https://example.com/api-docs'
      result = run(test, g31_documentation_supported: 'true', g31_documentation_notes: notes)

      expect(result.result).to eq('pass'), result.result_message
      info_messages = messages_for(result).select { |message| message.type == 'info' }
      expect(info_messages.map(&:message)).to include("Attestation notes: #{notes}")
    end

    it 'adds the notes message even when the attestation fails' do
      notes = 'Documentation is still being written'
      result = run(test, g31_documentation_supported: 'false', g31_documentation_notes: notes)

      expect(result.result).to eq('fail'), result.result_message
      expect(messages_for(result).map(&:message)).to include("Attestation notes: #{notes}")
    end

    it 'does not add a notes message when no notes are provided' do
      result = run(test, g31_documentation_supported: 'true')

      expect(result.result).to eq('pass'), result.result_message
      expect(messages_for(result).map(&:message)).to_not include(a_string_starting_with('Attestation notes'))
    end
  end
end
