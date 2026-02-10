package com.example.demo;

import com.example.demo.model.Book;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Controller
public class HomeController {

    @GetMapping("/")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String handleLogin(
            @RequestParam String userId,
            @RequestParam String role,
            Model model) {

        List<Book> books = new ArrayList<>();

        books.add(new Book(
                "Harry Potter and the Philosopher's Stone",
                499, 10, "book1.jpg"));

        books.add(new Book(
                "Harry Potter and the Chamber of Secrets",
                520, 15, "book2.jpg"));

        books.add(new Book(
                "Harry Potter and the Prisoner of Azkaban",
                550, 20, "book3.jpg"));

        books.add(new Book(
                "Harry Potter and the Goblet of Fire",
                600, 25, "book4.jpg"));

        books.add(new Book(
                "Harry Potter and the Order of the Phoenix",
                650, 30, "book5.jpg"));

        books.add(new Book(
                "Harry Potter and the Half-Blood Prince",
                700, 35, "book6.jpg"));

        books.add(new Book(
                "Harry Potter and the Deathly Hallows",
                750, 40, "book7.jpg"));

        model.addAttribute("userId", userId);
        model.addAttribute("role", role);
        model.addAttribute("books", books);

        return "home";
    }
}
