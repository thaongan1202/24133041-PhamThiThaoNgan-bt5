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

import vn.iotstar.shopping.entity.Category;
import vn.iotstar.shopping.service.CategoryService;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {
    private final CategoryService categoryService;

    public AdminCategoryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    // Danh sách + tìm kiếm + phân trang
    @GetMapping({ "", "/searchpaginated" })
    public String search(Model model,
                         @RequestParam(name = "name", required = false) String name,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {

        int currentPage = Math.max(1, page.orElse(1));
        int pageSize = size.orElse(3);

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("name"));
        Page<Category> resultPage;

        if (StringUtils.hasText(name)) {
            resultPage = categoryService.findByNameContaining(name.trim(), pageable);
            model.addAttribute("name", name.trim());
        } else {
            resultPage = categoryService.findAll(pageable);
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end).boxed().collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }
        model.addAttribute("categoryPage", resultPage);
        return "admin/category/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        Category category = new Category();
        category.setStatus(1);
        model.addAttribute("category", category);
        model.addAttribute("isEdit", false);
        return "admin/category/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model, RedirectAttributes ra) {
        Optional<Category> opt = categoryService.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("message", "Danh mục không tồn tại");
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", opt.get());
        model.addAttribute("isEdit", true);
        return "admin/category/form";
    }

    // Thêm mới (id rỗng) hoặc cập nhật (có id)
    @PostMapping("/save")
    public String save(@RequestParam(name = "id", required = false) Long id,
                       @RequestParam("name") String name,
                       @RequestParam(name = "images", required = false, defaultValue = "") String images,
                       @RequestParam(name = "status", defaultValue = "1") int status,
                       Model model, RedirectAttributes ra) {
        name = name.trim();
        images = images.trim();

        String error = null;
        if (name.isEmpty() || name.length() > 255) {
            error = "Tên danh mục không được để trống và tối đa 255 ký tự";
        } else if (images.length() > 500) {
            error = "Link ảnh tối đa 500 ký tự";
        } else if (!images.isEmpty() && !images.matches("^https?://.+")) {
            error = "Link ảnh phải bắt đầu bằng http:// hoặc https://";
        } else if (status != 0 && status != 1) {
            error = "Trạng thái không hợp lệ";
        }

        Category category = new Category();
        category.setId(id);
        category.setName(name);
        category.setImages(images);
        category.setStatus(status);

        if (error != null) {
            model.addAttribute("alert", error);
            model.addAttribute("category", category);
            model.addAttribute("isEdit", id != null);
            return "admin/category/form";
        }

        categoryService.save(category);
        ra.addFlashAttribute("message", id == null ? "Đã thêm danh mục" : "Đã cập nhật danh mục");
        return "redirect:/admin/categories";
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, RedirectAttributes ra) {
        categoryService.deleteById(id);
        ra.addFlashAttribute("message", "Đã xóa danh mục");
        return "redirect:/admin/categories";
    }
}