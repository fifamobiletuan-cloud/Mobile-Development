import 'dart:math';
import '../models/models.dart';

class LocalProducts {
  static final _rng = Random(42); // seed cố định để giá ổn định

  static double _price(double min, double max) {
    return (min + _rng.nextDouble() * (max - min));
  }

  static double _rating() {
    return (3.0 + _rng.nextDouble() * 2.0); // 3.0 - 5.0
  }

  static int _reviews() {
    return 2 + _rng.nextInt(98); // 2 - 99
  }


  static List<Product> get sneakers => [
    _shoe('Classic White Sneakers', 'Sneakers/Classic_White_Sneakers.jpg', 89),
    _shoe('Chunky Platform Sneakers', 'Sneakers/Chunky_Platform_Sneakers.jpg', 120),
    _shoe('Retro Running Sneakers', 'Sneakers/Retro_Running_Sneakers.jpg', 95),
    _shoe('Leather Court Sneakers', 'Sneakers/Leather_Court_Sneakers.jpg', 110),
    _shoe('Canvas Low Top Sneakers', 'Sneakers/Canvas_Low_Top_Sneakers.jpg', 65),
    _shoe('Streetwear High Top Sneakers', 'Sneakers/Streetwear_High_Top_Sneakers.jpg', 135),
    _shoe('Minimalist Sneakers', 'Sneakers/Minimalist_Sneakers.jpg', 78),
    _shoe('Mesh Breathable Sneakers', 'Sneakers/Mesh_Breathable_Sneakers.jpg', 85),
    _shoe('Color Block Sneakers', 'Sneakers/Color_Block_Sneakers.jpg', 92),
    _shoe('Slip-On Sneakers', 'Sneakers/Slip_On_Sneakers.jpg', 70),
  ];

  static List<Product> get runningShoes => [
    _shoe('Air Flow Running Shoes', 'Running_Shoes/Air_Flow_Running_Shoes.jpg', 130),
    _shoe('Lightweight Running Shoes', 'Running_Shoes/Lightweight_Running_Shoes.jpg', 115),
    _shoe('Marathon Pro Runners', 'Running_Shoes/Marathon_Pro_Runners.jpg', 160),
    _shoe('Cushion Comfort Running Shoes', 'Running_Shoes/Cushion_Comfort_Running_Shoes.jpg', 125),
    _shoe('Trail Running Shoes', 'Running_Shoes/Trail_Running_Shoes.jpg', 145),
    _shoe('Speed Training Shoes', 'Running_Shoes/Speed_Training_Shoes.jpg', 140),
    _shoe('Flex Motion Runners', 'Running_Shoes/Flex_Motion_Runners.jpg', 110),
    _shoe('Performance Running Shoes', 'Running_Shoes/Performance_Running_Shoes.jpg', 155),
    _shoe('Ultra Bounce Running Shoes', 'Running_Shoes/Ultra_Bounce_Running_Shoes.jpg', 170),
    _shoe('Daily Jogging Shoes', 'Running_Shoes/Daily_Jogging_Shoes.jpg', 85),
  ];

  static List<Product> get casualShoes => [
    _shoe('Everyday Casual Shoes', 'Casual_Shoes/Everyday_Casual_Shoes.jpg', 65),
    _shoe('Lace-Up Casual Shoes', 'Casual_Shoes/Lace_Up_Casual_Shoes.jpg', 72),
    _shoe('Urban Casual Shoes', 'Casual_Shoes/Urban_Casual_Shoes.jpg', 80),
    _shoe('Comfort Walk Shoes', 'Casual_Shoes/Comfort_Walk_Shoes.jpg', 75),
    _shoe('Canvas Casual Shoes', 'Casual_Shoes/Canvas_Casual_Shoes.jpg', 55),
    _shoe('Soft Leather Casual Shoes', 'Casual_Shoes/Soft_Leather_Casual_Shoes.jpg', 95),
    _shoe('Weekend Casual Shoes', 'Casual_Shoes/Weekend_Casual_Shoes.jpg', 68),
    _shoe('Modern Casual Shoes', 'Casual_Shoes/Modern_Casual_Shoes.jpg', 78),
    _shoe('Classic Casual Shoes', 'Casual_Shoes/Classic_Casual_Shoes.jpg', 70),
    _shoe('Relaxed Fit Casual Shoes', 'Casual_Shoes/Relaxed_Fit_Casual_Shoes.jpg', 62),
  ];

