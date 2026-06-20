package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Person;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PersonRepository extends JpaRepository<Person, Integer> {
    Optional<Person> findByName(String name);
}
