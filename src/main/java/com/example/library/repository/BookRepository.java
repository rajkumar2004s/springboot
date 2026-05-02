package com.example.library.repository;

import com.example.library.dto.AuthorBookDTO;
import com.example.library.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    @Query("SELECT new com.example.library.dto.AuthorBookDTO(a.name, b.title, b.isbn) FROM Book b JOIN b.author a")
    List<AuthorBookDTO> getAuthorBookDetails();
}
