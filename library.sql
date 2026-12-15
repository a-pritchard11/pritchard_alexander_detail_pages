DROP DATABASE IF EXISTS `library_display`;
CREATE DATABASE `library_display`;

CREATE TABLE IF NOT EXISTS `library_display`.`books` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(180),
    `author` VARCHAR(60),
    `cover` IMAGE,
    `description` VARCHAR(5000),
    `synopsis` VARCHAR(10000),
    PRIMARY KEY (`id`)
) ENGINE=INNODB CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `library_display`.`genres` (
    `genre_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `genre_name` VARCHAR(40) NOT NULL,
        FOREIGN KEY (`genre_name`) REFERENCES books(`id`),
    PRIMARY KEY (`id`),
) ENGINE=INNODB CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `library_display`.`book_genres` (
    `genre_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `genre_name` VARCHAR(60) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=INNODB CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insert testing records

INSERT INTO `library_display`.`books` (`title`, `author`, `id`) VALUES
      ('Annihilation', 'Jeff VanderMeer', 1)        
    , ('The Long Walk', 'Stephen King', 2)        
    , ('Maus', 'Art Spiegelman', 3)        
    , ('The Five People You Meet In Heaven', 'Mitch Albom', 4)        
    , ('Uzumaki', 'Junji Ito', 5)      
;

INSERT INTO `library_display`.`book genres` (`genre_name`, `genre_id`) VALUES
    ('Horror', 1)
,   ('Drama', 2)
,   ('Manga', 3)
,   ('Graphic Novel', 4)
,   ('Romance', 5)
,   ('Satire', 6)
,   ('History', 7)
,   ('Sci-Fi', 8)
,   ('Thriller', 9)

INSERT INTO `library_display`.`articles_people` (`article_id`, `person_id`) VALUES
    (1, 1)
    , (2, 1)
    , (3, 1)
    , (3, 2)
    , (4, 1)
    , (5, 1)
    , (6, 1)
    , (6, 2)
    , (7, 1)
    , (7, 2)
;