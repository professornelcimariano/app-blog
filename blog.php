<?php
include '_inc/_header.php';
// Captura e sanitiza o parâmetro 'blog' vindo da URL
$slug = filter_input(INPUT_GET, 'blog');

if (!$slug) {
    header("Location: index.php");
    exit;
}

// Busca o post ativo pelo slug
try {
    $stmt = $pdo->prepare("SELECT * FROM blogs WHERE slug = :slug AND status = 1");
    $stmt->execute([':slug' => $slug]);
    $blog = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$blog) {
        header("Location: index.php");
        exit;
    }
} catch (PDOException $e) {
    header("Location: index.php");
    exit;
}
// Captura a URL atual para redirecionamento após o login
$url = $_SERVER['REQUEST_URI'];
session_start();
$_SESSION['url_blog_redirect'] = $url;

?>

<main class="container my-4">
    <div class="row g-5">

        <div class="col-md-12">
            <article class="bg-white p-4 p-md-5 rounded border shadow-sm mb-4">

                <header class="mb-4">
                    <h1 class="fw-bold display-5 mb-3"><?= htmlspecialchars($blog['title']) ?></h1>

                    <?php if (!empty($blog['subtitle'])): ?>
                        <p class="lead text-muted mb-3"><?= htmlspecialchars($blog['subtitle']) ?></p>
                    <?php endif; ?>
                </header>

                <?php if (!empty($blog['image']) && file_exists("uploads/images/blogs/" . $blog['image'])): ?>
                    <div class="mb-4 text-center">
                        <img src="uploads/images/blogs/<?= $blog['image'] ?>" class="img-fluid rounded border shadow-sm" style="max-height: 450px; width: 100%; object-fit: cover;" alt="<?= htmlspecialchars($blog['title']) ?>">
                    </div>
                <?php endif; ?>

                <section class="lh-lg">
                    <div class="text-secondary">
                        <?= nl2br(htmlspecialchars($blog['description'])) ?>
                    </div>
                </section>

                <!-- Comentários -->
                <section class="mt-5">
                    <h2 class="h4 mb-3">Comentários</h2>
                    <div id="comments-section">
                        <?php
                        // Comentário só é possível se existir o usuario usersite logado - session usersite
                        if (isset($_SESSION['usersite'])) {
                        ?>
                            <form id="comment-form" class="mb-4">
                                <div class="mb-3">
                                    <label for="comment" class="form-label">Deixe seu comentário:</label>
                                    <textarea class="form-control" id="comment" rows="3" required></textarea>
                                </div>
                                <button type="submit" class="btn btn-primary">Enviar</button>
                            </form>
                        <?php
                        } else {
                            echo '<p class="text-muted">Você precisa estar logado para comentar. <a href="login.php">Faça login</a> ou <a href="novo-usuario.php">registre-se</a>.</p>';
                        }
                        ?>


                        <p class="text-muted">Nenhum comentário ainda. Seja o primeiro a comentar!</p>
                    </div>
                </section>

                <div class="mt-5 border-top pt-3">
                    <a href="index.php" class="btn btn-outline-secondary btn-sm">
                        &larr; Voltar para a página inicial
                    </a>
                </div>
            </article>

        </div>
    </div>
</main>

<?php include '_inc/_footer.php'; ?>