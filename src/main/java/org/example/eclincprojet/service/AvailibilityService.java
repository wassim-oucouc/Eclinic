package org.example.eclincprojet.service;

import org.example.eclincprojet.dto.request.AvailibilityDTO;
import org.example.eclincprojet.dto.response.AvailibilityDtoResponse;
import org.example.eclincprojet.entity.Availibility;
import org.example.eclincprojet.mapper.AvailibilityMapper;
import org.example.eclincprojet.repository.AvailibilityRepository;
import org.example.eclincprojet.repository.impl.AvailibilityRepositoryImpl;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class AvailibilityService {

    private final AvailibilityRepository availibilityRepository;

    public AvailibilityService() {
        this.availibilityRepository = new AvailibilityRepositoryImpl();
    }

    public Availibility findAvailibilityById(int id)
    {
        return this.availibilityRepository.findAvailibilityById(id);
    }

    public AvailibilityDtoResponse createAvailibility(AvailibilityDTO dto) {
        Availibility availibility = AvailibilityMapper.toEntity(dto);
        Availibility created = availibilityRepository.createAvailibility(availibility);
        return AvailibilityMapper.toDTOResponse(created);
    }

    public AvailibilityDtoResponse updateAvailibility(AvailibilityDTO dto) {
        Availibility availibility = AvailibilityMapper.toEntity(dto);
        Availibility updated = availibilityRepository.updateAvailibility(availibility);
        return AvailibilityMapper.toDTOResponse(updated);
    }

    public void deleteAvailibility(int id) {
        availibilityRepository.deleteAvailibility(id);
    }

public List<Availibility> getAvailableDaysByIdDoctor(int id)
{
    return this.availibilityRepository.getAvailableDaysByDoctorId(id);
}

    public List<AvailibilityDtoResponse> getAllAvailibilities() {
        return availibilityRepository.getAllAvailibilities()
                .stream()
                .map(AvailibilityMapper::toDTOResponse)
                .collect(Collectors.toList());
    }
    public List<Availibility> getAvailabilityByDoctorAndDay(int doctorId, String jour)
    {
        return this.availibilityRepository.getAvailabilityByDoctorAndDay(doctorId,jour);
    }
}
