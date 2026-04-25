# ActiveStorage configuration for image variants
Rails.application.config.active_storage.variant_processor = :vips

# Define image variants for better performance
Rails.application.config.active_storage.variant_config = {
  # Thumbnail for timeline and list views
  thumb: { resize_to_limit: [ 300, 300 ] },

  # Medium size for detail views
  medium: { resize_to_limit: [ 800, 800 ] },

  # Large size for full display
  large: { resize_to_limit: [ 1200, 1200 ] }
}
