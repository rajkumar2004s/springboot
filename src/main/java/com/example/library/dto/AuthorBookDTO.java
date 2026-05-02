package com.example.library.dto;

public class AuthorBookDTO {
    private String authorName;
    private String bookTitle;
    private String isbn;

    public AuthorBookDTO(String authorName, String bookTitle, String isbn) {
        this.authorName = authorName;
        this.bookTitle = bookTitle;
        this.isbn = isbn;
    }

    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }

    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }

    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
}
