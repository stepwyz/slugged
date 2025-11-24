RSpec.describe Slugged do
  let!(:product) { Product.create!(slug: 'widget') }

  describe 'dynamic method calls' do
    it { expect(Product.widget).to eq(product) }
    it { expect(Product).to respond_to(:widget) }
    it { expect(Product).not_to respond_to(:baseball) }
  end

  context 'when records are deleted' do
    before { product.destroy! }

    it { expect{Product.widget}.to raise_error(NoMethodError) }
    it { expect(Product).not_to respond_to(:widget) }
  end

  describe 'slugs are read only' do
    it { expect{product.update!(slug: 'gadget')}.to raise_error(ActiveRecord::ReadonlyAttributeError) }
  end

  describe 'slug validations' do
    it { expect(Product.new(slug: nil)).not_to be_valid }
    it { expect(Product.new(slug: product.slug)).not_to be_valid }
  end
end
