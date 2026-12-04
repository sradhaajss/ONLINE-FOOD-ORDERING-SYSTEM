-- =====================================================================
--  Online Food Ordering System - sample data
--
--  Run schema.sql first, then this file:
--      mysql -u root -p food_ordering < sample_data.sql
--
--  NOTE: the Spring Boot app seeds the same data automatically on first
--  startup (see DataSeeder.java, app.seed.enabled=true). Use this script
--  only if you prefer loading the data manually, or if you need the
--  INSERT statements for your project report. If you load it manually,
--  set app.seed.enabled=false so the seeder doesn't run as well.
--
--  Every account below uses the password: pass123
--  (stored as the BCrypt hash repeated on each row)
-- =====================================================================

USE food_ordering;

SET @pw = '$2b$10$0ykfQ2pCkWUGx23dr5dhA.UvFldk0Iq4rUdp19nOL8EdfGt7176k6';
SET @now = NOW(6);

-- ------------------------------------------------------------- users
INSERT INTO users (id, name, email, password_hash, phone, address, role, active, created_at) VALUES
(1,  'Sri Harini',      'customer@tiffinroute.com', @pw, '9840012345', '3B Lakshmi Apartments, Thillai Nagar, Trichy 620018', 'CUSTOMER', b'1', @now),
(2,  'Karthik Raja',    'karthik@tiffinroute.com',  @pw, '9840099887', '21 Anna Nagar, Trichy 620026',                        'CUSTOMER', b'1', @now),
(3,  'Meera Suresh',    'meera@tiffinroute.com',    @pw, '9791122334', '7 Woraiyur High Road, Trichy 620003',                 'CUSTOMER', b'1', @now),
(4,  'Vignesh Kumar',   'vignesh@tiffinroute.com',  @pw, '9791188990', '56 Srirangam East, Trichy 620006',                    'CUSTOMER', b'1', @now),
(5,  'Anand Krishnan',  'spice@tiffinroute.com',    @pw, '9000112233', '12 Cantonment Road, Trichy',                          'RESTAURANT', b'1', @now),
(6,  'Divya Menon',     'coastal@tiffinroute.com',  @pw, '9000112234', '8 Marina Lane, Trichy',                               'RESTAURANT', b'1', @now),
(7,  'Ramesh Iyer',     'garden@tiffinroute.com',   @pw, '9000112235', '45 Temple Street, Trichy',                            'RESTAURANT', b'1', @now),
(8,  'Lin Zhao',        'wok@tiffinroute.com',      @pw, '9000112236', '3 Thillai Nagar Main Road, Trichy',                   'RESTAURANT', b'1', @now),
(9,  'Suresh Babu',     'suresh@tiffinroute.com',   @pw, '9345566778', 'Thillai Nagar, Trichy',                               'DELIVERY_AGENT', b'1', @now),
(10, 'Arun Prasad',     'arun@tiffinroute.com',     @pw, '9345566779', 'Srirangam, Trichy',                                   'DELIVERY_AGENT', b'1', @now),
(11, 'Fathima Noor',    'fathima@tiffinroute.com',  @pw, '9345566780', 'Woraiyur, Trichy',                                    'DELIVERY_AGENT', b'1', @now),
(12, 'Rahul Dev',       'rahul@tiffinroute.com',    @pw, '9345566781', 'Cantonment, Trichy',                                  'DELIVERY_AGENT', b'1', @now),
(13, 'Platform Admin',  'admin@tiffinroute.com',    @pw, '9000000001', 'Head Office, Trichy',                                 'ADMIN', b'1', @now);

