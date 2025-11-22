package org.daodao.serviceconsumer.controller;

import org.daodao.serviceconsumer.controller.UserController;
import org.daodao.serviceconsumer.service.UserService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.test.web.servlet.MockMvc;

import java.util.HashMap;
import java.util.Map;

import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@WebMvcTest(UserController.class)
class UserControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockBean
    private UserService userService;

    @Test
    void getUserById() throws Exception {
        Map<String, Object> user = new HashMap<>();
        user.put("id", "1");
        user.put("name", "User 1");
        user.put("email", "user1@example.com");

        when(userService.getUser("1")).thenReturn(user);

        mockMvc.perform(get("/consumer/users/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value("1"))
                .andExpect(jsonPath("$.name").value("User 1"))
                .andExpect(jsonPath("$.from").value("service-consumer"));
    }

    @Test
    void getAllUsers() throws Exception {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "All users from service provider running on port: 8081");
        response.put("users", new String[]{"1", "2", "3"});

        when(userService.getAllUsers()).thenReturn(response);

        mockMvc.perform(get("/consumer/users/"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.from").value("service-consumer"));
    }
}