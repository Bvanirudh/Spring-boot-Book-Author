package com.example.library.controller;

import com.example.library.entity.Author;
import com.example.library.entity.Book;
import com.example.library.service.AuthorService;
import com.example.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.lang.NonNull;

@Controller
public class WebController {

    @Autowired
    private AuthorService authorService;

    @Autowired
    private BookRepository bookRepository;

    @GetMapping("/")
    public String index() {
        return "redirect:/books-join";
    }

    // --- Author endpoints ---
    @GetMapping("/authors")
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.getAllAuthors());
        return "authors";
    }

    @GetMapping("/authors/add")
    public String showAddAuthorForm(Model model) {
        model.addAttribute("author", new Author());
        return "add-author";
    }

    @PostMapping("/authors/add")
    public String addAuthor(@ModelAttribute("author") @NonNull Author author) {
        authorService.saveAuthor(author);
        return "redirect:/authors";
    }

    // --- Book endpoints ---
    @GetMapping("/books")
    public String listBooks(Model model) {
        model.addAttribute("books", bookRepository.findAll());
        return "books";
    }

    @GetMapping("/books/add")
    public String showAddBookForm(Model model) {
        model.addAttribute("book", new Book());
        model.addAttribute("authors", authorService.getAllAuthors());
        return "add-book";
    }

    @PostMapping("/books/add")
    public String addBook(@ModelAttribute("book") @NonNull Book book) {
        // Find actual author to avoid detached entity issues
        if (book.getAuthor() != null && book.getAuthor().getId() != null) {
            Author author = authorService.getAuthorById(book.getAuthor().getId());
            book.setAuthor(author);
        }
        bookRepository.save(book);
        return "redirect:/books";
    }

    // --- JOIN endpoints ---
    @GetMapping("/books-join")
    public String listBooksWithAuthors(Model model) {
        model.addAttribute("booksWithAuthors", bookRepository.findBooksWithAuthorDetails());
        return "books-with-authors";
    }

    // --- Update Author endpoints ---
    @GetMapping("/authors/edit/{id}")
    public String showEditAuthorForm(@PathVariable("id") long id, Model model) {
        Author author = authorService.getAuthorById(id);
        model.addAttribute("author", author);
        return "edit-author";
    }

    @PostMapping("/authors/update/{id}")
    public String updateAuthor(@PathVariable("id") long id, @ModelAttribute("author") @NonNull Author author) {
        author.setId(id);
        authorService.saveAuthor(author);
        return "redirect:/authors";
    }

    // --- Update Book endpoints ---
    @GetMapping("/books/edit/{id}")
    public String showEditBookForm(@PathVariable("id") long id, Model model) {
        Book book = bookRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Invalid book Id:" + id));
        model.addAttribute("book", book);
        model.addAttribute("authors", authorService.getAllAuthors());
        return "edit-book";
    }

    @PostMapping("/books/update/{id}")
    public String updateBook(@PathVariable("id") long id, @ModelAttribute("book") @NonNull Book book) {
        book.setId(id);
        if (book.getAuthor() != null && book.getAuthor().getId() != null) {
            Author author = authorService.getAuthorById(book.getAuthor().getId());
            book.setAuthor(author);
        }
        bookRepository.save(book);
        return "redirect:/books";
    }
}
