require 'davinci_crd_test_kit/client/v2.2.1/attestations/attestation_instructions'

module ONCCertificationG31TestKit
  class DocumentationAttestationTest < Inferno::Test
    include DaVinciCRDTestKit::V221::AttestationNotes

    ATTESTATION_TITLE = 'Health IT Module maintains complete technical documentation for its ' \
                        'supported API server capabilities'.freeze
    title ATTESTATION_TITLE
    description %(
      During this test, the tester will confirm that complete technical documentation accompanies
      the Health IT Module's supported API server capabilities.
      To see the specifics of the attested requirements, click the "View Specification Requirements" link for this
      test.
    )
    id :g31_documentation_attestation_test
    attestation
    verifies_requirements '170.315(g)(31)_HTI-4@7'
    input_instructions DaVinciCRDTestKit::V221::ATTESTATION_INPUT_INSTRUCTIONS

    input :g31_documentation_supported,
          title: ATTESTATION_TITLE,
          description: %(
            I attest that complete technical documentation accompanies the Health IT Module's
            supported API server capabilities.
          ),
          type: 'radio',
          default: 'false',
          options: {
            list_options: [
              {
                label: 'Yes',
                value: 'true'
              },
              {
                label: 'No',
                value: 'false'
              }
            ]
          }
    input :g31_documentation_notes,
          title: 'Notes, if applicable:',
          type: 'textarea',
          optional: true

    run do
      add_attestation_notes_message(g31_documentation_notes)

      assert g31_documentation_supported == 'true',
             'Health IT Module did not demonstrate that complete technical documentation accompanies its ' \
             'supported API server capabilities.'
    end
  end
end
