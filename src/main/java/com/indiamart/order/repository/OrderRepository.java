package com.indiamart.order.repository;

import org.springframework.data.repository.CrudRepository;

import com.indiamart.order.entity.OrderEntity;

public interface OrderRepository extends CrudRepository<OrderEntity, Long>{

}
