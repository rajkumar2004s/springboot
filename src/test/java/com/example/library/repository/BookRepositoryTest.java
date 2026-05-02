package com.example.library.repository;

import com.example.library.dto.AuthorBookDTO;
import com.example.library.entity.Author;
import com.example.library.entity.Book;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
public class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    public void testCustomJoinQuery() {
        Author author = new Author("Test Author", "test@example.com");
        authorRepository.save(author);

        Book book = new Book("Test Book", "1234567890", author);
        bookRepository.save(book);

        List<AuthorBookDTO> details = bookRepository.getAuthorBookDetails();

        assertThat(details).isNotEmpty();
        assertThat(details.get(0).getAuthorName()).isEqualTo("Test Author");
        assertThat(details.get(0).getBookTitle()).isEqualTo("Test Book");
    }
}
