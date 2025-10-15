package org.example.eclincprojet.repository;

import org.example.eclincprojet.dto.request.UserDTO;
import org.example.eclincprojet.entity.Users;

import java.util.List;

public interface UserRepository {

    public Users createUser(UserDTO userDTO);
    public Users updateUser(UserDTO userDTO);
    public void deleteUser(int id);
    public Users findUserById(int id);
    public List<Users> findAllUsers();
    public List<Users> findAllStaff();
}
