<?php
// Check if the session is started, if not, start it
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

$cart_count = 0;
if (!empty($_SESSION['cart'])) {
    foreach ($_SESSION['cart'] as $item) {
        $cart_count += $item['quantity'];
    }
}

$is_logged_in = isset($_SESSION['user']);
$user_email = $is_logged_in ? $_SESSION['user'] : '';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="css/bootstrap.css" rel="stylesheet">
    <link href="css/main.css" rel="stylesheet">
    <link rel="icon" type="image/png" href="/products%20images/favicon.png">
</head>
<body>

<nav class="navbar navbar-inverse navbar-fixed-top navbar-custom">
    <div class="container">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse"></button>
            <a class="navbar-brand navbar-brand-custom" href="/FitLabtrack.php">FitLab</a>
        </div>

        <ul class="nav navbar-nav navbar-center">
            <li><a href="/index.php">Home</a></li>
            <li><a href="/products.php">Supplements</a></li>
            <li><a href="/clothing.php">Apparel</a></li>
            <li><a href="/contact.php">Contact</a></li>
        </ul>

        <ul class="nav navbar-nav navbar-right">
            <li>
                <form class="navbar-form" action="search.php" method="GET">
                    <div class="form-group">
                        <input type="text" name="query" class="form-control" placeholder="Search Item">
                    </div>
                    <button type="submit" class="btn btn-success">Search</button>
                </form>
            </li>
            <li>
                <a href="/cart.php">
                    <span class="glyphicon glyphicon-shopping-cart"></span>
                    Cart (<span id="cart-count"><?php echo $cart_count; ?></span>)
                </a>
            </li>

            <?php if ($is_logged_in): ?>
                <li class="dropdown">
                    <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                        <span class="glyphicon glyphicon-user"></span>
                        <?php echo htmlspecialchars($user_email); ?> <b class="caret"></b>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a href="/logout.php">Logout</a></li>
                    </ul>
                </li>
            <?php else: ?>
                <li class="dropdown">
                    <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                        <span class="glyphicon glyphicon-user"></span> Account <b class="caret"></b>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a href="/signup.php">Sign Up</a></li>
                        <li><a href="/login.php">Login</a></li>
                    </ul>
                </li>
            <?php endif; ?>
        </ul>
    </div>
</nav>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        let cartCount = <?php echo $cart_count; ?>;
        document.getElementById("cart-count").innerText = cartCount;
    });
</script>

</body>
</html>