package vn.iotstar.shopping.controller;

import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import vn.iotstar.shopping.entity.User;
import vn.iotstar.shopping.service.UserService;

@Controller
public class AuthController {
    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/register")
    public String registerForm() {
        return "auth/register";
    }

    @PostMapping("/register")
    public String register(@RequestParam("username") String username,
                           @RequestParam("fullname") String fullname,
                           @RequestParam("email") String email,
                           @RequestParam("phone") String phone,
                           @RequestParam("password") String password,
                           @RequestParam("repassword") String repassword,
                           Model model) {
        username = username.trim();
        fullname = fullname.trim();
        email = email.trim();
        phone = phone.trim();

        String error = null;
        if (!username.matches("[A-Za-z0-9_]{4,30}")) {
            error = "Tài khoản 4-30 ký tự, chỉ gồm chữ, số và dấu gạch dưới";
        } else if (fullname.length() < 2 || fullname.length() > 100) {
            error = "Họ tên từ 2 đến 100 ký tự";
        } else if (!email.matches("^[\\w.+-]+@[\\w-]+(\\.[\\w-]+)+$")) {
            error = "Email không hợp lệ";
        } else if (!phone.matches("0\\d{9}")) {
            error = "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng 0";
        } else if (password.length() < 6 || password.length() > 50) {
            error = "Mật khẩu từ 6 đến 50 ký tự";
        } else if (!password.equals(repassword)) {
            error = "Mật khẩu nhập lại không khớp";
        } else if (userService.existsByUsername(username)) {
            error = "Tài khoản đã tồn tại";
        } else if (userService.existsByEmail(email)) {
            error = "Email đã được sử dụng";
        }

        if (error != null) {
            model.addAttribute("alert", error);
            return "auth/register";
        }
        userService.register(username, password, fullname, email, phone);
        return "redirect:/login?registered";
    }

    @GetMapping("/login")
    public String loginForm() {
        return "auth/login";
    }

    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                        @RequestParam("password") String password,
                        HttpSession session, Model model) {
        Optional<User> user = userService.login(username.trim(), password);
        if (user.isEmpty()) {
            model.addAttribute("alert", "Sai tài khoản hoặc mật khẩu");
            return "auth/login";
        }
       
        User account = user.get();
        session.setAttribute("account", account);
        if ("ADMIN".equals(account.getRole())) {
            return "redirect:/admin/categories";
        }
        return "redirect:/";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?logout";
    }
}
