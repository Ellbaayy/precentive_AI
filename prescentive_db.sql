-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 14, 2026 at 04:03 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `prescentive_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `fragrances`
--

CREATE TABLE `fragrances` (
  `id` int(11) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image_url` text DEFAULT NULL,
  `scent_family` varchar(50) DEFAULT NULL,
  `top_notes` text DEFAULT NULL,
  `middle_notes` text DEFAULT NULL,
  `base_notes` text DEFAULT NULL,
  `mood_tags` text DEFAULT NULL,
  `longevity` varchar(50) DEFAULT NULL,
  `projection` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fragrances`
--

INSERT INTO `fragrances` (`id`, `brand`, `name`, `image_url`, `scent_family`, `top_notes`, `middle_notes`, `base_notes`, `mood_tags`, `longevity`, `projection`) VALUES
(1, 'Yves Saint Laurent', 'Black Opium', 'https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=1000&auto=format&fit=crop', 'Warm & Sweet', 'Pear, Pink Pepper', 'Orange Blossom, Jasmine', 'Vanilla, Coffee, Cedar', 'Bold, Confident, Night', 'Long-lasting', 'Strong'),
(2, 'Lanc?me', 'Id?le', 'https://images.unsplash.com/photo-1595425959632-34f2822322ce?q=80&w=1000&auto=format&fit=crop', 'Floral', 'Pear, Bergamot', 'Rose, Jasmine', 'Musk, Vanilla', 'Elegant, Modern, Feminine', 'Moderate', 'Moderate'),
(3, 'Dior', 'Sauvage', 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=1000&auto=format&fit=crop', 'Fresh & Spicy', 'Bergamot, Pepper', 'Lavender, Sichuan Pepper', 'Ambroxan, Cedar', 'Confident, Masculine, Daily', 'Long-lasting', 'Strong'),
(4, 'Calvin Klein', 'Eternity', 'https://images.unsplash.com/photo-1587017539504-67cfbddac569?q=80&w=1000&auto=format&fit=crop', 'Fresh Aromatic', 'Lavender, Mandarin', 'Jasmine, Basil', 'Sandalwood, Vetiver', 'Calm, Professional, Clean', 'Moderate', 'Moderate'),
(5, 'Tom Ford', 'Lost Cherry', 'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?q=80&w=1000&auto=format&fit=crop', 'Fruity & Warm', 'Black Cherry, Cherry Liqueur', 'Turkish Rose, Jasmine Sambac', 'Tonka Bean, Peru Balsam', 'Luxurious, Seductive, Bold', 'Long-lasting', 'Strong'),
(6, 'Versace', 'Bright Crystal', 'https://images.unsplash.com/photo-1590736969955-71cc94901144?q=80&w=1000&auto=format&fit=crop', 'Fresh Floral', 'Pomegranate, Yuzu', 'Peony, Magnolia', 'Musk, Mahogany', 'Fresh, Happy, Youthful', 'Moderate', 'Soft'),
(7, 'Chanel', 'Bleu de Chanel', 'https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=1000&auto=format&fit=crop', 'Woody Aromatic', 'Lemon, Mint, Pink Pepper', 'Ginger, Iso E Super, Nutmeg', 'Sandalwood, Cedar, Musk', 'Confident, Masculine, Professional', 'Long-lasting', 'Strong'),
(8, 'Creed', 'Aventus', 'https://images.unsplash.com/photo-1523293182086-7651a8c2b94d?q=80&w=1000&auto=format&fit=crop', 'Fruity Chypre', 'Pineapple, Blackcurrant, Apple', 'Birch, Patchouli, Jasmine', 'Musk, Oakmoss, Ambergris', 'Bold, Successful, Charismatic', 'Long-lasting', 'Strong'),
(9, 'Dior', 'Sauvage Elixir', 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=1000&auto=format&fit=crop', 'Aromatic Spicy', 'Cinnamon, Nutmeg, Cardamom', 'Lavender', 'Licorice, Sandalwood, Amber', 'Intense, Mysterious, Night', 'Very Long-lasting', 'Very Strong'),
(10, 'Maison Margiela', 'Lazy Sunday Morning', 'https://images.unsplash.com/photo-1595425950427-8f8a93e8c3f5?q=80&w=1000&auto=format&fit=crop', 'Floral Woody', 'Pear, Lily of the Valley', 'Iris, Orange Blossom, Rose', 'Musk, Cedar, Amber', 'Calm, Relaxing, Clean', 'Moderate', 'Soft'),
(11, 'Tom Ford', 'Oud Wood', 'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?q=80&w=1000&auto=format&fit=crop', 'Woody Oriental', 'Oud, Rosewood, Cardamom', 'Sandalwood, Vetiver', 'Tonka Bean, Amber, Oud', 'Luxurious, Sophisticated, Exotic', 'Long-lasting', 'Moderate'),
(12, 'Giorgio Armani', 'Acqua di Gio', 'https://images.unsplash.com/photo-1587017539504-67cfbddac569?q=80&w=1000&auto=format&fit=crop', 'Aquatic Aromatic', 'Bergamot, Neroli, Green Tangerine', 'Nutmeg, Water Notes, Jasmine', 'Amber, Musk, Cedar', 'Fresh, Relaxing, Summer', 'Moderate', 'Moderate'),
(13, 'Yves Saint Laurent', 'Libre', 'https://images.unsplash.com/photo-1590736969955-71cc94901144?q=80&w=1000&auto=format&fit=crop', 'Foug?re Amber', 'Lavender, Mandarin, Black Currant', 'Jasmine, Orange Blossom', 'Vanilla, Musk, Cedar', 'Bold, Feminine, Empowered', 'Long-lasting', 'Strong'),
(14, 'Jo Malone', 'Wood Sage & Sea Salt', 'https://images.unsplash.com/photo-1506024566038-5d6096f7e6f9?q=80&w=1000&auto=format&fit=crop', 'Aromatic Marine', 'Red Seaweed, Sage', 'Sea Salt, Grapefruit', 'Driftwood, Musk', 'Natural, Breezy, Minimalist', 'Soft', 'Soft'),
(15, 'Viktor&Rolf', 'Flowerbomb', 'https://images.unsplash.com/photo-1556228841-a3e5a00b1f2e?q=80&w=1000&auto=format&fit=crop', 'Floral Oriental', 'Tea, Bergamot, Osmanthus', 'Orchid, Jasmine, Rose', 'Patchouli, Musk, Vanilla', 'Romantic, Playful, Sweet', 'Long-lasting', 'Strong'),
(16, 'Le Labo', 'Santal 33', 'https://images.unsplash.com/photo-1599652642828-5ae08d6d7d14?q=80&w=1000&auto=format&fit=crop', 'Woody Spicy', 'Sandalwood, Cedar, Cardamom', 'Violet, Iris, Ambrox', 'Leather, Musk, Papyrus', 'Hipster, Cozy, Unisex', 'Long-lasting', 'Strong'),
(17, 'Maison Francis K.', 'Baccarat Rouge 540', 'https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=1000&auto=format&fit=crop', 'Amber Floral', 'Saffron, Jasmine', 'Amberwood, Ambergris', 'Fir Resin, Cedar', 'Luxurious, Unique, Hypnotic', 'Very Long-lasting', 'Beast Mode'),
(18, 'Dolce & Gabbana', 'Light Blue', 'https://images.unsplash.com/photo-1588405748880-12d1d2a59f75?q=80&w=1000&auto=format&fit=crop', 'Floral Fruity', 'Sicilian Lemon, Apple, Cedar', 'Bamboo, White Rose, Jasmine', 'Cedar, Musk, Amber', 'Fresh, Sunny, Casual', 'Moderate', 'Moderate'),
(19, 'Paco Rabanne', '1 Million', 'https://images.unsplash.com/photo-1595425959632-34f2822322ce?q=80&w=1000&auto=format&fit=crop', 'Spicy Leather', 'Mint, Grapefruit, Blood Mandarin', 'Cinnamon, Rose, Spices', 'Amber, Leather, Patchouli', 'Party, Bold, Young', 'Long-lasting', 'Strong'),
(20, 'Guerlain', 'Shalimar', 'https://images.unsplash.com/photo-1600612253971-617c1ac9eae8?q=80&w=1000&auto=format&fit=crop', 'Oriental Vanilla', 'Bergamot, Lemon, Mandarin', 'Iris, Rose, Jasmine', 'Vanilla, Tonka Bean, Civet', 'Classic, Sensual, Timeless', 'Long-lasting', 'Strong'),
(21, 'Herm?s', 'Terre dHerm?s', 'https://images.unsplash.com/photo-1585232004423-244e0e6904e3?q=80&w=1000&auto=format&fit=crop', 'Woody Spicy', 'Orange, Grapefruit', 'Pepper, Pelargonium', 'Vetiver, Cedar, Benzoin', 'Earthy, Elegant, Masculine', 'Long-lasting', 'Strong'),
(22, 'Narciso Rodriguez', 'For Her', 'https://images.unsplash.com/photo-1541123603104-512919d6a96c?q=80&w=1000&auto=format&fit=crop', 'Floral Woody', 'Orange Blossom, Osmanthus', 'Amber, Musk', 'Vetiver, Vanilla, Patchouli', 'Intimate, Soft, Feminine', 'Long-lasting', 'Moderate'),
(23, 'Giorgio Armani', 'Si Passione', 'https://images.unsplash.com/photo-1567177662154-dfeb4c93b6ae?q=80&w=1000&auto=format&fit=crop', 'Fruity Floral', 'Pear, Blackcurrant, Pink Pepper', 'Rose, Jasmine, Heliotrope', 'Vanilla, Cedar, Oakmoss', 'Passionate, Bold, Modern', 'Long-lasting', 'Strong'),
(24, 'Prada', 'Luna Rossa Carbon', 'https://images.unsplash.com/photo-1586495985003-e7d1c3c7c7d9?q=80&w=1000&auto=format&fit=crop', 'Aromatic Foug?re', 'Bergamot, Lavender, Pepper', 'Metallic Notes, Coal, Watery Notes', 'Ambroxan, Patchouli', 'Urban, Clean, Fresh', 'Long-lasting', 'Moderate'),
(25, 'Gucci', 'Guilty Pour Femme', 'https://images.unsplash.com/photo-1596704017254-9b121068fb31?q=80&w=1000&auto=format&fit=crop', 'Floral Woody', 'Mandarin, Pink Pepper', 'Lilac, Geranium, Rose', 'Patchouli, Amber', 'Seductive, Young, Party', 'Moderate', 'Moderate'),
(26, 'Marc Jacobs', 'Daisy', 'https://images.unsplash.com/photo-1595425970377-c9703cf48b6d?q=80&w=1000&auto=format&fit=crop', 'Floral Fruity', 'Strawberry, Violet Leaf, Grapefruit', 'Violet, Jasmine, Gardenia', 'Musk, White Woods, Vanilla', 'Happy, Youthful, Fresh', 'Soft', 'Soft'),
(27, 'Jean Paul Gaultier', 'Le Male', 'https://images.unsplash.com/photo-1585232004423-244e0e6904e3?q=80&w=1000&auto=format&fit=crop', 'Foug?re Oriental', 'Mint, Lavender, Bergamot', 'Cinnamon, Orange Blossom, Caraway', 'Vanilla, Tonka Bean, Musk', 'Sensual, Classic, Masculine', 'Long-lasting', 'Strong'),
(28, 'Carolina Herrera', 'Good Girl', 'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?q=80&w=1000&auto=format&fit=crop', 'Amber Floral', 'Almond, Coffee, Bergamot, Lemon', 'Tuberose, Jasmine, Orange Blossom', 'Tonka Bean, Cacao, Vanilla', 'Bold, Seductive, Glamorous', 'Long-lasting', 'Strong'),
(29, 'Mugler', 'Alien', 'https://images.unsplash.com/photo-1590736969955-71cc94901144?q=80&w=1000&auto=format&fit=crop', 'Woody Amber', 'Jasmine Sambac', 'Cashmere Wood', 'White Amber', 'Mysterious, Unique, Solar', 'Very Long-lasting', 'Strong'),
(30, 'Burberry', 'Her', 'https://images.unsplash.com/photo-1523293182086-7651a8c2b94d?q=80&w=1000&auto=format&fit=crop', 'Fruity Gourmand', 'Strawberry, Raspberry, Blackberry', 'Violet, Jasmine', 'Musk, Dry Amber, Cashmeran', 'Playful, London Vibe, Sweet', 'Long-lasting', 'Strong'),
(31, 'Kenzo', 'Flower by Kenzo', 'https://images.unsplash.com/photo-1556228841-a3e5a00b1f2e?q=80&w=1000&auto=format&fit=crop', 'Floral Powdery', 'Hawthorn, Bulgarian Rose', 'Violet, Parma Violet, Jasmine', 'Vanilla, White Musk', 'Romantic, Soft, Poetic', 'Moderate', 'Moderate'),
(32, 'Issey Miyake', 'LEau dIssey', 'https://images.unsplash.com/photo-1595425950427-8f8a93e8c3f5?q=80&w=1000&auto=format&fit=crop', 'Floral Aquatic', 'Lotus, Freesia, Cyclamen', 'Peony, Lily of the Valley, Carnation', 'Musk, Cedar, Osmanthus', 'Pure, Fresh, Water', 'Moderate', 'Soft'),
(33, 'Ralph Lauren', 'Polo Blue', 'https://images.unsplash.com/photo-1588405748880-12d1d2a59f75?q=80&w=1000&auto=format&fit=crop', 'Aromatic Aquatic', 'Melon, Pear, Lavender, Cucumber', 'Clary Sage, Geranium, Basil', 'Musk, Suede, Amber', 'Sporty, Fresh, Airy', 'Moderate', 'Moderate'),
(34, 'Azzaro', 'Wanted', 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=1000&auto=format&fit=crop', 'Spicy Woody', 'Lemon, Lavender, Ginger', 'Cardamom, Juniper, Apple', 'Tonka Bean, Vetiver, Amber', 'Rebellious, Energetic, Night', 'Long-lasting', 'Strong'),
(35, 'Montblanc', 'Explorer', 'https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=1000&auto=format&fit=crop', 'Woody Aromatic', 'Bergamot, Pink Pepper, Clary Sage', 'Vetiver, Leather', 'Cocoa, Ambroxan, Akigalawood', 'Adventurous, Modern, Casual', 'Long-lasting', 'Moderate'),
(36, 'Salvatore Ferragamo', 'Uomo', 'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?q=80&w=1000&auto=format&fit=crop', 'Sweet Spicy', 'Bergamot, Cardamom, Cinnamon', 'Tiramisu, Orange Blossom', 'Tonka Bean, Sandalwood', 'Gourmand, Sweet, Casual', 'Long-lasting', 'Moderate'),
(37, 'Coach', 'For Men', 'https://images.unsplash.com/photo-1523293182086-7651a8c2b94d?q=80&w=1000&auto=format&fit=crop', 'Woody Spicy', 'Pear, Bergamot, Kumquat', 'Cardamom, Coriander, Geranium', 'Suede, Ambergris, Vetiver', 'All-American, Casual, Leather', 'Moderate', 'Moderate'),
(38, 'Emporio Armani', 'Stronger With You', 'https://images.unsplash.com/photo-1595425959632-34f2822322ce?q=80&w=1000&auto=format&fit=crop', 'Foug?re Gourmand', 'Cinnamon, Melon, Violet Leaf', 'Lavender, Sage', 'Musk, Amber, Cedar', 'Warm, Romantic, Gentleman', 'Long-lasting', 'Strong'),
(39, 'Jean Paul Gaultier', 'Scandal', 'https://images.unsplash.com/photo-1556228841-a3e5a00b1f2e?q=80&w=1000&auto=format&fit=crop', 'Chypre Honey', 'Orange, Mandarin', 'Honey, Gardenia, Jasmine', 'Beeswax, Caramel, Patchouli', 'Fun, Party, Sweet', 'Long-lasting', 'Strong'),
(40, 'Zadig & Voltaire', 'This is Her', 'https://images.unsplash.com/photo-1590736969955-71cc94901144?q=80&w=1000&auto=format&fit=crop', 'Floral Woody', 'Strawberry, Chestnut', 'Vanilla, Jasmine, Orange Blossom', 'Musk, Cashmeran, Whipped Cream', 'Edgy, Soft, Rock Chic', 'Long-lasting', 'Strong'),
(41, 'Mancera', 'Cedrat Boise', 'https://images.unsplash.com/photo-1587017539504-67cfbddac569?q=80&w=1000&auto=format&fit=crop', 'Citrus Woody', 'Citrus, Spices, Blackcurrant', 'Patchouli, Cedar', 'Sandalwood, Oakmoss, Musk', 'Fresh, Energetic, Unisex', 'Long-lasting', 'Strong'),
(42, 'Rasasi', 'Hawas', 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=1000&auto=format&fit=crop', 'Aquatic Fruity', 'Cinnamon, Citrus, Apple', 'Plum, Coriander, Orange Blossom', 'Musk, Oakmoss, Ambergris', 'Fresh, Masculine, Summer', 'Long-lasting', 'Strong'),
(43, 'Lattafa', 'Khamrah', 'https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=1000&auto=format&fit=crop', 'Warm Spicy', 'Cinnamon, Nutmeg, Bergamot', 'Jasmine, Tuberose, Ylang-Ylang', 'Vanilla, Praline, Musk', 'Sweet, Warm, Winter', 'Very Long-lasting', 'Strong'),
(44, 'Armaf', 'Club de Nuit Intense', 'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?q=80&w=1000&auto=format&fit=crop', 'Fruity Woody', 'Lemon, Pineapple, Blackcurrant', 'Birch, Jasmine, Rose', 'Musk, Ambergris, Vanilla', 'Fresh, Formal, Value', 'Long-lasting', 'Strong'),
(45, 'Nautica', 'Voyage', 'https://images.unsplash.com/photo-1595425950427-8f8a93e8c3f5?q=80&w=1000&auto=format&fit=crop', 'Aquatic Green', 'Apple, Green Leaf', 'Lotus, Mimosa', 'Musk, Cedar, Oakmoss', 'Ocean, Summer, Casual', 'Moderate', 'Moderate'),
(46, 'Afnan', 'Supremacy Incense', 'https://images.unsplash.com/photo-1595425970377-c9703cf48b6d?q=80&w=1000&auto=format&fit=crop', 'Woody Spicy', 'Oud, Apple, Pink Pepper', 'Rose, Incense, Cinnamon', 'Musk, Amber, Vanilla', 'Mysterious, Smoky, Luxurious', 'Very Long-lasting', 'Strong'),
(47, 'Dior', 'Homme Intense', 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=1000&auto=format&fit=crop', 'Floral Woody', 'Lavender, Sage, Bergamot', 'Iris, Cocoa, Amber', 'Vetiver, Sandalwood, Musk', 'Elegant, Formal, Masculine', 'Long-lasting', 'Strong'),
(48, 'Versace', 'Eros', 'https://images.unsplash.com/photo-1588405748880-12d1d2a59f75?q=80&w=1000&auto=format&fit=crop', 'Aromatic Foug?re', 'Mint, Green Apple, Lemon', 'Tonka Bean, Geranium, Ambroxan', 'Madagascar Vanilla, Vetiver, Oakmoss', 'Passionate, Confident, Seductive', 'Long-lasting', 'Strong'),
(49, 'Tiffany & Co', 'Tiffany', 'https://images.unsplash.com/photo-1596704017254-9b121068fb31?q=80&w=1000&auto=format&fit=crop', 'Floral', 'Mandarin Orange, Bergamot', 'Iris, Rose, Black Currant', 'Patchouli, Musk, Cedar', 'Elegant, Chic, Bridal', 'Moderate', 'Soft'),
(50, 'Juliette Has A Gun', 'Not a Perfume', 'https://images.unsplash.com/photo-1556228841-a3e5a00b1f2e?q=80&w=1000&auto=format&fit=crop', 'Woody Musk', 'Bergamot, Lemon', 'Ambroxan', 'Musk, Woody Notes', 'Minimalist, Clean, Unique', 'Long-lasting', 'Moderate');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `fragrances`
--
ALTER TABLE `fragrances`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `fragrances`
--
ALTER TABLE `fragrances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
