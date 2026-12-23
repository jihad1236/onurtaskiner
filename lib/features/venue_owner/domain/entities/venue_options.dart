/// Choices offered by the venue form. An owner may add amenities of their own.
abstract final class VenueOptions {
  static const amenities = ['Wifi', 'Parking', 'AC', 'Pool'];

  static const extraAmenities = [
    'Stage & Lighting',
    'Sound System',
    'Bar Services',
    'Elevator',
    'Restroom',
    'Event Staff',
    'In-House Catering',
  ];

  static const decorations = <String, List<String>>{
    'Table Shape': [
      'Round',
      'Oval',
      'Half-Moon',
      'Banquet',
      'Square',
      'Hexagonal',
    ],
    'Seating Style': [
      'Banquet',
      'Theater',
      'Classroom',
      'Cabaret',
      'U-Shaped',
      'Cocktail',
    ],
    'Lighting Style': [
      'Ambient',
      'Spotlighting',
      'Fairy',
      'Chandeliers',
      'LED',
      'Neon',
      'Gobo',
    ],
    'Flower Color': [
      'White',
      'Red',
      'Yellow',
      'Pink',
      'Purple',
      'Blue',
      'Green',
      'Orange',
    ],
    'Flower Type': [
      'Roses',
      'Peonies',
      'Lilies',
      'Orchids',
      'Tulips',
      'Sunflowers',
      'Hydrangeas',
    ],
    'Fragrance': [
      'Floral Scents',
      'Citrus Scents',
      'Herbal Scents',
      'Oceanic Scents',
      'Woody Scents',
      'Spicy',
    ],
  };
}
