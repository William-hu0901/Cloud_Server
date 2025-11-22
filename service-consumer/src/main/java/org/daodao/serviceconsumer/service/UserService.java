package org.daodao.serviceconsumer.service;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.Map;

@FeignClient(name = "service-provider")
public interface UserService {

    @GetMapping("/users/{id}")
    Map<String, Object> getUser(@PathVariable("id") String id);

    @GetMapping("/users/")
    Map<String, Object> getAllUsers();
}