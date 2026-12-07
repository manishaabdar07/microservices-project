package com.user.service.service;

import com.user.service.dto.InvoiceDTO;
import com.user.service.dto.UserInfo;
import com.user.service.entities.UserE;
import com.user.service.exception.UserException;
import com.user.service.repos.UserRepository;
import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.util.Collections;
import java.util.List;

@Slf4j
@AllArgsConstructor
@Service
public class UserService {
    private final InvoiceService invoiceService;
    private final UserRepository userRepository;
    public List<UserInfo> getUsers(List<String> ids){

        if(CollectionUtils.isEmpty(ids)){
            throw new UserException("Bad request",List.of("user id are missing in request"), HttpStatus.BAD_REQUEST);
        }
        List<UserE> userEList = userRepository.findAllById(ids);

        log.info("Found {} users for {} requested ids", userEList.size(), ids.size());

        return userEList.stream().map(this::getUserInfo).toList();
    }

    private UserInfo getUserInfo(UserE user){
        List<InvoiceDTO> invoiceDTO = invoiceService.callInvoiceServiceAndGetInvoiceDTOList(user.getId());
        UserInfo userInfo = new UserInfo();
        userInfo.setUserId(user.getId());
        userInfo.setName(user.getName());
        userInfo.setAge(user.getAge());
        userInfo.setGender(user.getGender());
        userInfo.setCreatedTime(user.getCreatedTime());
        userInfo.setUpdatedTime(user.getUpdatedTime());
        userInfo.setInvoiceDTOList(invoiceDTO);
        return userInfo;
    }

}
