create table books(
	book_id int primary key,
    title varchar(255),
    author varchar(150),
    publication_year int,
    pages int
);
create table borrowingrecords(
	record_id int primary key,
    book_id int,
    foreign key(book_id) references books(book_id),
    borrow_date date
);
-- 1.Sử dụng COUNT
	select count(book_id) as total_books
    from books;
-- 2. Sử dụng SUM
	select sum(pages) as  total_pages_in_library
    from books;
-- 3. Sử dụng AVG
	select avg(pages) as average_pages_per_book
    from books
    where book_id = 1;
-- 4. Sử dụng MIN và MAX( với số)
	select min(publication_year) as oldest_book_year , max(publication_year) as newest_book_year
    from books;
-- 5. Sử dụng MIN (với ngày tháng)
	select min(borrow_date) as first_borrow_date
    from borrowingrecords;
-- 6. Kết hợp với WHERE
	select count(book_id) as books_after_2000
    from books
    where publication_year > 2000;
    