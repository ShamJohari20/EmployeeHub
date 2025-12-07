package com.nit.sj.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nit.sj.entity.EmployeeEntity;

public interface IEmployeeRepository extends JpaRepository<EmployeeEntity, Integer> {

}
