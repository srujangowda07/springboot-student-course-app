package com.srujan.studentcourse;

import com.srujan.studentcourse.entity.Student;
import com.srujan.studentcourse.repository.StudentRepository;
import com.srujan.studentcourse.service.StudentService;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import static org.mockito.Mockito.*;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class StudentServiceTest {

    @Mock
    private StudentRepository repository;

    @InjectMocks
    private StudentService service;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testSaveStudent() {
        Student student = new Student();
        student.setName("Test Student");

        when(repository.save(student)).thenReturn(student);

        Student saved = service.saveStudent(student);

        assertEquals("Test Student", saved.getName());
    }
}