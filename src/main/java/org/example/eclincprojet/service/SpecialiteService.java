package org.example.eclincprojet.service;

import org.example.eclincprojet.dto.request.SpécialitéDTO;
import org.example.eclincprojet.dto.response.SpécialitéDtoResponse;
import org.example.eclincprojet.entity.Specialite;
import org.example.eclincprojet.mapper.SpécialitéMapper;
import org.example.eclincprojet.repository.SpecialiteRepository;
import org.example.eclincprojet.repository.impl.SpecialiteRepositoryImpl;

import java.util.List;

public class SpecialiteService {


    private SpecialiteRepository specialiteRepository;


    public SpecialiteService()
    {
        this.specialiteRepository = new SpecialiteRepositoryImpl();
    }

    public SpécialitéDtoResponse createSpecialite(SpécialitéDTO spécialitéDTO)
    {
        Specialite specialite = SpécialitéMapper.toEntity(spécialitéDTO);
        Specialite specialiteCreated = this.specialiteRepository.createSpecialite(specialite);
        return SpécialitéMapper.dtoResponse(specialiteCreated);
    }

    public SpécialitéDtoResponse updateSpecialite(SpécialitéDTO spécialitéDTO)
    {
        Specialite specialite = SpécialitéMapper.toEntity(spécialitéDTO);
        Specialite specialiteUpdated = this.specialiteRepository.updateSpecialite(specialite);
        return SpécialitéMapper.dtoResponse(specialiteUpdated);
    }

    public SpécialitéDtoResponse findSpecialiteById(int id)
    {
       Specialite specialiteFound =  this.specialiteRepository.findSpecialiteById(id);
       return SpécialitéMapper.dtoResponse(specialiteFound);
    }
    public void deletespecialite(int id)
    {
        this.specialiteRepository.deleteSpecialite(id);
    }

    public List<SpécialitéDtoResponse> getAllSpecialities()
    {
        List<Specialite> specialites =  this.specialiteRepository.findAllSpecialities();
        return specialites.stream().map(SpécialitéMapper::dtoResponse).toList();
    }

}
