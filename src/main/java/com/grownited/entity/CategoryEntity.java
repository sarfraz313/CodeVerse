package com.grownited.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "categories")
public class CategoryEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer categoryId;

    // NOT NULL + UNIQUE at DB level
    @Column(nullable = false, unique = true)
    private String categoryName;

    @Column(nullable = false)
    private Boolean active;

    public Integer getCategoryId()              { return categoryId; }
    public void    setCategoryId(Integer v)     { this.categoryId = v; }

    public String  getCategoryName()            { return categoryName; }
    public void    setCategoryName(String v)    { this.categoryName = v; }

    public Boolean getActive()                  { return active; }
    public void    setActive(Boolean v)         { this.active = v; }
}
