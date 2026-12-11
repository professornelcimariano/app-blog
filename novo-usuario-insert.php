<?php
// insert - novo usuario, name, email, pass confirm_pass
include './setup/connect.php';

$post = filter_input_array(INPUT_POST);

// Antes de cadastrar, verificar se o e-mail já existe no banco de dados
if ($post && $post['email']) {
    $email = $post['email'];
    $sql_check = "SELECT * FROM usersite WHERE email = :email";
    $stmt_check = $pdo->prepare($sql_check);
    $stmt_check->bindParam(':email', $email);
    $stmt_check->execute();

    if ($stmt_check->rowCount() > 0) {
        header("Location: novo-usuario.php?error=email_exists");
        exit();
    }
}

if ($post && $post['name'] && $post['email'] && $post['pass'] && $post['confirm_pass']) {
    if ($post['pass'] === $post['confirm_pass']) {
        $name = $post['name'];
        $email = $post['email'];
        $pass = password_hash($post['pass'], PASSWORD_DEFAULT);

        // Insert into database
        $sql = "INSERT INTO usersite (name, email, pass) VALUES (:name, :email, :pass)";
        $stmt = $pdo->prepare($sql);
        $stmt->bindParam(':name', $name);
        $stmt->bindParam(':email', $email);
        $stmt->bindParam(':pass', $pass);

        if ($stmt->execute()) {
            echo "Usuário cadastrado com sucesso!";
            session_start();
            $_SESSION['usersite'] = $email; // Armazena o e-mail do usuário na sessão
            header("Location: " . $_SESSION['url_blog_redirect']);
            exit();
        } else {
            echo "Erro ao cadastrar usuário.";
        }
    } else {
        echo "As senhas não coincidem.";
    }
} else {
    echo "Todos os campos são obrigatórios.";
}