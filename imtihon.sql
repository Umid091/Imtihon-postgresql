 create table users (
 id serial primary key,
 full_name varchar(100) not null,
 email varchar(90) unique not null,
 password text not null,
 created_at timestamp default  CURRENT_TIMESTAMP

 )


 create table authors (
 id serial primary key,
 full_name varchar(70),
 county varchar(100)
 )



 create table genres(
 id 	serial primary key,
 name varchar(100) not null
 )



 create table books(
 id serial primary key,
 title varchar(100) not null,
 author_id int not null,
 discription text,
 published_year date not null,
 genre_id int not null,
 created_at timestamp default current_timestamp
 )



 create table comments(
 id serial primary key,
 user_id int not null,
 book_id int not null,
 content text not null,
 created_at timestamp default current_timestamp
 )




 alter table comments
 add constraint fk_commants_users
 foreign key (user_id)
 references users(id)



 alter table comments
 add constraint fk_comments_books
 foreign key (book_id)
 references books(id)



 alter table books
 add constraint fk_book_genre
 foreign key (genre_id)
 references genres(id)



 alter table books
 add constraint fk_book_author
 foreign key (author_id)
 references authors(id)


 insert into users (full_name, email, password) values
 ('Ali Valiyev', 'ali@mail.com', 'pass123'),
 ('Vali Karimov', 'vali@mail.com', 'pass123'),
 ('Dilshod Bek', 'dilshod@mail.com', 'pass123'),
 ('Malika Islomova', 'malika@mail.com', 'pass123'),
 ('Aziza Rahmonova', 'aziza@mail.com', 'pass123');


 insert into authors (full_name, county) values
 ('Robert Martin', 'usa'),
 ('Martin Fowler', 'UK'),
 ('Abdulla Qodiriy', 'Uzbekistan'),
 ('Chingiz Aytmatov', 'Kyrgyzstan'),
 ('Paulo Coelho', 'Brazil');


 insert into genres (name) values
 ('Dasturlash'),
 ('Ilmiy'),
 ('Badiiy'),
 ('Motivatsion'),
 ('Tarixiy');



 insert into books (title, author_id, genre_id, published_year) values
 ('Clean Code', 1, 1, '2008-01-01'),
 ('Refactoring', 2, 1, '1999-01-01'),
 ('O‘tkan kunlar', 3, 3, '1925-01-01'),
 ('Oq kema', 4, 3, '1970-01-01'),
 ('Alkimyogar', 5, 4, '1988-01-01');



 insert into comments (user_id, book_id, content) values
 (1, 1, 'Juda foydali kitob'),
 (2, 1, 'Har bir dasturchi o‘qishi kerak'),
 (3, 3, 'Ajoyib asar'),
 (4, 5, 'Motivatsiya beradi'),
 (5, 2, 'Yaxshi tushuntirilgan');


====================Varyant-B==========

 1-savol:Har bir country bo‘yicha nechta muallif borligini chiqaring
 select a.county, count(a.id) as mualliflar_soni from authors a
 group by  a.county


 2-savol:Kitob yozmagan mualliflarni chiqaring
 select a.id, a.full_name from authors a
 left join  books b on b.author_id = a.id
 where b.id is null;



 3-savol:Har bir foydalanuvchi nechta komment yozganini chiqaring
 select u.full_name, count(c.id) as nechta_comment_yozgani from users u
 left join comments c on  c.user_id = u.id
 group by  u.full_name;



 4-savol:Har bir muallif yozgan kitoblar sonini chiqaring
 select  a.full_name, count(b.id) as yozgan_kitobkar_soni from authors a
 inner join  books b on b.author_id = a.id
 group by  a.full_name;













































