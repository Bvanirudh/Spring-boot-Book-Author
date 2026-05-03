package com.example.library.repository;

import com.example.library.entity.Book;
import com.example.library.dto.BookAuthorDTO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    @Query("SELECT new com.example.library.dto.BookAuthorDTO(b.title, b.isbn, b.genre, b.price, a.name, a.email) FROM Book b INNER JOIN b.author a")
    List<BookAuthorDTO> findBooksWithAuthorDetails();
}