  static List<Product> get loafers => [
    _shoe('Classic Penny Loafers', 'Loafers/Classic_Penny_Loafers.jpg', 98),
    _shoe('Leather Loafers', 'Loafers/Leather_Loafers.jpg', 120),
    _shoe('Suede Loafers', 'Loafers/Suede_Loafers.jpg', 110),
    _shoe('Platform Loafers', 'Loafers/Platform_Loafers.jpg', 105),
    _shoe('Minimal Loafers', 'Loafers/Minimal_Loafers.jpg', 85),
    _shoe('Chain Detail Loafers', 'Loafers/Chain_Detail_Loafers.jpg', 130),
    _shoe('Office Loafers', 'Loafers/Office_Loafers.jpg', 95),
    _shoe('Slip-On Loafers', 'Loafers/Slip_On_Loafers.jpg', 88),
    _shoe('Square Toe Loafers', 'Loafers/Square_Toe_Loafers.jpg', 102),
    _shoe('Elegant Loafers', 'Loafers/Elegant_Loafers.jpg', 115),
  ];

  static List<Product> get sandals => [
    _shoe('Flat Summer Sandals', 'Sandals/Flat_Summer_Sandals.jpg', 45),
    _shoe('Strappy Sandals', 'Sandals/Strappy_Sandals.jpg', 55),
    _shoe('Beach Sandals', 'Sandals/Beach_Sandals.jpg', 38),
    _shoe('Leather Sandals', 'Sandals/Leather_Sandals.jpg', 72),
    _shoe('Platform Sandals', 'Sandals/Platform Sandals.jpg', 65),
    _shoe('Comfort Sandals', 'Sandals/Comfort_Sandals.jpg', 58),
    _shoe('Slide Sandals', 'Sandals/Slide_Sandals.jpg', 42),
    _shoe('Buckle Sandals', 'Sandals/Buckle_Sandals.jpg', 52),
    _shoe('Braided Sandals', 'Sandals/Braided_Sandals.jpg', 60),
    _shoe('Resort Sandals', 'Sandals/Resort_Sandals.jpg', 68),
  ];

  static List<Product> get heels => [
    _shoe('Classic Pumps', 'Heels/Classic_Pumps.jpg', 85),
    _shoe('Stiletto Heels', 'Heels/Stiletto_Heels.jpg', 110),
    _shoe('Block Heels', 'Heels/Block_Heels.jpg', 78),
    _shoe('Kitten Heels', 'Heels/Kitten_Heels.jpg', 72),
    _shoe('Strappy Heels', 'Heels/Strappy_Heels.jpg', 95),
    _shoe('Pointed Toe Heels', 'Heels/Pointed_Toe_Heels.jpg', 88),
    _shoe('Party Heels', 'Heels/Party_Heels.jpg', 120),
    _shoe('Office Heels', 'Heels/Office_Heels.jpg', 82),
    _shoe('Platform Heels', 'Heels/Platform_Heels.jpg', 105),
    _shoe('Evening Heels', 'Heels/Evening_Heels.jpg', 130),
  ];

  static List<Product> get boots => [
    _shoe('Ankle Boots', 'Boots/Ankle_Boots.jpg', 110),
    _shoe('Chelsea Boots', 'Boots/Chelsea_Boots.jpg', 125),
    _shoe('Combat Boots', 'Boots/Combat_Boots.jpg', 135),
    _shoe('Knee High Boots', 'Boots/Knee_High_Boots.jpg', 160),
    _shoe('Western Boots', 'Boots/Western_Boots.jpg', 145),
    _shoe('Chunky Sole Boots', 'Boots/Chunky_Sole_Boots.webp', 120),
    _shoe('Leather Boots', 'Boots/Leather_Boots.jpg', 150),
    _shoe('Lace-Up Boots', 'Boots/Lace_Up_Boots.jpg', 115),
    _shoe('Winter Boots', 'Boots/Winter_Boots.jpg', 140),
    _shoe('Platform Boots', 'Boots/Platform_Boots.jpg', 130),
  ];

