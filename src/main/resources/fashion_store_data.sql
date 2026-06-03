-- ============================================================
--  FashionStore — Complete Database with Real Image URLs
-- ============================================================

CREATE DATABASE IF NOT EXISTS fashionstore;
USE fashionstore;

CREATE TABLE IF NOT EXISTS users (
    user_id    INT AUTO_INCREMENT PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    password   VARCHAR(255) NOT NULL,
    phone      VARCHAR(15),
    address    TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    product_id     INT AUTO_INCREMENT PRIMARY KEY,
    product_name   VARCHAR(150) NOT NULL,
    description    TEXT,
    category       VARCHAR(50),
    brand          VARCHAR(100),
    price          DECIMAL(10,2),
    stock_quantity INT DEFAULT 0,
    sizes          VARCHAR(100),
    image_url      VARCHAR(512),
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS cart (
    cart_id       INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT,
    product_id    INT,
    selected_size VARCHAR(20),
    quantity      INT DEFAULT 1,
    FOREIGN KEY (user_id)    REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id       INT AUTO_INCREMENT PRIMARY KEY,
    user_id        INT,
    total_amount   DECIMAL(10,2),
    payment_method VARCHAR(50),
    order_date     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id    INT AUTO_INCREMENT PRIMARY KEY,
    order_id   INT,
    product_id INT,
    quantity   INT,
    price      DECIMAL(10,2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ============================================================
--  WOMEN'S WEAR
-- ============================================================
INSERT INTO products (product_name, description, category, brand, price, stock_quantity, sizes, image_url) VALUES
('Banarasi Silk Saree', 'Pure Banarasi silk saree with golden zari border, perfect for weddings. Comes with matching blouse piece. Free Express Delivery. 30-Day Return. 100% Secure Checkout.', 'Women', 'Taneira', 3499.00, 25, 'Free Size', 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400&h=400&fit=crop'),
('Kanjeevaram Silk Saree', 'Traditional Kanjeevaram saree with rich silk texture and contrast border. Temple jewellery design. Free Express Delivery. 30-Day Return. 100% Secure Checkout.', 'Women', 'Nalli Silks', 5999.00, 15, 'Free Size', 'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=400&h=400&fit=crop'),
('Floral Western Wrap Dress', 'Breezy floral wrap dress perfect for brunches and outings. Available in multiple prints. Free Shipping. 30-Day Return.', 'Women', 'H&M', 1299.00, 40, 'XS,S,M,L,XL', 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=400&h=400&fit=crop'),
('Denim Jumpsuit', 'Trendy denim jumpsuit with adjustable straps and front pockets. Wardrobe essential. Free Shipping.', 'Women', 'Levis', 2499.00, 30, 'S,M,L,XL', 'https://images.unsplash.com/photo-1594938298603-c8148c4b4ed3?w=400&h=400&fit=crop'),
('Anarkali Kurti Set', 'Festive Anarkali kurti with palazzo pants, embroidered neckline and mirror work. Free Shipping. 30-Day Return.', 'Women', 'Biba', 1899.00, 35, 'XS,S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400&h=400&fit=crop'),
('Cotton Printed Kurti', 'Soft cotton kurti with block print design. Perfect for daily wear and office. Free Delivery.', 'Women', 'Fabindia', 899.00, 60, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400&h=400&fit=crop'),
('Bridal Lehenga Choli', 'Heavy embroidery bridal lehenga with dupatta and blouse. Perfect for weddings. Free Shipping. 30-Day Return.', 'Women', 'Manyavar', 14999.00, 10, 'S,M,L,XL', 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400&h=400&fit=crop'),
('Crop Top Co-ord Set', 'Trendy matching crop top and midi skirt set. Great for parties and events. Free Shipping.', 'Women', 'Zara', 2199.00, 25, 'XS,S,M,L', 'https://images.unsplash.com/photo-1485968579580-b6d095142e6e?w=400&h=400&fit=crop'),
('Linen Shirt Dress', 'Comfortable linen shirt dress for summer. Minimal design, maximum style. Free Express Delivery.', 'Women', 'Westside', 1499.00, 45, 'S,M,L,XL', 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=400&h=400&fit=crop');

-- ============================================================
--  MEN'S WEAR
-- ============================================================
INSERT INTO products (product_name, description, category, brand, price, stock_quantity, sizes, image_url) VALUES
('Oxford Formal Shirt', 'Classic Oxford fabric formal shirt. Slim fit with spread collar. Perfect for office. Free Express Delivery. 30-Day Return. 100% Secure Checkout.', 'Men', 'Van Heusen', 1299.00, 50, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&h=400&fit=crop'),
('Linen Casual Shirt', 'Lightweight linen shirt for summer. Relaxed fit. Free Shipping. 30-Day Return.', 'Men', 'Allen Solly', 1099.00, 45, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1621072156002-e2fccdc0b176?w=400&h=400&fit=crop'),
('Slim Fit Chino Pants', 'Stretchable slim fit chino pants in multiple colours. Office-to-evening ready. Free Delivery.', 'Men', 'Peter England', 1499.00, 40, '28,30,32,34,36,38', 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=400&h=400&fit=crop'),
('Premium Formal Trousers', 'Polyester-viscose blend formal trousers with crease retention. Anti-wrinkle finish. Free Shipping.', 'Men', 'Louis Philippe', 1899.00, 35, '28,30,32,34,36,38,40', 'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=400&h=400&fit=crop'),
('Graphic Round Neck Tshirt', 'Premium cotton round neck T-shirt with bold graphic print. Comfortable all-day wear. Free Delivery.', 'Men', 'H&M', 599.00, 80, 'S,M,L,XL,XXL,XXXL', 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?w=400&h=400&fit=crop'),
('Classic Polo Tshirt', 'Classic polo t-shirt in pique cotton. Smart casual look for every occasion. Free Shipping.', 'Men', 'U.S. Polo', 999.00, 65, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?w=400&h=400&fit=crop'),
('Nehru Jacket Kurta Set', 'Cotton kurta with Nehru jacket for festive occasions. Traditional embroidery. Free Express Delivery.', 'Men', 'Manyavar', 3499.00, 20, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop'),
('Slim Fit Blazer', 'Single button slim fit blazer. Perfect for formal events and interviews. Free Shipping. 30-Day Return.', 'Men', 'Raymond', 4999.00, 15, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1594938296106-bf7acc8ca5e7?w=400&h=400&fit=crop'),
('Jogger Track Pants', 'Comfortable cotton-blend jogger pants with elastic waistband. For workouts and casual. Free Delivery.', 'Men', 'Puma', 1199.00, 55, 'S,M,L,XL,XXL', 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=400&h=400&fit=crop');

-- ============================================================
--  KIDS WEAR
-- ============================================================
INSERT INTO products (product_name, description, category, brand, price, stock_quantity, sizes, image_url) VALUES
('Girls Party Frock', 'Beautiful net frock with ribbon bow for girls. Perfect for birthday parties. Free Shipping.', 'Kids', 'FirstCry', 899.00, 30, '2Y,4Y,6Y,8Y,10Y', 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=400&h=400&fit=crop'),
('Girls Lehenga Choli', 'Festive lehenga choli set for girls with dupatta. Embroidered hem and mirror work. Free Delivery.', 'Kids', 'Biba Kids', 1299.00, 20, '4Y,6Y,8Y,10Y,12Y', 'https://images.unsplash.com/photo-1519457431-44ccd64a579b?w=400&h=400&fit=crop'),
('Boys Formal Shirt Pant Set', 'Formal shirt and trouser set for boys. Perfect for school functions. Free Shipping. 30-Day Return.', 'Kids', 'Lilliput', 1099.00, 25, '3Y,4Y,5Y,6Y,7Y,8Y,10Y', 'https://images.unsplash.com/photo-1471286174890-9c112ffca5b4?w=400&h=400&fit=crop'),
('Boys Kurta Pyjama Set', 'Traditional cotton kurta pyjama set for festive occasions. Comfortable and stylish. Free Delivery.', 'Kids', 'Manyavar Junior', 799.00, 30, '2Y,4Y,6Y,8Y,10Y,12Y', 'https://images.unsplash.com/photo-1534308143481-c55f00be8bd7?w=400&h=400&fit=crop'),
('Infant Cotton Romper', 'Soft cotton romper set for infants with snap buttons. Gentle on baby skin. Free Shipping.', 'Kids', 'Mothercare', 599.00, 40, '0-3M,3-6M,6-12M,12-18M', 'https://images.unsplash.com/photo-1522771930-78848d9293e8?w=400&h=400&fit=crop');

-- ============================================================
--  FOOTWEAR
-- ============================================================
INSERT INTO products (product_name, description, category, brand, price, stock_quantity, sizes, image_url) VALUES
('Men Running Shoes', 'Lightweight mesh running shoes with cushioned sole. Breathable for all workouts. Free Shipping. 30-Day Return.', 'Footwear', 'Nike', 3999.00, 40, '6,7,8,9,10,11,12', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=400&fit=crop'),
('Men Leather Derby Shoes', 'Classic leather derby shoes with rubber sole. Perfect for office and formal occasions. Free Express Delivery.', 'Footwear', 'Clarks', 4499.00, 25, '6,7,8,9,10,11', 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=400&h=400&fit=crop'),
('Women Block Heel Sandals', 'Elegant block heeled sandals with ankle strap. Comfortable for all-day wear. Free Shipping.', 'Footwear', 'Steve Madden', 2999.00, 35, '3,4,5,6,7,8', 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&h=400&fit=crop'),
('Women White Sneakers', 'Trendy white sneakers with chunky sole. Pairs with jeans, dresses, and co-ords. Free Delivery.', 'Footwear', 'Adidas', 3499.00, 30, '3,4,5,6,7,8', 'https://images.unsplash.com/photo-1560769629-975ec94e6a86?w=400&h=400&fit=crop'),
('Kids Velcro Sports Shoes', 'Velcro closure sports shoes for kids. Lightweight non-slip sole. Free Shipping. 30-Day Return.', 'Footwear', 'Skechers', 1499.00, 45, '1,2,3,4,5,6,7,8', 'https://images.unsplash.com/photo-1522007474862-8555996d43e2?w=400&h=400&fit=crop'),
('Men Kolhapuri Sandals', 'Handcrafted genuine leather Kolhapuri sandals. Perfect with kurtas. Free Delivery.', 'Footwear', 'Khadims', 999.00, 40, '6,7,8,9,10,11', 'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=400&h=400&fit=crop'),
('Women Ethnic Jutis', 'Embroidered velvet jutis with pointed toe. Traditional design for festive wear. Free Express Delivery.', 'Footwear', 'DressBerry', 799.00, 50, '3,4,5,6,7,8', 'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?w=400&h=400&fit=crop');

-- ============================================================
--  ACCESSORIES
-- ============================================================
INSERT INTO products (product_name, description, category, brand, price, stock_quantity, sizes, image_url) VALUES
('Genuine Leather Belt', 'Premium genuine leather belt with brushed steel buckle. Available in black and tan. Free Shipping.', 'Accessories', 'Hidesign', 1299.00, 60, 'S,M,L,XL', 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&h=400&fit=crop'),
('Swiss Automatic Watch', 'Swiss movement automatic wrist watch with sapphire glass. Water resistant 50M. Free Express Delivery.', 'Accessories', 'Tissot', 18999.00, 10, 'Free Size', 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400&h=400&fit=crop'),
('Casual Mesh Strap Watch', 'Minimalist analog watch with mesh strap. Suitable for everyday wear. Free Shipping.', 'Accessories', 'Fastrack', 1499.00, 40, 'Free Size', 'https://images.unsplash.com/photo-1434056886845-dac89ffe9b56?w=400&h=400&fit=crop'),
('Aviator Sunglasses', 'Classic metal frame aviator sunglasses with UV400 protection. Free Delivery.', 'Accessories', 'Ray-Ban', 5999.00, 20, 'Free Size', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400&h=400&fit=crop'),
('Wayfarer Sunglasses', 'Iconic wayfarer style with polarized lenses. Great for driving. Free Shipping.', 'Accessories', 'Roadster', 899.00, 45, 'Free Size', 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400&h=400&fit=crop'),
('Canvas Tote Bag', 'Large capacity canvas tote with internal pockets. Eco-friendly and stylish. Free Delivery.', 'Accessories', 'Baggit', 799.00, 55, 'Free Size', 'https://images.unsplash.com/photo-1591561954557-26941169b49e?w=400&h=400&fit=crop'),
('Slim RFID Leather Wallet', 'Slim genuine leather bi-fold wallet with RFID blocking. Multiple card slots. Free Shipping.', 'Accessories', 'Hidesign', 1499.00, 50, 'Free Size', 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&h=400&fit=crop'),
('Oxidised Silver Necklace Set', 'Traditional oxidised silver necklace with matching earrings. For festive ethnic wear. Free Express Delivery.', 'Accessories', 'Zaveri Pearls', 699.00, 65, 'Free Size', 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=400&h=400&fit=crop');
