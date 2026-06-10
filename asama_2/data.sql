INSERT INTO departman (dep_ID, depAd, depLokasyon) VALUES
(1, 'Yazılım Geliştirme', 'A Blok Kat 2'),
(2, 'İnsan Kaynakları', 'B Blok Kat 1'),
(3, 'Ar-Ge', 'A Blok Kat 3');

INSERT INTO unvan (unv_ID, unvAd, unvMaasKatsayi) VALUES
(1, 'Yazılım Uzmanı', 2.50),
(2, 'İK Uzmanı', 1.80),
(3, 'Proje Yöneticisi', 3.20);

INSERT INTO egitim (egt_ID, egtAd, egtKategori) VALUES
(1, 'İleri Seviye SQL', 'Teknik'),
(2, 'Zaman Yönetimi', 'Kişisel Gelişim'),
(3, 'Çevik (Agile) Proje Yönetimi', 'Yönetim');

INSERT INTO personel (per_ID, perAd, perSoyad, perIseGiris, dep_ID, unv_ID) VALUES
(1, 'Ahmet', 'Yılmaz', '2023-01-15', 1, 1),
(2, 'Ayşe', 'Demir', '2022-05-10', 2, 2),
(3, 'Mehmet', 'Kaya', '2021-11-20', 3, 3),
(4, 'Fatma', 'Çelik', '2024-02-01', 1, 1);

INSERT INTO proje (prj_ID, prjAd, prjBaslangic, prjBitis, dep_ID) VALUES
(1, 'Mobil Uygulama Geliştirme', '2025-01-10', '2025-08-30', 1),
(2, 'Performans Değerlendirme Sistemi', '2025-03-15', '2025-12-31', 2),
(3, 'Yapay Zeka Entegrasyonu', '2026-01-01', '2026-10-30', 3);

INSERT INTO izin (izn_ID, per_ID, iznTur, iznBaslangic, iznBitis) VALUES
(1, 1, 'Yıllık İzin', '2025-07-01', '2025-07-14'),
(2, 2, 'Mazeret İzni', '2025-09-10', '2025-09-12'),
(3, 4, 'Sağlık İzni', '2026-02-05', '2026-02-10');

INSERT INTO personel_proje (pp_ID, per_ID, prj_ID, ppGorevRol) VALUES
(1, 1, 1, 'Backend Geliştirici'),
(2, 4, 1, 'Frontend Geliştirici'),
(3, 3, 3, 'Yapay Zeka Mimarı'),
(4, 2, 2, 'İş Analisti');

INSERT INTO personel_egitim (pe_ID, per_ID, egt_ID, peTarih, peBasariNotu) VALUES
(1, 1, 1, '2024-05-20', 95),
(2, 2, 2, '2024-06-15', 88),
(3, 3, 3, '2023-10-10', 92),
(4, 4, 1, '2025-01-20', 100);