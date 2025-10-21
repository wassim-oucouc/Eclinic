package org.example.eclincprojet.service;

import org.example.eclincprojet.dto.request.UserDTO;
import org.example.eclincprojet.dto.response.UserDtoResponse;
import org.example.eclincprojet.entity.Users;
import org.example.eclincprojet.mapper.UserMapper;
import org.example.eclincprojet.repository.UserRepository;
import org.example.eclincprojet.repository.impl.UserRepositoryImpl;

import java.util.List;
import java.util.stream.Collectors;

public class UserService {

    private final UserRepository userRepository;

    public UserService() {
        this.userRepository = new UserRepositoryImpl();
    }

    public UserDtoResponse createUser(UserDTO userDTO) {
        Users user = userRepository.createUser(userDTO);
        return UserMapper.dtoResponse(user);
    }

    public UserDtoResponse updateUser(UserDTO userDTO) {
        Users updatedUser = userRepository.updateUser(userDTO);
        return UserMapper.dtoResponse(updatedUser);
    }

    public void deleteUser(int id) {
        userRepository.deleteUser(id);
    }

    public UserDtoResponse findUserById(int id) {
        Users user = userRepository.findUserById(id);
        return UserMapper.dtoResponse(user);
    }

    public Users findUserEntityById(int id)
    {
        return userRepository.findUserById(id);
    }

    public List<UserDtoResponse> findAllUsers() {
        return userRepository.findAllUsers()
                .stream()
                .map(UserMapper::dtoResponse)
                .collect(Collectors.toList());
    }
}
