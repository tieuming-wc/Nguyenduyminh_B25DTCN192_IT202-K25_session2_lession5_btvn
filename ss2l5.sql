create database Freeship;
use Freeship;

create table Restaurants (
    restaurant_id int primary key,
    restaurant_name varchar(200),
    address varchar(255),
    district varchar(100),
    rating decimal(2,1)
);

insert into Restaurants (restaurant_id, restaurant_name, address, district, rating)
values
('1','Com Ga ','123 Le Loi','Quận 1','4.5'),
('2','Pho Bo ','45 Nguyen Trai','Quận 1','3.9'),
('3','Bun Bo tron','78 Vo Van Tan','Quận 3','4.2'),
('4','Tra Sua do do','12 Ly Tu Trong','Quận 1','4.8'),
('5','Banh Mi 1tr','9 Nguyen Dinh Chieu','Quận 3','3.5'),
('6','Lau Thai Tomyum','22 Hai Ba Trung','Quận 2','4.7'),
('7','Com Tam nha Minh','66 Cach Mang Thang 8','Quận 3','4.6');

alter table Restaurants
add created_at datetime;

select restaurant_name, created_at
from Restaurants
-- ko có order by nên sẽ lấy ngẫn nhiên chứ ko phair là mới nhất
order by created_at desc
limit 5;