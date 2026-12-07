package com.invoice.service.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@Slf4j
@ControllerAdvice
public class ExceptionController {

    @ExceptionHandler(InvoiceException.class)
    public ResponseEntity<InvoiceError> handleInvoiceException(InvoiceException invoiceException){
        log.error("Invoice request failed: status={}, message={}, details={}", invoiceException.getHttpStatus(), invoiceException.getErrorMsg(), invoiceException.getErrorDetails(), invoiceException);
        InvoiceError invoiceError = new InvoiceError(invoiceException.getErrorMsg(), invoiceException.getErrorDetails());
        return ResponseEntity.status(invoiceException.getHttpStatus().value()).body(invoiceError);
    }
}
