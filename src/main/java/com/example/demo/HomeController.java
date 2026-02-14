package com.example.demo;

import com.example.demo.model.Book;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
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
            HttpSession session) {

        session.setAttribute("userId", userId);
        session.setAttribute("role", role);

        return "redirect:/home";
    }

    @GetMapping("/home")
    public String homePage(HttpSession session, Model model) {

        String userId = (String) session.getAttribute("userId");
        String role = (String) session.getAttribute("role");

        if (userId == null || role == null) {
            return "redirect:/";
        }

        List<Book> books = new ArrayList<>();

        books.add(new Book(
                "Harry Potter and the Philosopher's Stone",
                1000, 10, "book1.jpg", 4.6));

        books.add(new Book(
                "Harry Potter and the Chamber of Secrets",
                1000, 15, "book2.jpg", 4.5));

        books.add(new Book(
                "Harry Potter and the Prisoner of Azkaban",
                1000, 20, "book3.jpg", 4.8));

        books.add(new Book(
                "Harry Potter and the Goblet of Fire",
                1000, 25, "book4.jpg", 4.7));

        books.add(new Book(
                "Harry Potter and the Order of the Phoenix",
                1000, 30, "book5.jpg", 4.4));

        books.add(new Book(
                "Harry Potter and the Half-Blood Prince",
                1000, 35, "book6.jpg", 4.3));

        books.add(new Book(
                "Harry Potter and the Deathly Hallows",
                1000, 40, "book7.jpg", 4.9));

        model.addAttribute("userId", userId);
        model.addAttribute("role", role);
        model.addAttribute("books", books);

        return "home";
    }
}