  static List<Product> get flats => [
    _shoe('Ballet Flats', 'Flats/Ballet_Flats.jpg', 55),
    _shoe('Pointed Toe Flats', 'Flats/Pointed_Toe_Flats.jpg', 62),
    _shoe('Leather Flats', 'Flats/Leather_Flats.jpg', 75),
    _shoe('Casual Flats', 'Flats/Casual_Flats.jpg', 48),
    _shoe('Bow Detail Flats', 'Flats/Bow_Detail_Flats.jpg', 58),
    _shoe('Comfort Flats', 'Flats/Comfort_Flats.jpg', 52),
    _shoe('Office Flats', 'Flats/Office_Flats.jpg', 65),
    _shoe('Classic Flats', 'Flats/Classic_Flats.jpg', 50),
    _shoe('Square Toe Flats', 'Flats/Square_Toe_Flats.jpg', 60),
    _shoe('Minimal Flats', 'Flats/Minimal_Flats.jpg', 45),
  ];

  static List<Product> get sportsShoes => [
    _shoe('Training Shoes', 'Sports_Shoes/Training_Shoes.jpg', 95),
    _shoe('Gym Shoes', 'Sports_Shoes/Gym_Shoes.jpg', 88),
    _shoe('Cross Training Shoes', 'Sports_Shoes/Cross_Training_Shoes.jpg', 110),
    _shoe('Fitness Shoes', 'Sports_Shoes/Fitness_Shoes.jpg', 85),
    _shoe('Court Sports Shoes', 'Sports_Shoes/Court_Sports_Shoes.jpg', 100),
    _shoe('Athletic Trainers', 'Sports_Shoes/Athletic_Trainers.jpg', 120),
    _shoe('Workout Shoes', 'Sports_Shoes/Workout_Shoes.jpg', 92),
    _shoe('Indoor Sports Shoes', 'Sports_Shoes/Indoor_Sports_Shoes.jpg', 78),
    _shoe('Performance Trainers', 'Sports_Shoes/Performance_Trainers.jpg', 130),
    _shoe('Multi Sport Shoes', 'Sports_Shoes/Multi_Sport_Shoes.jpg', 105),
  ];

  static List<Product> get slipOnShoes => [
    _shoe('Canvas Slip-On Shoes', 'Slip_On_Shoes/Canvas_Slip_On_Shoes.jpg', 48),
    _shoe('Leather Slip-On Shoes', 'Slip_On_Shoes/Leather_Slip_On_Shoes.jpg', 85),
    _shoe('Comfort Slip-On Shoes', 'Slip_On_Shoes/Comfort_Slip_On_Shoes.jpg', 62),
    _shoe('Everyday Slip-On Shoes', 'Slip_On_Shoes/Everyday_Slip_On_Shoes.jpg', 55),
    _shoe('Minimal Slip-On Shoes', 'Slip_On_Shoes/Minimal_Slip_On_Shoes.jpg', 58),
    _shoe('Summer Slip-On Shoes', 'Slip_On_Shoes/Summer_Slip_On_Shoes.jpg', 45),
    _shoe('Printed Slip-On Shoes', 'Slip_On_Shoes/Printed_Slip_On_Shoes.jpg', 52),
    _shoe('Travel Slip-On Shoes', 'Slip_On_Shoes/Travel_Slip_On_Shoes.jpg', 68),
    _shoe('Casual Slip-On Shoes', 'Slip_On_Shoes/Casual_Slip_On_Shoes.jpg', 50),
    _shoe('Lightweight Slip-On Shoes', 'Slip_On_Shoes/Lightweight_Slip_On_Shoes.jpg', 42),
  ];


