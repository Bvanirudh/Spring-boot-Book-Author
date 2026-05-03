package com.example.library.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class BookAuthorDTO {
    private String title;
    private String isbn;
    private String genre;
    private Double price;
    private String authorName;
    private String authorEmail;
}
