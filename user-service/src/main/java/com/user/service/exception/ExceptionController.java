package com.user.service.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@Slf4j
@ControllerAdvice
public class ExceptionController {

    @ExceptionHandler(UserException.class)
    public ResponseEntity<UserError> handleException(UserException userException) {

        log.error("User request failed: status={}, message={}, details={}", userException.getHttpStatus(), userException.getMessage(), userException.getErrorDetails(), userException);
        UserError userError = new UserError(userException.getMessage(), userException.getErrorDetails());
        return ResponseEntity.status(userException.getHttpStatus().value()).body(userError);
    }

}