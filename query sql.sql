#tampilkan seluruh user dengan role operator
SELECT * FROM users WHERE role = 'operator';

#hitung total kehadiran (status H) untuk setiap user
SELECT
    u.id,
    u.name,
    COUNT(a.id) AS total_hadir
FROM users u
LEFT JOIN absensi a
    ON a.user_id = u.id
    AND a.status = 'H'
GROUP BY u.id, u.name;

#tampilkan user yang tidak pernah memiliki absensi hadir
SELECT u.*
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM absensi a
    WHERE a.user_id = u.id
      AND a.status = 'H'
);

#Rekap absensi per user, query sql native dengan kolom jumlah hadir, izin dan tanpa keterangan
SELECT
    u.id,
    u.name,
    SUM(IF(a.status = 'H', 1, 0)) AS jumlah_hadir,
    SUM(IF(a.status = 'I', 1, 0)) AS jumlah_izin,
    SUM(IF(a.status = 'TK', 1, 0)) AS jumlah_tanpa_keterangan
FROM users u
LEFT JOIN absensi a ON a.user_id = u.id
GROUP BY u.id, u.name;
