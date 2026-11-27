package vn.iotstar.shopping.controller;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import vn.iotstar.shopping.entity.User;
import vn.iotstar.shopping.service.UserService;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {
    private static final String EMAIL_REGEX = "^[\\w.+-]+@[\\w-]+(\\.[\\w-]+)+$";

    private final UserService userService;

    public AdminUserController(UserService userService) {
        this.userService = userService;
    }

    // Danh sách + tìm kiếm + phân trang
    @GetMapping({ "", "/searchpaginated" })
    public String search(Model model,
                         @RequestParam(name = "keyword", required = false) String keyword,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {

        int currentPage = Math.max(1, page.orElse(1));
        int pageSize = Math.max(1, size.orElse(5));

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("username"));
        Page<User> resultPage = userService.search(keyword, pageable);

        if (StringUtils.hasText(keyword)) {
            model.addAttribute("keyword", keyword.trim());
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end).boxed().collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }
        model.addAttribute("userPage", resultPage);
        return "admin/user/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        User user = new User();
        user.setRole("USER");
        user.setActive(true);
        model.addAttribute("user", user);
        model.addAttribute("isEdit", false);
        return "admin/user/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model, RedirectAttributes ra) {
        Optional<User> opt = userService.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("warning", "Người dùng không tồn tại");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", opt.get());
        model.addAttribute("isEdit", true);
        return "admin/user/form";
    }

    // Thêm mới (id rỗng) hoặc cập nhật (có id)
    @PostMapping("/save")
    public String save(@RequestParam(name = "id", required = false) Long id,
                       @RequestParam(name = "username", required = false, defaultValue = "") String username,
                       @RequestParam("fullname") String fullname,
                       @RequestParam("email") String email,
                       @RequestParam("phone") String phone,
                       @RequestParam(name = "password", required = false, defaultValue = "") String password,
                       @RequestParam(name = "role", defaultValue = "USER") String role,
                       @RequestParam(name = "active", defaultValue = "1") int active,
                       HttpSession session, Model model, RedirectAttributes ra) {

        boolean isEdit = id != null;
        username = username.trim();
        fullname = fullname.trim();
        email = email.trim();
        phone = phone.trim();

        User current = (User) session.getAttribute("account");
        User existing = isEdit ? userService.findById(id).orElse(null) : null;
        if (isEdit && existing == null) {
            ra.addFlashAttribute("warning", "Người dùng không tồn tại");
            return "redirect:/admin/users";
        }

        String error = null;
        if (!isEdit && !username.matches("[A-Za-z0-9_]{4,30}")) {
            error = "Tài khoản 4-30 ký tự, chỉ gồm chữ, số và dấu gạch dưới";
        } else if (!isEdit && userService.existsByUsername(username)) {
            error = "Tài khoản đã tồn tại";
        } else if (fullname.length() < 2 || fullname.length() > 100) {
            error = "Họ tên từ 2 đến 100 ký tự";
        } else if (!email.matches(EMAIL_REGEX)) {
            error = "Email không hợp lệ";
        } else if (emailUsedByOther(email, id)) {
            error = "Email đã được người dùng khác sử dụng";
        } else if (!phone.matches("0\\d{9}")) {
            error = "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng 0";
        } else if (!"USER".equals(role) && !"ADMIN".equals(role)) {
            error = "Vai trò không hợp lệ";
        } else if (active != 0 && active != 1) {
            error = "Trạng thái không hợp lệ";
        } else if (!isEdit && (password.length() < 6 || password.length() > 50)) {
            error = "Mật khẩu từ 6 đến 50 ký tự";
        } else if (isEdit && !password.isEmpty() && (password.length() < 6 || password.length() > 50)) {
            error = "Mật khẩu mới từ 6 đến 50 ký tự";
        } else if (isEdit && current != null && current.getId().equals(id)
                && (!"ADMIN".equals(role) || active != 1)) {
            error = "Bạn không thể tự hạ quyền hoặc khóa chính tài khoản của mình";
        }

        if (error != null) {
            User form = new User();
            form.setId(id);
            form.setUsername(isEdit ? existing.getUsername() : username);
            form.setFullname(fullname);
            form.setEmail(email);
            form.setPhone(phone);
            form.setRole(role);
            form.setActive(active == 1);
            model.addAttribute("alert", error);
            model.addAttribute("user", form);
            model.addAttribute("isEdit", isEdit);
            return "admin/user/form";
        }

        if (isEdit) {
            User saved = userService.adminUpdate(existing, fullname, email, phone, role, active == 1, password);
            if (current != null && current.getId().equals(saved.getId())) {
                session.setAttribute("account", saved);
            }
            ra.addFlashAttribute("message", "Đã cập nhật người dùng");
        } else {
            userService.adminCreate(username, password, fullname, email, phone, role, active == 1);
            ra.addFlashAttribute("message", "Đã thêm người dùng");
        }
        return "redirect:/admin/users";
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, HttpSession session, RedirectAttributes ra) {
        User current = (User) session.getAttribute("account");
        if (current != null && current.getId().equals(id)) {
            ra.addFlashAttribute("warning", "Không thể xóa tài khoản đang đăng nhập");
        } else {
            userService.deleteById(id);
            ra.addFlashAttribute("message", "Đã xóa người dùng");
        }
        return "redirect:/admin/users";
    }

    private boolean emailUsedByOther(String email, Long id) {
        return userService.findByEmail(email)
                .map(u -> id == null || !u.getId().equals(id))
                .orElse(false);
    }
}