-- ------------------------------------------------------- restaurants
INSERT INTO restaurants (id, name, cuisine, address, city, image_url, tagline, rating, rating_count, delivery_time_mins, cost_for_two, active, owner_id, created_at) VALUES
(1, 'Spice Route Kitchen', 'Biryani, South Indian', '12 Cantonment Road, Trichy', 'Tiruchirappalli', 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900&q=80', 'Dum biryani cooked in sealed handis since 1998', 4.5, 210, 32, 450, b'1', 5, @now),
(2, 'Coastal Catch',       'Seafood, Chettinad',    '8 Marina Lane, Trichy',      'Tiruchirappalli', 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=900&q=80', 'Fish landed at Rameswaram, cooked the same evening', 4.3, 156, 38, 620, b'1', 6, @now),
(3, 'Green Garden Veg',    'Pure Veg, North Indian','45 Temple Street, Trichy',   'Tiruchirappalli', 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=900&q=80', 'Everything cooked without onion or garlic on request', 4.6, 320, 25, 380, b'1', 7, @now),
(4, 'Wok & Roll',          'Chinese, Asian',        '3 Thillai Nagar Main Road, Trichy', 'Tiruchirappalli', 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=900&q=80', 'High-flame wok cooking, no MSG', 4.2, 98, 28, 500, b'1', 8, @now);

-- --------------------------------------------------------- categories
INSERT INTO categories (id, name, icon, description, created_at) VALUES
(1, 'Biryani',        '🍛', 'Layered rice, slow-cooked meat', @now),
(2, 'Starters',       '🍢', 'Small plates to begin with', @now),
(3, 'Curries',        '🍲', 'Gravies for rice and bread', @now),
(4, 'Breads',         '🥖', 'Tandoor and tawa breads', @now),
(5, 'Rice & Noodles', '🍜', 'Fried rice, noodles, pulao', @now),
(6, 'Seafood',        '🐟', 'Fish, prawn and crab', @now),
(7, 'Desserts',       '🍨', 'Sweet endings', @now),
(8, 'Beverages',      '🥤', 'Drinks and coolers', @now),
(9, 'Sides',          '🥗', 'Raita, salads, papad', @now);

-- --------------------------------------------------------- food_items
-- Stock levels are deliberately mixed: items 7 and 23 are sold out, and
-- items 2, 9, 13, 18, 22, 24 sit at or below their low-stock threshold.
INSERT INTO food_items (id, restaurant_id, category_id, name, description, price, image_url, stock_count, low_stock_threshold, availability, prep_time_mins, is_veg, times_ordered, rating, active, created_at) VALUES
(1,  1, 1, 'Chicken Dum Biryani',      'Seeraga samba rice layered with marinated chicken, sealed and cooked on dum', 260, 'https://images.unsplash.com/photo-1563379091339-03246963d51a?w=600&q=80', 24, 6, 'AVAILABLE', 28, b'0', 142, 4.6, b'1', @now),
(2,  1, 1, 'Mutton Dum Biryani',       'Slow-cooked mutton on the bone with saffron and fried onion',                 340, 'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?w=600&q=80', 4,  5, 'LOW_STOCK', 35, b'0',  96, 4.7, b'1', @now),
(3,  1, 2, 'Chicken 65',               'Boneless chicken tossed with curry leaf, chilli and yoghurt',                 180, 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=600&q=80', 30, 6, 'AVAILABLE', 15, b'0', 168, 4.5, b'1', @now),
(4,  1, 5, 'Chicken Fried Rice',       'Wok-tossed rice with shredded chicken and spring onion',                      190, 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600&q=80', 18, 5, 'AVAILABLE', 18, b'0',  74, 4.2, b'1', @now),
(5,  1, 9, 'Onion Raita',              'Thick curd with onion, coriander and roasted cumin',                           50, 'https://images.unsplash.com/photo-1626500155537-7b4b1e5ab19a?w=600&q=80', 40, 8, 'AVAILABLE',  5, b'1', 190, 4.3, b'1', @now),
(6,  1, 8, 'Chilled Cola 500ml',       'Served cold, sealed bottle',                                                   60, 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=600&q=80', 50, 10,'AVAILABLE',  2, b'1', 205, 4.0, b'1', @now),
(7,  1, 9, 'Ennai Kathirikai',         'Baby brinjal in a roasted peanut and sesame gravy',                           110, 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600&q=80', 0,  5, 'OUT_OF_STOCK', 20, b'1', 58, 4.4, b'1', @now),
(8,  1, 8, 'Madurai Jigarthanda',      'Almond gum, nannari syrup and a scoop of palm ice cream',                      90, 'https://images.unsplash.com/photo-1546173159-315724a31696?w=600&q=80', 12, 4, 'AVAILABLE',  6, b'1',  88, 4.8, b'1', @now),
(9,  1, 7, 'Gulab Jamun (2 pc)',       'Warm khoya dumplings in cardamom syrup',                                       70, 'https://images.unsplash.com/photo-1666190092159-3171cf0fbb12?w=600&q=80', 3,  5, 'LOW_STOCK',  5, b'1', 120, 4.5, b'1', @now),
(10, 2, 6, 'Meen Varuval',             'Seer fish marinated in chilli and pepper, shallow fried',                     320, 'https://images.unsplash.com/photo-1611489142329-5f62cfa43e6e?w=600&q=80', 14, 5, 'AVAILABLE', 22, b'0',  87, 4.6, b'1', @now),
(11, 2, 6, 'Chettinad Prawn Masala',   'Prawns in a roasted spice masala with coconut',                               360, 'https://images.unsplash.com/photo-1633504581786-316c8002b1b9?w=600&q=80', 9,  6, 'AVAILABLE', 25, b'0',  64, 4.5, b'1', @now),
(12, 2, 3, 'Nandu Rasam',              'Peppery crab broth, a Chettinad staple',                                      140, 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=600&q=80', 20, 5, 'AVAILABLE', 15, b'0',  52, 4.4, b'1', @now),
(13, 2, 1, 'Fish Biryani',             'Short-grain rice cooked with masala fish',                                    290, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=600&q=80', 2,  4, 'LOW_STOCK', 30, b'0',  41, 4.3, b'1', @now),
(14, 2, 4, 'Appam (2 pc)',             'Lace-edged rice hoppers with coconut milk',                                    80, 'https://images.unsplash.com/photo-1630409351241-e90e7f5e434d?w=600&q=80', 35, 8, 'AVAILABLE', 10, b'1',  70, 4.2, b'1', @now),
(15, 3, 3, 'Paneer Butter Masala',     'Cottage cheese in a slow-simmered tomato and cashew gravy',                   220, 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=600&q=80', 26, 6, 'AVAILABLE', 20, b'1', 133, 4.5, b'1', @now),
(16, 3, 1, 'Hyderabadi Veg Biryani',   'Vegetables and paneer layered with basmati',                                  210, 'https://images.unsplash.com/photo-1596797038530-2c107229654b?w=600&q=80', 16, 5, 'AVAILABLE', 26, b'1', 101, 4.3, b'1', @now),
(17, 3, 4, 'Butter Naan',              'Tandoor naan brushed with butter',                                             45, 'https://images.unsplash.com/photo-1697155406014-04dc649b0c5c?w=600&q=80', 60, 10,'AVAILABLE',  8, b'1', 240, 4.4, b'1', @now),
(18, 3, 2, 'Gobi Manchurian',          'Crisp cauliflower in a tangy soy and garlic sauce',                           160, 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=600&q=80', 5,  6, 'LOW_STOCK', 16, b'1',  92, 4.2, b'1', @now),
(19, 3, 3, 'Dal Tadka',                'Yellow lentils finished with ghee, cumin and garlic',                         150, 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=600&q=80', 30, 6, 'AVAILABLE', 18, b'1',  78, 4.3, b'1', @now),
(20, 3, 7, 'Rasmalai (2 pc)',          'Soft paneer discs in saffron milk',                                            90, 'https://images.unsplash.com/photo-1605197584125-2f0b4d6a06f5?w=600&q=80', 11, 4, 'AVAILABLE',  5, b'1',  66, 4.6, b'1', @now),
(21, 4, 5, 'Veg Hakka Noodles',        'Hand-pulled noodles with julienned vegetables',                               170, 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=600&q=80', 22, 5, 'AVAILABLE', 15, b'1',  84, 4.1, b'1', @now),
(22, 4, 2, 'Chilli Chicken',           'Dry-tossed chicken with bell pepper and green chilli',                        210, 'https://images.unsplash.com/photo-1603360946369-dc9bb6258143?w=600&q=80', 7,  8, 'LOW_STOCK', 18, b'0', 110, 4.4, b'1', @now),
(23, 4, 2, 'Chicken Dim Sum (4 pc)',   'Steamed parcels served with chilli oil',                                      190, 'https://images.unsplash.com/photo-1496116218417-1a781b1c416c?w=600&q=80', 0,  4, 'OUT_OF_STOCK', 14, b'0', 59, 4.3, b'1', @now),
(24, 4, 5, 'Schezwan Fried Rice',      'Fiery Schezwan sauce, egg and spring onion',                                  185, 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=600&q=80', 19, 5, 'AVAILABLE', 16, b'0',  73, 4.2, b'1', @now),
(25, 4, 2, 'Veg Spring Roll (4 pc)',   'Crisp rolls stuffed with cabbage and carrot',                                 140, 'https://images.unsplash.com/photo-1544025162-d76694265947?w=600&q=80', 4,  5, 'LOW_STOCK', 12, b'1',  48, 4.0, b'1', @now);

-- ---------------------------------------------------- delivery_agents
INSERT INTO delivery_agents (id, user_id, vehicle, vehicle_number, zone, status, total_deliveries, rating, active, created_at) VALUES
(1, 9,  'Bike',       'TN-45-BZ-1123', 'Thillai Nagar', 'AVAILABLE',        34, 4.7, b'1', @now),
(2, 10, 'Scooter',    'TN-45-AS-8890', 'Srirangam',     'ASSIGNED',         21, 4.5, b'1', @now),
(3, 11, 'Bike',       'TN-45-FN-4521', 'Woraiyur',      'OUT_FOR_DELIVERY', 46, 4.8, b'1', @now),
(4, 12, 'EV Scooter', 'TN-45-RD-7710', 'Cantonment',    'AVAILABLE',        18, 4.4, b'1', @now);

-- -------------------------------------------------------------- coupons
INSERT INTO coupons (id, code, description, discount_percent, max_discount, min_order_value, active, created_at) VALUES
(1, 'WELCOME50', '50% off your first order, up to Rs.100',      50, 100, 199, b'1', @now),
(2, 'TRICHY20',  '20% off orders above Rs.300, up to Rs.150',   20, 150, 300, b'1', @now),
(3, 'BIRYANI10', '10% off, no minimum order',                   10,  80,   0, b'1', @now);

-- ------------------------------------------------------- faq_categories
INSERT INTO faq_categories (id, name, slug, icon, sort_order, created_at) VALUES
(1, 'My Order',              'my-order',            '📦', 1, @now),
(2, 'Payment',               'payment',             '💳', 2, @now),
(3, 'Cancellation & Refund', 'cancellation-refund', '↩️', 3, @now),
(4, 'Food Availability',     'food-availability',   '🍽️', 4, @now),
(5, 'Delivery',              'delivery',            '🛵', 5, @now),
(6, 'Account & Login',       'account-login',       '👤', 6, @now),
(7, 'Other Issues',          'other-issues',        '❓', 7, @now);

-- ----------------------------------------------------------------- faqs
INSERT INTO faqs (faq_category_id, question, answer, tags, active, created_at) VALUES
(1, 'How do I track my order?', 'Open My orders and pick the live order. The timeline shows each stage as it happens: placed, confirmed, preparing, ready, assigned, out for delivery and delivered.', 'track,status,timeline', b'1', @now),
(1, 'Can I add an item after placing the order?', 'No. Once an order is placed the restaurant has already received it. Place a second order, or call the restaurant using the number on the tracking page.', 'add,edit,change', b'1', @now),
(1, 'Why does my order show a priority score?', 'Restaurants see a suggested cooking sequence based on how long each order has waited, the promised time, preparation time and the number of items. It helps the kitchen decide what to cook next.', 'priority,queue,score', b'1', @now),
(1, 'Can I order from two restaurants at once?', 'Not in a single order. Each order belongs to one restaurant so that preparation and pickup stay together. Place the second order separately.', 'multiple,restaurants,cart', b'1', @now),
(2, 'Which payment methods can I use?', 'UPI, card and cash on delivery. Payments in this project are simulated, so no money moves and no card details are stored.', 'upi,card,cod,methods', b'1', @now),
(2, 'When is a prepaid order charged?', 'UPI and card orders are marked paid as soon as the order is placed. Cash on delivery stays pending until the agent hands over the food.', 'charge,paid,pending', b'1', @now),
(2, 'My coupon was rejected. Why?', 'Coupons have a minimum order value and can be deactivated by the platform. The checkout message names the exact reason, for example TRICHY20 applies only above Rs.300.', 'coupon,discount,invalid', b'1', @now),
(3, 'Until when can I cancel an order?', 'Cancellation is open while the order is PLACED or CONFIRMED. Once the restaurant moves it to PREPARING the food is already on the stove and the system refuses the cancellation.', 'cancel,window,refuse', b'1', @now),
(3, 'My cancellation was rejected. What now?', 'That means the order has reached PREPARING or later. Raise a support request from this Help Centre with your order number and the restaurant will review it directly.', 'rejected,invalid,support', b'1', @now),
(3, 'How long does a refund take?', 'Prepaid orders are marked refunded immediately in the system, and a real bank would return the money in three to five working days. Cash orders have nothing to refund.', 'refund,money,time', b'1', @now),
(3, 'Does cancelling return the food to stock?', 'Yes. Cancelling an order restores the stock count of every item in it, so other customers can order those portions again.', 'stock,restore', b'1', @now),
(4, 'Why is a dish greyed out?', 'Its stock count has reached zero, so it is marked OUT_OF_STOCK and Add to cart is disabled. Restaurants restock through the day.', 'out of stock,sold out,disabled', b'1', @now),
(4, 'What does "Only 3 left" mean?', 'The remaining stock is at or below the restaurant low-stock threshold, so the item shows a LOW_STOCK warning. You can still order up to the quantity that is left.', 'low stock,only,left', b'1', @now),
(4, 'An item went out of stock while it was in my cart.', 'Stock is checked again at checkout. If someone else took the last portion, checkout stops and names the dish so you can remove or replace it.', 'cart,checkout,stock', b'1', @now),
(5, 'How is a delivery agent chosen?', 'When the restaurant marks an order READY, the system assigns the next available agent in rotation. The agent then moves the order to out for delivery and finally delivered.', 'agent,assign,round robin', b'1', @now),
(5, 'No agent was assigned to my ready order.', 'Every agent was busy at that moment. The order stays READY and the restaurant can retry assignment as soon as one becomes free.', 'no agent,busy,waiting', b'1', @now),
(5, 'What is the delivery fee?', 'Rs.30 on orders below Rs.499, and free above that. The fee is shown on the cart before you pay.', 'fee,charge,free', b'1', @now),
(6, 'I forgot my password.', 'This academic build does not include password reset by email. Ask the platform admin to reset it, or register a fresh account.', 'password,reset,forgot', b'1', @now),
(6, 'Can one account be a customer and a restaurant?', 'No. Each account has exactly one role, and the app only shows the dashboard and actions that role is allowed to use.', 'role,account,access', b'1', @now),
(6, 'How do I update my delivery address?', 'Open Profile from the menu, edit the address and save. Checkout uses the saved address by default and lets you type a different one for a single order.', 'address,profile,update', b'1', @now),
(7, 'Where do recommendations come from?', 'Recommended for you looks at the categories, dishes and restaurants in your own order history. Customers also ordered counts how often two dishes appear in the same order. Both are plain rules, not machine learning.', 'recommendation,suggest,algorithm', b'1', @now),
(7, 'How do I report a problem with the food?', 'Use the contact option at the bottom of this page with your order number. Support hours are 8:00 AM to 11:30 PM.', 'complaint,quality,report', b'1', @now);

-- --------------------------------------------------------------- orders
-- Delivered history (orders 1-8) gives the recommender something to work
-- with; orders 9-13 sit at different points of the lifecycle; order 14 is
-- cancelled. created_at is backdated so waiting times look realistic.
INSERT INTO orders (id, customer_id, restaurant_id, delivery_agent_id, subtotal, discount, delivery_fee, total, coupon_code, payment_method, status, priority_score, manual_priority, promised_minutes, delivery_address, delivered_at, created_at) VALUES
(1,  1, 1, 1, 500, 240, 0,  260, 'TRICHY20',  'UPI',  'DELIVERED', 40, NULL, 42, '3B Lakshmi Apartments, Thillai Nagar, Trichy 620018', DATE_SUB(@now, INTERVAL 2 DAY), DATE_SUB(@now, INTERVAL 2 DAY)),
(2,  1, 1, 2, 370,  90, 30, 310, 'BIRYANI10', 'CARD', 'DELIVERED', 40, NULL, 42, '3B Lakshmi Apartments, Thillai Nagar, Trichy 620018', DATE_SUB(@now, INTERVAL 5 DAY), DATE_SUB(@now, INTERVAL 5 DAY)),
(3,  1, 4, 3, 380,  60, 30, 350, 'BIRYANI10', 'COD',  'DELIVERED', 40, NULL, 38, '3B Lakshmi Apartments, Thillai Nagar, Trichy 620018', DATE_SUB(@now, INTERVAL 8 DAY), DATE_SUB(@now, INTERVAL 8 DAY)),
(4,  2, 1, 4, 800, 180, 0,  620, 'TRICHY20',  'UPI',  'DELIVERED', 40, NULL, 42, '21 Anna Nagar, Trichy 620026',                        DATE_SUB(@now, INTERVAL 3 DAY), DATE_SUB(@now, INTERVAL 3 DAY)),
(5,  3, 1, 1, 430, 150, 30, 310, 'TRICHY20',  'UPI',  'DELIVERED', 40, NULL, 42, '7 Woraiyur High Road, Trichy 620003',                 DATE_SUB(@now, INTERVAL 4 DAY), DATE_SUB(@now, INTERVAL 4 DAY)),
(6,  4, 1, 2, 690, 120, 0,  570, 'TRICHY20',  'CARD', 'DELIVERED', 40, NULL, 42, '56 Srirangam East, Trichy 620006',                    DATE_SUB(@now, INTERVAL 6 DAY), DATE_SUB(@now, INTERVAL 6 DAY)),
(7,  3, 3, 3, 355, 200, 30, 185, 'TRICHY20',  'UPI',  'DELIVERED', 40, NULL, 35, '7 Woraiyur High Road, Trichy 620003',                 DATE_SUB(@now, INTERVAL 7 DAY), DATE_SUB(@now, INTERVAL 7 DAY)),
(8,  4, 2, 4, 480,  95, 30, 415, 'TRICHY20',  'COD',  'DELIVERED', 40, NULL, 48, '56 Srirangam East, Trichy 620006',                    DATE_SUB(@now, INTERVAL 9 DAY), DATE_SUB(@now, INTERVAL 9 DAY)),
(9,  2, 1, NULL, 390, 0, 30, 420, NULL, 'UPI',  'PLACED',           58, NULL, 42, '21 Anna Nagar, Trichy 620026',        NULL, DATE_SUB(@now, INTERVAL 4 MINUTE)),
(10, 3, 1, NULL, 640, 0, 0,  640, NULL, 'COD',  'CONFIRMED',        67, NULL, 42, '7 Woraiyur High Road, Trichy 620003', NULL, DATE_SUB(@now, INTERVAL 11 MINUTE)),
(11, 4, 1, NULL, 550, 0, 0,  550, NULL, 'CARD', 'PREPARING',        86, NULL, 42, '56 Srirangam East, Trichy 620006',    NULL, DATE_SUB(@now, INTERVAL 22 MINUTE)),
(12, 2, 3, 2,    300, 0, 30, 330, NULL, 'UPI',  'ASSIGNED',         74, NULL, 35, '21 Anna Nagar, Trichy 620026',        NULL, DATE_SUB(@now, INTERVAL 26 MINUTE)),
(13, 3, 2, 3,    520, 0, 0,  520, NULL, 'UPI',  'OUT_FOR_DELIVERY', 80, NULL, 48, '7 Woraiyur High Road, Trichy 620003', NULL, DATE_SUB(@now, INTERVAL 34 MINUTE)),
(14, 4, 4, NULL, 185, 45, 30, 170, NULL, 'UPI', 'CANCELLED',        40, NULL, 38, '56 Srirangam East, Trichy 620006',    NULL, DATE_SUB(@now, INTERVAL 60 MINUTE));
UPDATE orders SET cancel_reason = 'Ordered by mistake' WHERE id = 14;

-- ---------------------------------------------------------- order_items
INSERT INTO order_items (order_id, food_id, food_name, price, quantity, prep_time_mins, created_at) VALUES
(1, 1, 'Chicken Dum Biryani', 260, 1, 28, @now),
(1, 3, 'Chicken 65',          180, 1, 15, @now),
(1, 6, 'Chilled Cola 500ml',   60, 1,  2, @now),
(2, 4, 'Chicken Fried Rice',  190, 1, 18, @now),
(2, 3, 'Chicken 65',          180, 1, 15, @now),
(3, 22,'Chilli Chicken',      210, 1, 18, @now),
(3, 21,'Veg Hakka Noodles',   170, 1, 15, @now),
(4, 1, 'Chicken Dum Biryani', 260, 2, 28, @now),
(4, 3, 'Chicken 65',          180, 1, 15, @now),
(4, 5, 'Onion Raita',          50, 2,  5, @now),
(5, 1, 'Chicken Dum Biryani', 260, 1, 28, @now),
(5, 5, 'Onion Raita',          50, 1,  5, @now),
(5, 6, 'Chilled Cola 500ml',   60, 2,  2, @now),
(6, 1, 'Chicken Dum Biryani', 260, 1, 28, @now),
(6, 3, 'Chicken 65',          180, 2, 15, @now),
(6, 9, 'Gulab Jamun (2 pc)',   70, 1,  5, @now),
(7, 15,'Paneer Butter Masala',220, 1, 20, @now),
(7, 17,'Butter Naan',          45, 3,  8, @now),
(8, 10,'Meen Varuval',        320, 1, 22, @now),
(8, 14,'Appam (2 pc)',         80, 2, 10, @now),
(9, 2, 'Mutton Dum Biryani',  340, 1, 35, @now),
(9, 5, 'Onion Raita',          50, 1,  5, @now),
(10,1, 'Chicken Dum Biryani', 260, 2, 28, @now),
(10,6, 'Chilled Cola 500ml',   60, 2,  2, @now),
(11,3, 'Chicken 65',          180, 2, 15, @now),
(11,4, 'Chicken Fried Rice',  190, 1, 18, @now),
(12,16,'Hyderabadi Veg Biryani',210,1,26, @now),
(12,20,'Rasmalai (2 pc)',      90, 1,  5, @now),
(13,11,'Chettinad Prawn Masala',360,1,25, @now),
(13,14,'Appam (2 pc)',         80, 2, 10, @now),
(14,24,'Schezwan Fried Rice', 185, 1, 16, @now);

-- ----------------------------------------------------- item_pair_counts
-- Counted from the delivered orders above: biryani travels with Chicken 65,
-- raita and cola, which is what "Customers Also Ordered" surfaces.
INSERT INTO item_pair_counts (food_id_a, food_id_b, pair_count, created_at) VALUES
(1, 3, 3, @now), (3, 1, 3, @now),
(1, 5, 2, @now), (5, 1, 2, @now),
(1, 6, 2, @now), (6, 1, 2, @now),
(3, 5, 1, @now), (5, 3, 1, @now),
(3, 6, 1, @now), (6, 3, 1, @now),
(3, 4, 1, @now), (4, 3, 1, @now),
(5, 6, 1, @now), (6, 5, 1, @now),
(1, 9, 1, @now), (9, 1, 1, @now),
(3, 9, 1, @now), (9, 3, 1, @now),
(21,22,1, @now), (22,21,1, @now),
(15,17,1, @now), (17,15,1, @now),
(10,14,1, @now), (14,10,1, @now);

-- ------------------------------------------------------------- payments
INSERT INTO payments (order_id, method, status, amount, txn_ref, created_at) VALUES
(1,  'UPI',  'PAID',     260, 'SIM-A1B2C3D4', @now),
(2,  'CARD', 'PAID',     310, 'SIM-B2C3D4E5', @now),
(3,  'COD',  'PAID',     350, 'SIM-C3D4E5F6', @now),
(4,  'UPI',  'PAID',     620, 'SIM-D4E5F6A7', @now),
(5,  'UPI',  'PAID',     310, 'SIM-E5F6A7B8', @now),
(6,  'CARD', 'PAID',     570, 'SIM-F6A7B8C9', @now),
(7,  'UPI',  'PAID',     185, 'SIM-A7B8C9D0', @now),
(8,  'COD',  'PAID',     415, 'SIM-B8C9D0E1', @now),
(9,  'UPI',  'PAID',     420, 'SIM-C9D0E1F2', @now),
(10, 'COD',  'PENDING',  640, 'SIM-D0E1F2A3', @now),
(11, 'CARD', 'PAID',     550, 'SIM-E1F2A3B4', @now),
(12, 'UPI',  'PAID',     330, 'SIM-F2A3B4C5', @now),
(13, 'UPI',  'PAID',     520, 'SIM-A3B4C5D6', @now),
(14, 'UPI',  'REFUNDED', 170, 'SIM-B4C5D6E7', @now);

-- -------------------------------------------------------------- reviews
INSERT INTO reviews (customer_id, restaurant_id, order_id, rating, comment, created_at) VALUES
(1, 1, 1, 5, 'Biryani arrived hot and the Chicken 65 was properly crisp.', @now),
(2, 1, 4, 4, 'Good portions. Raita could be a little thicker.',            @now),
(3, 3, 7, 5, 'Paneer butter masala tasted like home cooking.',             @now),
(4, 2, 8, 4, 'Fish was fresh, delivery took a few minutes longer.',        @now);
