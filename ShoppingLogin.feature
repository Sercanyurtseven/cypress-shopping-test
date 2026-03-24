@amazon @alisveris @regression
Feature: Amazon Urun Arama ve Satin Alma Sureci

  Background:
    Given Kullanici "https://www.amazon.com.tr" adresine gider

 @tc1 @login @smoke @regression
Scenario: TC01 Gecerli kullanici bilgileri ile login olabilme
    Given Kullanici urle gider
    When Kullanici email alanina "user888@gmail.com" mailini girer
    When Kullanici password alanina "1234567890" sifresini girer
    And Kullanici Login butonuna tiklar
    Then Kullanici basarili sekilde login oldugunu dogrular

@tc2 @amazon @parametrized
Scenario: TC02 Favori magazadan urun arama ve sepete ekleme
    When Kullanici arama kutusuna "Laptop" yazar
    And Kullanici arama butonuna tiklar
    And Kullanici listedeki ilk urune tiklar
    And Kullanici "Sepete Ekle" butonuna tiklar
    Then Kullanici "Sepetinizde" mesajini dogrular

@tc3 @satin_alma
Scenario: TC03 Satin alma surecini tamamla ve dogrula
    When Kullanici sepet sayfasina gider
    And Kullanici "Alisverisi Tamamla" butonuna tiklar
    And Kullanici teslimat adresi ve odeme yontemi secer
    And Kullanici "Siparisi Onayla" butonuna tiklar
    Then Kullanici "Siparisiniz basariyla alindi" mesajini gormelidir