require 'bundler/setup'
require 'active_record'
require 'slugged'

# Set up in-memory SQLite database for testing
ActiveRecord::Base.establish_connection(
  adapter: 'sqlite3',
  database: ':memory:'
)

# Enable readonly attribute enforcement (Rails 7.1+)
ActiveRecord.raise_on_assign_to_attr_readonly = true

# Load support files
Dir[File.expand_path('support/**/*.rb', __dir__)].each { |f| require f }

RSpec.configure do |config|
  # Enable flags like --only-failures and --next-failure
  config.example_status_persistence_file_path = '.rspec_status'

  # Disable RSpec exposing methods globally on `Module` and `main`
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end

  # Set up database before each test
  config.before(:suite) do
    ActiveRecord::Schema.define do
      create_table :products, force: true do |t|
        t.string :name
        t.string :slug
        t.timestamps
      end
    end
  end

  # Clean up database after each test
  config.around(:each) do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end
end
