DROP DATABASE IF EXISTS `library_display`;
CREATE DATABASE `library_display`;

CREATE TABLE IF NOT EXISTS `library_display`.`books` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(180),
    `author` VARCHAR(60),
    `cover` IMAGE,
    `genre_id` VARCHAR(60),
    `description` VARCHAR(5000),
    `synopsis` VARCHAR(10000),
    CONSTRAINT `book_genre`
        FOREIGN KEY (`genre_id`) REFERENCES book_genres(`genre_id`),
    PRIMARY KEY (`id`)
) ENGINE=INNODB CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `library_display`.`genres` (
    `genre_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `genre_name` VARCHAR(40) NOT NULL,
        FOREIGN KEY (`genre_name`) REFERENCES books(`id`),
    PRIMARY KEY (`genre_id`),
) ENGINE=INNODB CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `library_display`.`book_genres` (
    `genre_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `genre_name` VARCHAR(60) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=INNODB CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `library_display`.`books` (`title`, `author`, `description` `id`) VALUES
      ('Annihilation', 'Jeff VanderMeer', 'lorem ipsum dolor sit amet consectetur adipiscing elit qui id mollitia in et labore cupidatat commodo consequatur tempore at expedita ullamco officia cumque proident qui assumenda animi corrupti possimus harum voluptas laborum repellendus ut commodo quas maxime ut sunt tempore eu fuga molestias culpa occaecat quod possimus reprehenderit eiusmod proident', 1)        
    , ('The Long Walk', 'Stephen King', 'lorem ipsum dolor sit amet consectetur adipiscing elit qui id mollitia in et labore cupidatat commodo consequatur tempore at expedita ullamco officia cumque proident qui assumenda animi corrupti possimus harum voluptas laborum repellendus ut commodo quas maxime ut sunt tempore eu fuga molestias culpa occaecat quod possimus reprehenderit eiusmod proident', 2)        
    , ('Maus', 'Art Spiegelman', 'lorem ipsum dolor sit amet consectetur adipiscing elit qui id mollitia in et labore cupidatat commodo consequatur tempore at expedita ullamco officia cumque proident qui assumenda animi corrupti possimus harum voluptas laborum repellendus ut commodo quas maxime ut sunt tempore eu fuga molestias culpa occaecat quod possimus reprehenderit eiusmod proident', 3)        
    , ('The Five People You Meet In Heaven', 'Mitch Albom', 'lorem ipsum dolor sit amet consectetur adipiscing elit qui id mollitia in et labore cupidatat commodo consequatur tempore at expedita ullamco officia cumque proident qui assumenda animi corrupti possimus harum voluptas laborum repellendus ut commodo quas maxime ut sunt tempore eu fuga molestias culpa occaecat quod possimus reprehenderit eiusmod proident', 4)        
    , ('Uzumaki', 'Junji Ito', 'lorem ipsum dolor sit amet consectetur adipiscing elit qui id mollitia in et labore cupidatat commodo consequatur tempore at expedita ullamco officia cumque proident qui assumenda animi corrupti possimus harum voluptas laborum repellendus ut commodo quas maxime ut sunt tempore eu fuga molestias culpa occaecat quod possimus reprehenderit eiusmod proident', 5)      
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

-- with the INSERT below I am attempting to assign genres to books using each of their IDs, although I'm not sure its working.

INSERT INTO `library_display`.`books` (`id`, `genre_id`) VALUES
    (1, 8)
    , (1, 1)
    , (2, 2)
    , (2, 6)
    , (3, 4)
    , (3, 2)
    , (4, 2)
    , (4, 5)
    , (5, 1)
    , (5, 3)
;