  static List<Product> get bags => [
    _acc('Leather Tote Bag', 'Bags/Leather_Tote_Bag.jpg', 120),
    _acc('Mini Crossbody Bag', 'Bags/Mini_Crossbody_Bag.jpg', 75),
    _acc('Shoulder Bag', 'Bags/Shoulder_Bag.jpg', 95),
    _acc('Bucket Bag', 'Bags/Bucket_Bag.jpg', 88),
    _acc('Structured Handbag', 'Bags/Structured_Handbag.jpg', 140),
    _acc('Everyday Tote Bag', 'Bags/Everyday_Tote_Bag.jpg', 65),
    _acc('Quilted Bag', 'Bags/Quilted_Bag.jpg', 110),
    _acc('Chain Strap Bag', 'Bags/Chain_Strap_Bag.jpg', 98),
    _acc('Weekend Travel Bag', 'Bags/Weekend_Travel_Bag.jpg', 85),
    _acc('Canvas Tote Bag', 'Bags/Canvas_Tote_Bag.jpg', 45),
  ];

  static List<Product> get backpacks => [
    _acc('Classic Backpack', 'Backpacks/Classic_Backpack.jpg', 65),
    _acc('Laptop Backpack', 'Backpacks/Laptop_Backpack.jpg', 85),
    _acc('Travel Backpack', 'Backpacks/Travel_Backpack.jpg', 95),
    _acc('Mini Backpack', 'Backpacks/Mini_Backpack.jpg', 55),
    _acc('Urban Backpack', 'Backpacks/Urban_Backpack.jpg', 72),
    _acc('Waterproof Backpack', 'Backpacks/Waterproof_Backpack.jpg', 110),
    _acc('School Backpack', 'Backpacks/School_Backpack.jpg', 48),
    _acc('Casual Backpack', 'Backpacks/Casual_Backpack.jpg', 58),
    _acc('Sport Backpack', 'Backpacks/Sport_Backpack.jpg', 78),
    _acc('Multi Pocket Backpack', 'Backpacks/Multi_Pocket_Backpack.jpg', 88),
  ];

  static List<Product> get wallets => [
    _acc('Leather Wallet', 'Wallets/Leather_Wallet.jpg', 55),
    _acc('Zip Around Wallet', 'Wallets/Zip_Around_Wallet.jpg', 48),
    _acc('Compact Wallet', 'Wallets/Compact_Wallet.jpg', 35),
    _acc('Card Holder Wallet', 'Wallets/Card_Holder_Wallet.jpg', 28),
    _acc('Travel Wallet', 'Wallets/Travel_Wallet.jpg', 62),
    _acc('Long Wallet', 'Wallets/Long_Wallet.jpg', 52),
    _acc('Minimal Wallet', 'Wallets/Minimal_Wallet.jpg', 38),
    _acc('Classic Bifold Wallet', 'Wallets/Classic_Bifold_Wallet.jpg', 45),
    _acc('Coin Wallet', 'Wallets/Coin_Wallet.jpg', 22),
    _acc('Luxury Wallet', 'Wallets/Luxury_Wallet.jpg', 95),
  ];

  static List<Product> get belts => [
    _acc('Classic Leather Belt', 'Belts/Classic_Leather_Belt.jpg', 45),
    _acc('Braided Belt', 'Belts/Braided_Belt.jpg', 35),
    _acc('Wide Waist Belt', 'Belts/Wide_Waist_Belt.jpg', 42),
    _acc('Gold Buckle Belt', 'Belts/Gold_Buckle_Belt.jpg', 55),
    _acc('Casual Belt', 'Belts/Casual_Belt.jpg', 28),
    _acc('Minimal Belt', 'Belts/Minimal_Belt.jpg', 32),
    _acc('Fashion Belt', 'Belts/Fashion_Belt.jpg', 48),
    _acc('Skinny Belt', 'Belts/Skinny_Belt.jpg', 25),
    _acc('Statement Belt', 'Belts/Statement_Belt.jpg', 58),
    _acc('Canvas Belt', 'Belts/Canvas_Belt.jpg', 22),
  ];

