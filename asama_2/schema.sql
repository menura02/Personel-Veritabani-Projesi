CREATE TABLE departman (
    dep_ID INT AUTO_INCREMENT PRIMARY KEY,
    depAd VARCHAR(100) NOT NULL,
    depLokasyon VARCHAR(100)
);

CREATE TABLE unvan (
    unv_ID INT AUTO_INCREMENT PRIMARY KEY,
    unvAd VARCHAR(100) NOT NULL,
    unvMaasKatsayi DECIMAL(10,2)
);

CREATE TABLE personel (
    per_ID INT AUTO_INCREMENT PRIMARY KEY,
    perAd VARCHAR(50) NOT NULL,
    perSoyad VARCHAR(50) NOT NULL,
    perIseGiris DATE,
    dep_ID INT NOT NULL,
    unv_ID INT NOT NULL,
    FOREIGN KEY (dep_ID) REFERENCES departman(dep_ID),
    FOREIGN KEY (unv_ID) REFERENCES unvan(unv_ID)
);

CREATE TABLE proje (
    prj_ID INT AUTO_INCREMENT PRIMARY KEY,
    prjAd VARCHAR(100) NOT NULL,
    prjBaslangic DATE,
    prjBitis DATE,
    dep_ID INT NOT NULL,
    FOREIGN KEY (dep_ID) REFERENCES departman(dep_ID)
);

CREATE TABLE personel_proje (
    pp_ID INT AUTO_INCREMENT PRIMARY KEY,
    per_ID INT NOT NULL,
    prj_ID INT NOT NULL,
    ppGorevRol VARCHAR(100),
    FOREIGN KEY (per_ID) REFERENCES personel(per_ID),
    FOREIGN KEY (prj_ID) REFERENCES proje(prj_ID)
);

CREATE TABLE izin (
    izn_ID INT AUTO_INCREMENT PRIMARY KEY,
    per_ID INT NOT NULL,
    iznTur VARCHAR(50),
    iznBaslangic DATE,
    iznBitis DATE,
    FOREIGN KEY (per_ID) REFERENCES personel(per_ID)
);

CREATE TABLE egitim (
    egt_ID INT AUTO_INCREMENT PRIMARY KEY,
    egtAd VARCHAR(100) NOT NULL,
    egtKategori VARCHAR(50)
);

CREATE TABLE personel_egitim (
    pe_ID INT AUTO_INCREMENT PRIMARY KEY,
    per_ID INT NOT NULL,
    egt_ID INT NOT NULL,
    peTarih DATE,
    peBasariNotu INT,
    FOREIGN KEY (per_ID) REFERENCES personel(per_ID),
    FOREIGN KEY (egt_ID) REFERENCES egitim(egt_ID)
);