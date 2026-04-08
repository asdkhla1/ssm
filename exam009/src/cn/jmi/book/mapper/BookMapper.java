package cn.jmi.book.mapper;

import java.util.List;

import org.apache.ibatis.annotations.*;

import cn.jmi.book.pojo.Book;

public interface BookMapper {

    @Select("SELECT id, book_no AS bookNo, book_name AS bookName, author, isbn, price, stock, category, description FROM book")
    List<Book> findAll();

    @Select("SELECT id, book_no AS bookNo, book_name AS bookName, author, isbn, price, stock, category, description FROM book WHERE id = #{id}")
    Book findById(Integer id);

    @Insert("INSERT INTO book(book_no, book_name, author, isbn, price, stock, category, description) VALUES(#{bookNo}, #{bookName}, #{author}, #{isbn}, #{price}, #{stock}, #{category}, #{description})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int addBook(Book book);

    @Update("UPDATE book SET book_no = #{bookNo}, book_name = #{bookName}, author = #{author}, isbn = #{isbn}, price = #{price}, stock = #{stock}, category = #{category}, description = #{description} WHERE id = #{id}")
    int updateBook(Book book);

    @Delete("DELETE FROM book WHERE id = #{id}")
    int deleteBook(Integer id);
}