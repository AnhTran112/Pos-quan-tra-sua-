-- Script tạo / dùng database cho ứng dụng POS trà sữa
-- Database mục tiêu: milktea_pos

DROP DATABASE IF EXISTS milktea_pos;
CREATE DATABASE milktea_pos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE milktea_pos;

CREATE TABLE categories (
  id BIGINT NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  description VARCHAR(255),
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE products (
  id BIGINT NOT NULL AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  description VARCHAR(255),
  price DOUBLE NOT NULL DEFAULT 0,
  stock_quantity INT NOT NULL DEFAULT 0,
  image_url VARCHAR(500),
  category_id BIGINT,
  PRIMARY KEY (id),
  CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE customers (
  id BIGINT NOT NULL AUTO_INCREMENT,
  name VARCHAR(150),
  phone VARCHAR(30),
  email VARCHAR(150),
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE users (
  id BIGINT NOT NULL AUTO_INCREMENT,
  username VARCHAR(100) NOT NULL,
  password VARCHAR(255),
  role VARCHAR(50),
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE orders (
  id BIGINT NOT NULL AUTO_INCREMENT,
  order_code VARCHAR(50) NOT NULL UNIQUE,
  customer_id BIGINT,
  user_id BIGINT,
  payment_method VARCHAR(100),
  status VARCHAR(50),
  total_amount DOUBLE NOT NULL DEFAULT 0,
  created_at DATETIME,
  PRIMARY KEY (id),
  CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id),
  CONSTRAINT fk_orders_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE order_items (
  id BIGINT NOT NULL AUTO_INCREMENT,
  order_id BIGINT NOT NULL,
  product_id BIGINT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  unit_price DOUBLE NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id),
  CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO categories (name, description) VALUES
  ('Trà sữa', 'Các món trà sữa truyền thống'),
  ('Trái cây', 'Trà sữa vị trái cây tươi ngon'),
  ('Topping', 'Topping và phụ gia'),
  ('Trà nguyên chất', 'Các loại trà thanh mát nguyên bản'),
  ('Đá xay', 'Đồ uống đá xay mát lạnh'),
  ('Sữa chua', 'Các loại sữa chua trái cây'),
  ('Nước ép', 'Nước ép trái cây tươi mát'),
  ('Cà phê', 'Cà phê Việt Nam và máy pha'),
  ('Bánh ngọt', 'Bánh ngọt ăn kèm');

INSERT INTO products (name, description, price, stock_quantity, image_url, category_id) VALUES
  ('Trà sữa matcha', 'Matcha thơm ngậy', 39000, 25, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa trân châu', 'Dễ uống, ngọt dịu', 35000, 30, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa Thái xanh', 'Đậm vị trà Thái Lan', 35000, 40, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa Ô long nướng', 'Đậm đà hương Ô long nướng', 45000, 20, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa dâu', 'Hương dâu tươi', 42000, 20, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Trà sữa xoài', 'Mùi xoài thơm', 45000, 18, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Trà đào cam sả', 'Thanh mát giải nhiệt cực đã', 40000, 30, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Trà vải', 'Thơm mùi vải thiều tươi', 38000, 25, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Topping trân châu', 'Trân châu đen dẻo', 8000, 100, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Trân châu trắng', 'Trân châu trắng giòn sần sật', 10000, 50, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Pudding trứng', 'Pudding trứng mềm mịn', 12000, 40, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Thạch dừa', 'Thạch dừa giòn ngọt', 10000, 50, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Trà Lài', 'Trà xanh hương lài thơm mát', 30000, 30, 'https://images.unsplash.com/photo-1597481499750-3e6b22637e12?w=500&q=80', 4),
  ('Trà Đen', 'Trà đen truyền thống', 30000, 30, 'https://images.unsplash.com/photo-1597481499750-3e6b22637e12?w=500&q=80', 4),
  ('Matcha đá xay', 'Matcha đá xay với kem tươi', 55000, 15, 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=500&q=80', 5),
  ('Socola đá xay', 'Socola đá xay đậm đà', 50000, 15, 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=500&q=80', 5),
  ('Sữa chua dâu', 'Sữa chua dâu tây tươi', 40000, 20, 'https://images.unsplash.com/photo-1511910849309-0dffb8785146?w=500&q=80', 6),
  ('Sữa chua nếp cẩm', 'Sữa chua dẻo nếp cẩm truyền thống', 35000, 25, 'https://images.unsplash.com/photo-1511910849309-0dffb8785146?w=500&q=80', 6),
  ('Trà sữa khoai môn', 'Vị khoai môn bùi béo', 38000, 30, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa socola', 'Hương socola đậm đà', 40000, 25, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa sương sáo', 'Kèm sương sáo thanh mát', 35000, 30, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà sữa than tre', 'Độc lạ và tốt cho sức khỏe', 45000, 15, 'https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500&q=80', 1),
  ('Trà dâu tằm', 'Trà kết hợp mứt dâu tằm', 42000, 20, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Trà bưởi mật ong', 'Giải nhiệt cực đã', 40000, 25, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Trà chanh dây tuyết', 'Chua ngọt và mát lạnh', 45000, 15, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 2),
  ('Thạch nha đam', 'Giòn và thanh mát', 10000, 50, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Thạch phô mai', 'Nhân phô mai béo ngậy', 15000, 30, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Kem cheese (Macchiato)', 'Lớp kem mặn béo ngậy', 15000, 20, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Khúc bạch', 'Khúc bạch phô mai tan chảy', 12000, 40, 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&q=80', 3),
  ('Trà Thiết Quan Âm', 'Hương vị trà hảo hạng', 40000, 10, 'https://images.unsplash.com/photo-1597481499750-3e6b22637e12?w=500&q=80', 4),
  ('Cookies đá xay', 'Đá xay cùng bánh Oreo', 50000, 15, 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=500&q=80', 5),
  ('Khoai môn đá xay', 'Khoai môn xay nhuyễn cùng kem', 55000, 10, 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=500&q=80', 5),
  ('Sữa chua việt quất', 'Sữa chua dẻo việt quất', 42000, 20, 'https://images.unsplash.com/photo-1511910849309-0dffb8785146?w=500&q=80', 6),
  ('Sữa chua thạch dừa', 'Kết hợp thạch dừa giòn', 38000, 25, 'https://images.unsplash.com/photo-1511910849309-0dffb8785146?w=500&q=80', 6),
  ('Nước ép ổi', 'Ổi hồng ngọt lịm', 35000, 15, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 7),
  ('Nước ép dưa hấu', 'Dưa hấu tươi mát', 35000, 20, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 7),
  ('Nước ép táo', 'Nước ép táo nguyên chất', 40000, 15, 'https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500&q=80', 7),
  ('Cà phê đen đá', 'Cà phê nguyên chất', 25000, 40, 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80', 8),
  ('Cà phê sữa đá', 'Cà phê truyền thống', 29000, 50, 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80', 8),
  ('Bạc xỉu', 'Bạc xỉu nhiều sữa', 32000, 30, 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80', 8),
  ('Cà phê cốt dừa', 'Cà phê kết hợp cốt dừa béo', 45000, 20, 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80', 8),
  ('Tiramisu', 'Bánh Tiramisu Ý', 35000, 15, 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500&q=80', 9),
  ('Macaron', 'Bánh Macaron đủ vị', 20000, 30, 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500&q=80', 9),
  ('Bánh sừng trâu', 'Bánh sừng trâu bơ tỏi', 25000, 20, 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500&q=80', 9);

-- Nếu cần cấp quyền cho user dùng app:
-- GRANT ALL PRIVILEGES ON milktea_pos.* TO 'root'@'localhost';
-- FLUSH PRIVILEGES;
