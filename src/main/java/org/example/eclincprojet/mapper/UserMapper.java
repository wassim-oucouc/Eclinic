package org.example.eclincprojet.mapper;

import org.example.eclincprojet.dto.request.UserDTO;
import org.example.eclincprojet.dto.response.UserDtoResponse;
import org.example.eclincprojet.entity.Users;

public class UserMapper {



    public static Users toEntity(UserDTO userDTO)
    {
        try
        {
            Users users = new Users();
            users.setId(userDTO.getId());
            users.setPrenom(userDTO.getPrenom());
            users.setNom(userDTO.getNom());
            users.setEmail(userDTO.getEmail());
            users.setPassword(userDTO.getPassword());
            users.setRole(userDTO.getRole());
            users.setCreated_at(userDTO.getCreated_at());
            users.setUpdated_at(userDTO.getUpdated_at());

            return users;
        }
        catch (RuntimeException e)
        {
            throw new RuntimeException(e.getMessage());
        }
    }

    public static UserDtoResponse dtoResponse(Users users)
    {
        if(users == null)
        {
            return null;
        }

        UserDtoResponse userDtoResponse = new UserDtoResponse();
        userDtoResponse.setId(users.getId());
        userDtoResponse.setPrenom(users.getPrenom());
        userDtoResponse.setNom(users.getNom());
        userDtoResponse.setEmail(users.getEmail());
        userDtoResponse.setRole(users.getRole());
        userDtoResponse.setCreated_at(users.getCreated_at());
        userDtoResponse.setUpdated_at(users.getUpdated_at());

        return userDtoResponse;
    }
}
