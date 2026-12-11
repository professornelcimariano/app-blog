<?php
include '_inc/_header.php';
session_start();
echo $_SESSION['url_blog_redirect'];
?>

<section class="container my-4">
    <div class="row g-5">
        <div class="col-md-12">
            <article class="bg-white p-4 p-md-5 rounded border shadow-sm mb-4">
                <h2 class="fw-bold mb-4">Cadastro de Novo Usuário</h2>
                <?php
                if (isset($_GET['error']) && $_GET['error'] === 'email_exists') {
                    echo '<div class="alert alert-danger" role="alert">O e-mail informado já está em uso. Por favor, utilize outro e-mail.</div>';
                }
                ?>
                <form action="novo-usuario-insert.php" method="POST">
                    <div class="mb-3">
                        <label for="name" class="form-label">Nome</label>
                        <input type="text" class="form-control" name="name">
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">E-mail</label>
                        <input type="email" class="form-control" name="email">
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Senha</label>
                        <input type="password" class="form-control" name="pass" id="pass">
                    </div>
                    <div class="mb-3">
                        <label for="confirm_password" class="form-label">Confirmar Senha</label>
                        <input type="password" class="form-control" name="confirm_pass" id="confirm_pass">
                    </div>
                    <button type="submit" class="btn btn-primary">Cadastrar</button>
                </form>
            </article>
        </div>
    </div>
</section>



<?php
include '_inc/_footer.php';
?>