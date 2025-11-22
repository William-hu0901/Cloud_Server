package org.daodao.serviceconsumer.controller;

import org.daodao.serviceconsumer.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/consumer/users")
public class UserController {

    @Autowired
    private UserService userService;

    @GetMapping("/{id}")
    public Map<String, Object> getUser(@PathVariable String id) {
        Map<String, Object> user = userService.getUser(id);
        user.put("from", "service-consumer");
        return user;
    }

    @GetMapping("/")
    public Map<String, Object> getAllUsers() {
        Map<String, Object> users = userService.getAllUsers();
        users.put("from", "service-consumer");
        return users;
    }
}