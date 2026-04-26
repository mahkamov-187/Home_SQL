CREATE TABLE savdo (id INT PRIMARY KEY,mahsulot_nomi VARCHAR(50),kategoriya VARCHAR(50),narx INT,miqdor INT,sana DATE);
INSERT INTO savdo VALUES(1,"Noutbuk","Elektronika",800,2,"2025-01-01"),
                        (2,"Telefon","Elektronika",600,3,"2025-01-01"),
                        (3,"Televizor","Elektronika",900,1,"2025-01-02"),
                        (4,"Quloqchin","Elektronika",150,5,"2025-01-03"),
                        (5,"Stol","Mebel", 300,1,"2025-01-01"),
                        (6,"Stul","Mebel",100,4,"2025-01-02"),
                        (7,"Divan","Mebel",1200,1,"2025-01-03"),
                        (8,"Krovat","Mebel",900,1, "2025-01-04"),
                        (9,"Futbolka","Kiyim",40,6,"2025-01-01"),
                        (10,"Jensi","Kiyim",70,3,"2025-01-02"),
                        (11,"Kurtka","Kiyim",120,2,"2025-01-03"),
                        (12,"Oyoqkiyim","Kiyim",90,4,"2025-01-04"),
                        (13,"Olma","Oziq-ovqat",2,20,"2025-01-01"),
                        (14,"Non","Oziq-ovqat",3,15,"2025-01-02"),
                        (15,"Sut","Oziq-ovqat",4,10,"2025-01-03"),
                        (16,"Pishloq","Oziq-ovqat",8,5,"2025-01-04"),
                        (17,"Daftar","Kantselyariya",5,10,"2025-01-01"),
                        (18,"Ruchka","Kantselyariya",2,25,"2025-01-02"),
                        (19,"Marker","Kantselyariya",4,12,"2025-01-03"),
                        (20,"Papka","Kantselyariya",6,8,"2025-01-04");
SELECT kategoriya, SUM(miqdor) AS jami_sotilgan
FROM savdo
GROUP BY kategoriya;
+---------------+---------------+
| kategoriya    | jami_sotilgan |
+---------------+---------------+
| Elektronika   |            11 |
| Mebel         |             7 |
| Kiyim         |            15 |
| Oziq-ovqat    |            50 |
| Kantselyariya |            55 |
+---------------+---------------+
SELECT kategoriya, SUM(narx * miqdor) AS jami_tushum
FROM savdo
GROUP BY kategoriya;
+---------------+-------------+
| kategoriya    | jami_tushum |
+---------------+-------------+
| Elektronika   |        5050 |
| Mebel         |        2800 |
| Kiyim         |        1050 |
| Oziq-ovqat    |         165 |
| Kantselyariya |         196 |
+---------------+-------------+
SELECT kategoriya, AVG(narx) AS ortacha_narx
FROM savdo
GROUP BY kategoriya;
+---------------+--------------+
| kategoriya    | ortacha_narx |
+---------------+--------------+
| Elektronika   |     612.5000 |
| Mebel         |     625.0000 |
| Kiyim         |      80.0000 |
| Oziq-ovqat    |       4.2500 |
| Kantselyariya |       4.2500 |
+---------------+--------------+
SELECT sana, SUM(narx * miqdor) AS kunlik_tushum
FROM savdo
GROUP BY sana;
+------------+---------------+
| sana       | kunlik_tushum |
+------------+---------------+
| 2025-01-01 |          4030 |
| 2025-01-02 |          1605 |
| 2025-01-03 |          2278 |
| 2025-01-04 |          1348 |
+------------+---------------+

SELECT SUM(narx * miqdor) AS jami_tushum
FROM savdo
WHERE kategoriya = 'Elektronika';
+-------------+
| jami_tushum |
+-------------+
|        5050 |
+-------------+

SELECT kategoriya, SUM(narx * miqdor) AS jami_tushum
FROM savdo
GROUP BY kategoriya
HAVING SUM(narx * miqdor) > 2000;
+-------------+-------------+
| kategoriya  | jami_tushum |
+-------------+-------------+
| Elektronika |        5050 |
| Mebel       |        2800 |
+-------------+-------------+
SELECT kategoriya, AVG(narx) AS ortacha_narx
FROM savdo
GROUP BY kategoriya
HAVING AVG(narx) > 100;
+-------------+--------------+
| kategoriya  | ortacha_narx |
+-------------+--------------+
| Elektronika |     612.5000 |
| Mebel       |     625.0000 |
+-------------+--------------+
SELECT SUM(miqdor) AS jami_sotilgan
FROM savdo
WHERE sana = '2025-01-01';
+---------------+
| jami_sotilgan |
+---------------+
|            42 |
+---------------+
SELECT kategoriya, SUM(narx * miqdor) AS jami_tushum
FROM savdo
WHERE miqdor > 3
GROUP BY kategoriya;
+---------------+-------------+
| kategoriya    | jami_tushum |
+---------------+-------------+
| Elektronika   |         750 |
| Mebel         |         400 |
| Kiyim         |         600 |
| Oziq-ovqat    |         165 |
| Kantselyariya |         196 |
+---------------+-------------+