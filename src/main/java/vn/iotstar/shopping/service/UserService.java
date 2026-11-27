package vn.iotstar.shopping.service;

import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import vn.iotstar.shopping.entity.User;
import vn.iotstar.shopping.repository.UserRepository;

@Service
public class UserService {
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public UserService(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // ===== Đăng ký / đăng nhập =====
    public boolean existsByUsername(String username) {
        return userRepository.existsByUsername(username);
    }

    public boolean existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }

    public User register(String username, String password, String fullname, String email, String phone) {
        return adminCreate(username, password, fullname, email, phone, "USER", true);
    }

    public Optional<User> login(String username, String password) {
        return userRepository.findByUsername(username)
                .filter(User::isActive)
                .filter(u -> passwordEncoder.matches(password, u.getPassword()));
    }

    // ===== Quản trị người dùng =====
    public Page<User> search(String keyword, Pageable pageable) {
        if (keyword == null || keyword.isBlank()) {
            return userRepository.findAll(pageable);
        }
        String k = keyword.trim();
        return userRepository
                .findByUsernameContainingIgnoreCaseOrFullnameContainingIgnoreCaseOrEmailContainingIgnoreCase(
                        k, k, k, pageable);
    }

    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    public Optional<User> findByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    public User adminCreate(String username, String password, String fullname, String email,
                            String phone, String role, boolean active) {
        User user = new User();
        user.setUsername(username);
        user.setPassword(passwordEncoder.encode(password));
        user.setFullname(fullname);
        user.setEmail(email);
        user.setPhone(phone);
        user.setRole(role);
        user.setActive(active);
        return userRepository.save(user);
    }

    public User adminUpdate(User user, String fullname, String email, String phone,
                            String role, boolean active, String newPassword) {
        user.setFullname(fullname);
        user.setEmail(email);
        user.setPhone(phone);
        user.setRole(role);
        user.setActive(active);
        if (newPassword != null && !newPassword.isBlank()) {
            user.setPassword(passwordEncoder.encode(newPassword));
        }
        return userRepository.save(user);
    }

    public void deleteById(Long id) {
        userRepository.deleteById(id);
    }
}