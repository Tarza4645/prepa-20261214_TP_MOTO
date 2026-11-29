<?php ob_start(); ?>
<h1>Accueil</h1>
<p>Le projet est prêt.</p>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>
