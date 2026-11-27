package vn.iotstar.shopping.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import vn.iotstar.shopping.entity.Category;
import vn.iotstar.shopping.entity.User;
import vn.iotstar.shopping.repository.CategoryRepository;
import vn.iotstar.shopping.repository.UserRepository;

@Component
public class DataSeeder implements CommandLineRunner {
    private final UserRepository userRepository;
    private final CategoryRepository categoryRepository;
    private final PasswordEncoder passwordEncoder;

    public DataSeeder(UserRepository userRepository, CategoryRepository categoryRepository,
                      PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.categoryRepository = categoryRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) {
        if (!userRepository.existsByUsername("admin")) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setPassword(passwordEncoder.encode("123456"));
            admin.setFullname("Quản trị viên");
            admin.setEmail("admin@gmail.com");
            admin.setPhone("0900000000");
            admin.setRole("ADMIN");
            admin.setActive(true);
            userRepository.save(admin);
        }

        if (categoryRepository.count() == 0) {
            String[] names = { "Điện thoại", "Laptop", "Máy tính bảng", "Phụ kiện",
                               "Đồng hồ", "Tai nghe", "Máy ảnh", "Tivi" };
            for (String n : names) {
                Category c = new Category();
                c.setName(n);
                c.setStatus(1);
                categoryRepository.save(c);
            }
        }
        
        if (userRepository.count() < 5) {
            for (int i = 1; i <= 10; i++) {
                String username = String.format("user%02d", i);
                if (userRepository.existsByUsername(username)) {
                    continue;
                }
                User u = new User();
                u.setUsername(username);
                u.setPassword(passwordEncoder.encode("123456"));
                u.setFullname("Người dùng " + i);
                u.setEmail(username + "@gmail.com");
                u.setPhone(String.format("09000000%02d", i));
                u.setRole("USER");
                u.setActive(true);
                userRepository.save(u);
            }
        }
    }
}