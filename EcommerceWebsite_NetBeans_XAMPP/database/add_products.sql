USE ecommerce;

-- Safe to run on an existing database; products already present by name are skipped.
INSERT INTO products(name,description,price,image,stock,category)
SELECT '27-inch 4K Gaming Monitor','Ultra HD gaming monitor with a 144Hz refresh rate',18999,'monitor.svg',8,'Gaming'
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='27-inch 4K Gaming Monitor')
UNION ALL
SELECT 'Wireless Gaming Controller','Ergonomic wireless controller with vibration feedback',2499,'controller.svg',18,'Gaming'
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Wireless Gaming Controller')
UNION ALL
SELECT 'USB Streaming Microphone','Plug-and-play microphone for streaming and voice chat',3299,'microphone.svg',12,'Accessories'
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='USB Streaming Microphone')
UNION ALL
SELECT 'Ergonomic Gaming Chair','Adjustable chair with lumbar support and breathable cushioning',8499,'chair.svg',6,'Furniture'
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Ergonomic Gaming Chair');