# Slugged

A Rails concern that adds dynamic slug-based method lookups to ActiveRecord models. Access your records by slug using clean, intuitive method calls.

## Usage

### Basic Setup

Include `Slugged` in any ActiveRecord model that has a `slug` column:

```ruby
class Product < ApplicationRecord
  include Slugged
end
```

### Finding Records by Slug

Instead of writing:

```ruby
Product.find_by(slug: 'widget')
```

You can now write:

```ruby
Product.widget
```

## Database Schema

Your model needs a `slug` column:

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/stepwyz/slugged.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Changelog

### 0.1.0 - Initial Release

- Dynamic slug-based method lookups using `method_missing`
- Readonly slug attribute
- Slug validation (presence and uniqueness)
