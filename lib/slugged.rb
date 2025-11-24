require 'active_support/concern'
require 'active_record'

module Slugged
  extend ActiveSupport::Concern

  included do
    attr_readonly :slug
    validates :slug, presence: true, uniqueness: true
  end

  class_methods do
    def method_missing(method_name, *args, &block)
      if args.empty? && block.nil? && (record = find_by(slug: method_name.to_s))
        return record
      end

      super(method_name, *args, &block)
    end

    def respond_to_missing?(method_name, include_private = false)
      exists?(slug: method_name.to_s) || super
    end
  end
end
