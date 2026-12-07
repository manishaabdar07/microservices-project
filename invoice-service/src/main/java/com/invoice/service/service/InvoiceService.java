package com.invoice.service.service;

import ch.qos.logback.core.util.StringUtil;
import com.invoice.service.dto.InvoiceDTO;
import com.invoice.service.entities.Invoice;
import com.invoice.service.exception.InvoiceException;
import com.invoice.service.repos.InvoiceRepository;
import io.micrometer.common.util.StringUtils;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class InvoiceService {
    private static final Logger log = LoggerFactory.getLogger(InvoiceService.class);

    private final InvoiceRepository invoiceRepository;

    public List<InvoiceDTO> getInvoiceList(String userId){
        if(StringUtils.isEmpty(userId)){
            throw new InvoiceException(HttpStatus.BAD_REQUEST,"Bad Request", List.of("User id is missing in request"));
        }
        log.info("Calling database with user id: {}", userId);
        List<Invoice> invoices = invoiceRepository.findAllByUserId(userId);
        log.info("Returning {} invoices for user id: {}", invoices.size(), userId);
        return invoices.stream().map(this::populateInvoiceDTO).toList();
    }

    private InvoiceDTO populateInvoiceDTO(Invoice invoice){
        InvoiceDTO dto = new InvoiceDTO();
        dto.setInvoiceId(invoice.getInvoiceId());
        dto.setInvoiceNumber(invoice.getInvoiceNumber());
        dto.setProductIds(invoice.getProductIds());
        dto.setUpdatedTime(invoice.getUpdatedTime().toString());
        return dto;
    }
}
