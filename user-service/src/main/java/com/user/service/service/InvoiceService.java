package com.user.service.service;

import com.user.service.client.InvoiceServiceFeignClient;
import com.user.service.dto.InvoiceDTO;
import com.user.service.exception.InvoiceException;
import com.user.service.exception.UserException;
import feign.FeignException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.retry.support.RetryTemplate;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;

@Slf4j
@RequiredArgsConstructor
@Service
public class InvoiceService {

    private final InvoiceServiceFeignClient invoiceServiceFeignClient;

    private final RetryTemplate retryTemplate;

    //@Retryable(retryFor = {Exception.class}, maxAttempts = 3, backoff = @Backoff(delay = 3000))
    public List<InvoiceDTO> callInvoiceServiceAndGetInvoiceDTOList(String userId){
        AtomicReference<List<InvoiceDTO>> invoices = new AtomicReference<>(new ArrayList<>());
        log.info("Calling invoice-service for user id: {}", userId);
        try {
            retryTemplate.execute(arg -> {
                invoices.set(invoiceServiceFeignClient.getInvoices(userId));
                return invoices;
            });

        } catch (InvoiceException invoiceException){
            log.error("invoice-service call failed for user id: {}", userId, invoiceException);
            throw invoiceException;
        } catch (FeignException.ServiceUnavailable serviceUnavailable){
            log.error("invoice-service unavailable for user id: {}", userId, serviceUnavailable);
            throw new UserException("DownStream service unavailable", List.of("invoice Service is down"), HttpStatus.INTERNAL_SERVER_ERROR);
        } catch (Exception exception){
            log.error("Unexpected error calling invoice-service for user id: {}", userId, exception);
            throw new UserException("Internal Server error", List.of("Something is wrong at backend side"), HttpStatus.INTERNAL_SERVER_ERROR);
        }
        log.info("Received {} invoices for user id: {}", invoices.get() == null ? 0 : invoices.get().size(), userId);
        return invoices.get();
    }
}
