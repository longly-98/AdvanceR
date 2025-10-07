require 'rails_helper'

RSpec.describe NavigationHelper, type: :helper do
  context 'signed in user' do
    before(:each) { helper.stub(:user_signed_in?).and_return(true) }

    it 'returns the correct partial path' do
      expect(helper.collapsible_links_partial_path).to(
        eq("layouts/navigation/collapsible_elements/signed_in_link")
        )
    end
  end

  context 'non-signed in user' do
    before(:each) { helper.stub(:user_signed_in?).and_return(false) }

    it 'returns the correct partial path' do
      expect(helper.collapsible_links_partial_path).to(
        eq("layouts/navigation/collapsible_elements/non_signed_in_link")
        )
    end
  end
end
