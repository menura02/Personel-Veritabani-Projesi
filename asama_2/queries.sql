-- SORGU 1: Personel Detay ve Organizasyon Sorgusu
-- Sistemdeki personellerin adını, soyadını, çalıştıkları departmanın adını ve resmi unvanlarını listeler.
SELECT 
    p.perAd, 
    p.perSoyad, 
    d.depAd, 
    u.unvAd
FROM 
    personel p
INNER JOIN 
    departman d ON p.dep_ID = d.dep_ID
INNER JOIN 
    unvan u ON p.unv_ID = u.unv_ID;


-- SORGU 2: Personel Eğitim ve Başarı Durumu Sorgusu
-- Hangi personelin hangi eğitime katıldığını, eğitimin kategorisini ve personelin bu eğitimden aldığı başarı notunu yüksekten düşüğe doğru listeler.
SELECT 
    p.perAd, 
    p.perSoyad, 
    e.egtAd AS Egitim_Adi, 
    e.egtKategori, 
    pe.peBasariNotu
FROM 
    personel p
INNER JOIN 
    personel_egitim pe ON p.per_ID = pe.per_ID
INNER JOIN 
    egitim e ON pe.egt_ID = e.egt_ID
ORDER BY 
    pe.peBasariNotu DESC;