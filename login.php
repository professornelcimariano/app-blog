<?php
include '_inc/_header.php';
?>
<section class="container my-4">
    <div class="row g-5">

        <div class="col-md-12">
            <article class="bg-white p-4 p-md-5 rounded border shadow-sm mb-4">
                <h2 class="fw-bold mb-4">Login de Usuário</h2>
                <form action="logar.php" method="POST">
                    <div class="mb-3">
                        <label for="email" class="form-label">E-mail</label>
                        <input type="email" class="form-control" name="email" >
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Senha</label>
                        <input type="password" class="form-control" name="pass" id="pass">
                    </div>
                    <button type="submit" class="btn btn-primary">Entrar</button>
                </form>
            </article>
        </div>
    </div>
</section>


<?php include '_inc/_footer.php'; ?>