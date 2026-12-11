package com.edudrive.users.domain.port;

import com.edudrive.users.domain.model.StudentSummary;
import java.util.Optional;

/** Port public M1 : identité et statut des élèves et des moniteurs. */
public interface StudentAccess {

    Optional<StudentSummary> findStudent(long studentId);

    boolean isActiveStudent(long studentId);

    Optional<Long> findReferentInstructor(long studentId);

    boolean isActiveInstructor(long userId);

    boolean canTeachCategory(long instructorId, String licenseCategoryCode);
}