# Personel Veritabanı Projesi

Bu proje, bir personel veritabanının tasarım ve geliştirme süreçlerini içermektedir. Proje iki ana aşamadan oluşmaktadır:

## Klasör Yapısı

*   **asama_1 (Tasarım Aşaması):** Veritabanı tasarımını, varlık-ilişki (ER) diyagramlarını (Chen ve Kazayağı modelleri) ve tasarım dokümanlarını içerir.
*   **asama_2 (Kodlama ve Uygulama Aşaması):** Tasarlanan veritabanının MySQL ortamında oluşturulması için gerekli SQL scriptlerini içerir (`schema.sql`, `data.sql`, `queries.sql`).
*   **ekampus:** Proje ödev konuları ve değerlendirme kriterleri gibi referans dokümanları içerir.

## SQL Dosyaları Hakkında (Aşama 2)

*   `schema.sql`: Veritabanı tablolarının, ilişkilerinin (foreign keys) oluşturulduğu script.
*   `data.sql`: Tablolara örnek verilerin eklendiği script.
*   `queries.sql`: Proje kapsamında istenen örnek sorguların (SELECT, JOIN, vb.) bulunduğu script.

## Kullanım

1.  MySQL Workbench veya benzeri bir araç ile yerel veritabanı sunucunuza bağlanın.
2.  `asama_2/schema.sql` dosyasını çalıştırarak veritabanı şemasını oluşturun.
3.  `asama_2/data.sql` dosyasını çalıştırarak örnek verileri içeri aktarın.
4.  Gerekli sorguları test etmek için `asama_2/queries.sql` dosyasını kullanabilirsiniz.
