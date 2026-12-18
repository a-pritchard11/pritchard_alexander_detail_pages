<?php

require_once __DIR__ . '/includes/scripts/library_display.php';

$connection = getConnection();

// step 2: run a query against our database
$queryResult = mysqli_query($connection, 'SELECT * FROM books;');

$pageTitle = 'Featured Books';

$books = [
    'Annihilation',
    'The Long Walk',
    'Maus',
    'The Five People You Meet In Heaven',
    'Uzumaki'
];

?>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>
            <?php
                echo $pageTitle;
            ?>
        </title>
        <meta charset="utf-8">
        <link rel="stylesheet" type="text/css" href="main.css">
    </head>
    <body>
        <header>
            <h1>
                <?php
                    echo $pageTitle;
                ?>
            </h1>
        </header>
        <main>
        
        <?php if ($whichList === 1) { ?>
            <section>
                <h2>Books Displayed</h2>
                <ul>
                    <?php
                        foreach ($books as $book) {
                    ?>
                    <li>
                        <?php
                            echo $book;
                        ?>
                    </li>
                    <?php
                        }
                    ?>
                </ul>
            </section>
        <?php } elseif ($whichList === 2) { ?>
            <section>
                <h2>The second list (only PHP)</h2>
                <ul>
                    <?php 
                        foreach ($books as $book) {
                            echo '<li>' . $book . '</li>';
                        }
                    ?>
                </ul>
            </section>
        <?php } else { ?>
            <section>
                <h2>The third list (just like the first, but midly easier to read)</h2>
                <ul>
                    <?php foreach ($books as $book): ?>
                        <li><?php echo $book; ?></li>
                    <?php endforeach; ?>
                </ul>
            </section>
        <?php } ?>
        </main>
        <script src="main.js"></script>
    </body>
</html>