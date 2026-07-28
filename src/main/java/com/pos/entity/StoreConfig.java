package com.pos.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "store_config")
public class StoreConfig {
    @Id
    private Long id = 1L; // Only one row

    // 1. Thông tin cửa hàng
    @Column(name = "store_name")
    private String storeName;

    @Column(name = "address")
    private String address;

    @Column(name = "phone")
    private String phone;

    @Column(name = "tax_code")
    private String taxCode;

    @Column(name = "logo_url")
    private String logoUrl;

    // 2. Ngân hàng / VietQR
    @Column(name = "bank_name")
    private String bankName;

    @Column(name = "bank_bin")
    private String bankBin;

    @Column(name = "bank_account")
    private String bankAccount;

    @Column(name = "bank_account_name")
    private String bankAccountName;

    @Column(name = "bank_transfer_prefix")
    private String bankTransferPrefix;

    // 3. Mạng xã hội
    @Column(name = "facebook_url")
    private String facebookUrl;

    @Column(name = "instagram_url")
    private String instagramUrl;

    @Column(name = "zalo_url")
    private String zaloUrl;

    public StoreConfig() {
    }

    // Default configuration
    public static StoreConfig getDefault() {
        StoreConfig config = new StoreConfig();
        config.setStoreName("TEA STORE");
        config.setAddress("Số 1 Đại Cồ Việt, Hai Bà Trưng, HN");
        config.setPhone("1900 1234");
        config.setTaxCode("");
        config.setLogoUrl("");
        config.setBankName("MB Bank");
        config.setBankBin("970422");
        config.setBankAccount("");
        config.setBankAccountName("");
        config.setBankTransferPrefix("POS");
        return config;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getStoreName() { return storeName; }
    public void setStoreName(String storeName) { this.storeName = storeName; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getTaxCode() { return taxCode; }
    public void setTaxCode(String taxCode) { this.taxCode = taxCode; }

    public String getLogoUrl() { return logoUrl; }
    public void setLogoUrl(String logoUrl) { this.logoUrl = logoUrl; }

    public String getBankName() { return bankName; }
    public void setBankName(String bankName) { this.bankName = bankName; }

    public String getBankBin() { return bankBin; }
    public void setBankBin(String bankBin) { this.bankBin = bankBin; }

    public String getBankAccount() { return bankAccount; }
    public void setBankAccount(String bankAccount) { this.bankAccount = bankAccount; }

    public String getBankAccountName() { return bankAccountName; }
    public void setBankAccountName(String bankAccountName) { this.bankAccountName = bankAccountName; }

    public String getBankTransferPrefix() { return bankTransferPrefix; }
    public void setBankTransferPrefix(String bankTransferPrefix) { this.bankTransferPrefix = bankTransferPrefix; }

    public String getFacebookUrl() { return facebookUrl; }
    public void setFacebookUrl(String facebookUrl) { this.facebookUrl = facebookUrl; }

    public String getInstagramUrl() { return instagramUrl; }
    public void setInstagramUrl(String instagramUrl) { this.instagramUrl = instagramUrl; }

    public String getZaloUrl() { return zaloUrl; }
    public void setZaloUrl(String zaloUrl) { this.zaloUrl = zaloUrl; }
}
