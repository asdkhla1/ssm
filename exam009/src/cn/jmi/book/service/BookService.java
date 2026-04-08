package cn.jmi.book.service;

import java.util.List;

import cn.jmi.book.pojo.Book;

public interface BookService {

    List<Book> findAllBooks();

    Book findBookById(Integer id);

    int addBook(Book book);

    int updateBook(Book book);

    int deleteBook(Integer id);
}