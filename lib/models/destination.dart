class Destination {
  final String id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final double rating;
  final String category;
  final int reviews;
  final String price;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.category,
    required this.reviews,
    required this.price,
  });
}

// Data dummy untuk aplikasi
List<Destination> dummyDestinations = [
  Destination(
    id: '1',
    name: 'Bali Paradise',
    location: 'Bali, Indonesia',
    description:
        'Explore the beautiful beaches and temples of Bali. Experience the rich culture, stunning rice terraces, and world-class surfing spots. Bali offers a perfect blend of adventure and relaxation with its pristine beaches, vibrant nightlife, and spiritual heritage.',   
    imageUrl: 'assets/images/bali.jpg',
    rating: 4.8,
    category: 'Beach',
    reviews: 2341,
    price: '\$1,200',
  ),
  Destination(
    id: '2',
    name: 'Mount Bromo',
    location: 'East Java, Indonesia',
    description:
        'Witness the spectacular sunrise at Mount Bromo volcano. Trek through the sea of sand and experience the raw beauty of Indonesia\'s most iconic volcanic landscape. The mystical atmosphere and breathtaking views make it a photographer\'s paradise.',   
    imageUrl: 'assets/images/mount_bromo.jpg',
    rating: 4.9,
    category: 'Mountain',
    reviews: 1876,
    price: '\$450',
  ),
  Destination(
    id: '3',
    name: 'Raja Ampat',
    location: 'West Papua, Indonesia',
    description:
        'Dive into the world\'s richest marine biodiversity. Raja Ampat offers unparalleled underwater experiences with vibrant coral reefs, tropical fish, and crystal-clear waters. Perfect for diving enthusiasts and nature lovers seeking pristine beauty.',   
    imageUrl: 'assets/images/raja_ampat.jpg',
    rating: 5.0,
    category: 'Beach',
    reviews: 3421,
    price: '\$2,500',
  ),
  Destination(
    id: '4',
    name: 'Borobudur Temple',
    location: 'Yogyakarta, Indonesia',
    description:
        'Visit the largest Buddhist temple in the world. Borobudur is a UNESCO World Heritage site featuring intricate stone carvings and stunning architecture. Experience the spiritual ambiance during sunrise and learn about Indonesia\'s rich cultural heritage.',   
    imageUrl: 'assets/images/borobudur.jpeg',
    rating: 4.7,
    category: 'Cultural',
    reviews: 4532,
    price: '\$150',
  ),
  Destination(
    id: '5',
    name: 'Komodo Island',
    location: 'East Nusa Tenggara, Indonesia',
    description:
        'Meet the legendary Komodo dragons in their natural habitat. Trek through rugged landscapes, snorkel in pristine waters, and witness unique wildlife. This UNESCO site offers adventure seekers an unforgettable journey through prehistoric landscapes.',   
    imageUrl: 'assets/images/komodo.jpg',
    rating: 4.8,
    category: 'Wildlife',
    reviews: 2187,
    price: '\$1,800',
  ),
  Destination(
    id: '6',
    name: 'Lake Toba',
    location: 'North Sumatra, Indonesia',
    description:
        'Relax by Southeast Asia\'s largest volcanic lake. Lake Toba offers serene landscapes, traditional Batak villages, and refreshing mountain air. Perfect for those seeking tranquility and cultural immersion in a stunning natural setting.',   
    imageUrl: 'assets/images/lake_toba.png',
    rating: 4.6,
    category: 'Nature',
    reviews: 1654,
    price: '\$600',
  ),
];