  static List<Product> get hats => [
    _acc('Baseball Cap', 'Hats/Baseball_Cap.jpg', 25),
    _acc('Bucket Hat', 'Hats/Bucket_Hat.jpg', 32),
    _acc('Straw Hat', 'Hats/Straw_Hat.jpg', 38),
    _acc('Wide Brim Hat', 'Hats/Wide_Brim_Hat.jpg', 45),
    _acc('Sun Hat', 'Hats/Sun_Hat.jpg', 35),
    _acc('Wool Hat', 'Hats/Wool_Hat.jpg', 42),
    _acc('Fashion Cap', 'Hats/Fashion_Cap.jpg', 28),
    _acc('Casual Cap', 'Hats/Casual_Cap.jpg', 22),
    _acc('Beach Hat', 'Hats/Beach_Hat.jpg', 30),
    _acc('Classic Fedora', 'Hats/Classic_Fedora.jpg', 55),
  ];

  static List<Product> get scarves => [
    _acc('Silk Scarf', 'Scarves/Silk_Scarf.jpg', 65),
    _acc('Printed Scarf', 'Scarves/Printed_Scarf.jpg', 38),
    _acc('Winter Scarf', 'Scarves/Winter_Scarf.jpg', 42),
    _acc('Lightweight Scarf', 'Scarves/Lightweight_Scarf.jpg', 32),
    _acc('Square Scarf', 'Scarves/Square_Scarf.jpg', 35),
    _acc('Floral Scarf', 'Scarves/Floral_Scarf.jpg', 40),
    _acc('Cashmere Scarf', 'Scarves/Cashmere_Scarf.jpg', 85),
    _acc('Long Scarf', 'Scarves/Long_Scarf.jpg', 45),
    _acc('Fashion Scarf', 'Scarves/Fashion_Scarf.jpg', 38),
    _acc('Neck Scarf', 'Scarves/Neck_Scarf.jpg', 28),
  ];

  static List<Product> get jewelry => [
    _acc('Gold Necklace', 'Jewelry/Gold_Necklace.jpg', 120),
    _acc('Silver Necklace', 'Jewelry/Silver_Necklace.jpg', 85),
    _acc('Pearl Earrings', 'Jewelry/Pearl_Earrings.jpg', 65),
    _acc('Hoop Earrings', 'Jewelry/Hoop_Earrings.jpg', 45),
    _acc('Charm Bracelet', 'Jewelry/Charm_Bracelet.jpg', 55),
    _acc('Tennis Bracelet', 'Jewelry/Tennis_Bracelet.jpg', 150),
    _acc('Stacking Rings', 'Jewelry/Stacking_Rings.jpg', 42),
    _acc('Statement Ring', 'Jewelry/Statement_Ring.jpg', 68),
    _acc('Layered Necklace', 'Jewelry/Layered_Necklace.jpg', 95),
    _acc('Pendant Necklace', 'Jewelry/Pendant_Necklace.jpg', 78),
  ];

  static List<Product> get sunglasses => [
    _acc('Classic Aviator Sunglasses', 'Sunglasses/Classic_Aviator_Sunglasses.jpg', 85),
    _acc('Oversized Sunglasses', 'Sunglasses/Oversized_Sunglasses.jpg', 72),
    _acc('Round Frame Sunglasses', 'Sunglasses/Round_Frame_Sunglasses.jpg', 65),
    _acc('Cat Eye Sunglasses', 'Sunglasses/Cat_Eye_Sunglasses.jpg', 78),
    _acc('Square Frame Sunglasses', 'Sunglasses/Square_Frame_Sunglasses.jpg', 68),
    _acc('Fashion Sunglasses', 'Sunglasses/Fashion_Sunglasses.jpg', 55),
    _acc('Gradient Sunglasses', 'Sunglasses/Gradient_Sunglasses.jpg', 82),
    _acc('Retro Sunglasses', 'Sunglasses/Retro_Sunglasses.jpg', 60),
    _acc('Polarized Sunglasses', 'Sunglasses/Polarized_Sunglasses.jpg', 95),
    _acc('Luxury Sunglasses', 'Sunglasses/Luxury_Sunglasses.jpg', 145),
  ];

  static List<Product> get watches => [
    _acc('Classic Leather Watch', 'Watches/Classic_Leather_Watch.jpg', 120),
    _acc('Minimal Watch', 'Watches/Minimal_Watch.jpg', 85),
    _acc('Rose Gold Watch', 'Watches/Rose_Gold_Watch.jpg', 150),
    _acc('Silver Watch', 'Watches/Silver_Watch.jpg', 110),
    _acc('Chronograph Watch', 'Watches/Chronograph_Watch.jpg', 180),
    _acc('Fashion Watch', 'Watches/Fashion_Watch.jpg', 75),
    _acc('Elegant Watch', 'Watches/Elegant_Watch.jpg', 135),
    _acc('Mesh Strap Watch', 'Watches/Mesh_Strap_Watch.jpg', 95),
    _acc('Smart Watch', 'Watches/Smart_Watch.jpg', 250),
    _acc('Luxury Watch', 'Watches/Luxury_Watch.jpg', 350),
  ];

  static List<Product> get hairAccessories => [
    _acc('Pearl Hair Clip', 'Hair_Accessories/Pearl_Hair_Clip.jpg', 15),
    _acc('Velvet Scrunchie', 'Hair_Accessories/Velvet_Scrunchie.jpg', 8),
    _acc('Hair Claw Clip', 'Hair_Accessories/Hair_Claw_Clip.jpg', 12),
    _acc('Bow Hair Clip', 'Hair_Accessories/Bow_Hair_Clip.jpg', 10),
    _acc('Headband', 'Hair_Accessories/Headband.jpg', 18),
    _acc('Hair Pin Set', 'Hair_Accessories/Hair_Pin_Set.jpg', 14),
    _acc('Floral Hair Clip', 'Hair_Accessories/Floral_Hair_Clip.jpg', 12),
    _acc('Satin Scrunchie', 'Hair_Accessories/Satin_Scrunchie.jpg', 9),
    _acc('Decorative Hair Comb', 'Hair_Accessories/Decorative_Hair_Comb.jpg', 22),
    _acc('Fashion Hair Tie', 'Hair_Accessories/Fashion_Hair_Tie.jpg', 7),
  ];


  static List<Product>? getByCategory(String category) {
    return _categoryMap[category];
  }

  static Set<String> get allLocalCategories => _categoryMap.keys.toSet();

  static final Map<String, List<Product>> _categoryMap = {
    'Sneakers': sneakers,
    'Running Shoes': runningShoes,
    'Casual Shoes': casualShoes,
    'Loafers': loafers,
    'Sandals': sandals,
    'Heels': heels,
    'Boots': boots,
    'Flats': flats,
    'Sports Shoes': sportsShoes,
    'Slip-On Shoes': slipOnShoes,
    'Bags': bags,
    'Backpacks': backpacks,
    'Wallets': wallets,
    'Belts': belts,
    'Hats': hats,
    'Scarves': scarves,
    'Jewelry': jewelry,
    'Sunglasses': sunglasses,
    'Watches': watches,
    'Hair Accessories': hairAccessories,
  };


  static int _idCounter = 9000;

  static Product _shoe(String name, String assetFile, double price) {
    _idCounter++;
    return Product(
      id: 'shoe_$_idCounter',
      name: name,
      brand: _shoeBrand(),
      price: price,
      rating: double.parse(_rating().toStringAsFixed(1)),
      reviewCount: _reviews(),
      imageUrl: 'asset:assets/images/shoes/$assetFile',
      isNew: _rng.nextBool(),
    );
  }

  static Product _acc(String name, String assetFile, double price) {
    _idCounter++;
    return Product(
      id: 'acc_$_idCounter',
      name: name,
      brand: _accBrand(),
      price: price,
      rating: double.parse(_rating().toStringAsFixed(1)),
      reviewCount: _reviews(),
      imageUrl: 'asset:assets/images/Accessories/$assetFile',
      isNew: _rng.nextBool(),
    );
  }

  static final _shoeBrands = ['Nike', 'Adidas', 'Puma', 'New Balance', 'Converse', 'Vans', 'Reebok', 'ASICS'];
  static final _accBrands = ['Gucci', 'Coach', 'Michael Kors', 'Kate Spade', 'Fossil', 'Ray-Ban', 'Pandora', 'Zara'];

  static String _shoeBrand() => _shoeBrands[_rng.nextInt(_shoeBrands.length)];
  static String _accBrand() => _accBrands[_rng.nextInt(_accBrands.length)];
}
