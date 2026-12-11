-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 11/12/2026 às 13:16
-- Versão do servidor: 10.11.16-MariaDB
-- Versão do PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `app-blog`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `blogs`
--

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `subtitle`, `description`, `image`, `status`, `slug`) VALUES
(1, 'O Futuro do Desenvolvimento Web com Bootstrap', 'Aprenda as melhores práticas de criação de interfaces responsivas', 'O Bootstrap continua sendo uma das ferramentas mais populares para criação de layouts web. Com suporte avançado a Flexbox e CSS Grid, é possível construir páginas modernas rapidamente.', 'post1.jpg', 1, 'o-futuro-do-desenvolvimento-web-com-bootstrap'),
(2, 'Guia Definitivo de UI/UX para Blogs Modernos', 'Dicas essenciais de tipografia e espaçamento para retenção de leitores', 'A experiência do usuário em blogs vai muito além da estética. Tipografia adequada, contraste de cores e espaçamento correto influenciam diretamente o tempo de leitura.', 'ti-2.avif', 1, 'guia-definitivo-de-ui-ux-para-blogs-modernos'),
(3, 'Como Estruturar Projetos PHP sem Frameworks', 'Organize seu código com boas práticas e padrão de arquitetura limpo', 'Entenda como criar conexões seguras com PDO, organizar rotas simples e reaproveitar headers e footers em projetos PHP puros de forma eficiente.', '', 0, 'como-estruturar-projetos-php-sem-frameworks');

-- --------------------------------------------------------

--
-- Estrutura para tabela `categories_blog`
--

CREATE TABLE `categories_blog` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categories_blog`
--

INSERT INTO `categories_blog` (`id`, `name`) VALUES
(1, 'Tecnologia'),
(2, 'Gestão e Negócios');

-- --------------------------------------------------------

--
-- Estrutura para tabela `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `description` text NOT NULL,
  `id_blog` int(11) NOT NULL,
  `id_usersite` int(11) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `level_users`
--

CREATE TABLE `level_users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `level` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `level_users`
--

INSERT INTO `level_users` (`id`, `name`, `level`) VALUES
(1, 'admin', 20),
(2, 'super-admin', 50),
(3, 'Editor', 15);

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `id_level_users` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `pass`, `slug`, `image`, `status`, `id_level_users`) VALUES
(38, 'nelci', 'admin@admin.com', '0192023a7bbd73250516f069df18b500', 'nelci', 'testimonial-3.jpg', 1, 2),
(44, 'Nelci Mariano Pinto Júnior', 'nelci.juninho@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'nelci-mariano-pinto-j-nior', 'user.png', 0, 3),
(45, 'Nelci Mariano Pinto Júnior', 'nelci.juninho2@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'nelci-mariano-pinto-j-nior-1', 'user-1.png', 1, 1),
(46, 'Nelci Mariano Pinto Júnior', 'nelci.juninho3@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'nelci-mariano-pinto-j-nior-2', 'user-2.png', 1, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usersite`
--

CREATE TABLE `usersite` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(80) NOT NULL,
  `pass` varchar(80) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `image` varchar(120) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usersite`
--

INSERT INTO `usersite` (`id`, `name`, `email`, `pass`, `slug`, `image`, `status`) VALUES
(1, 'Júnior', 'junior@email.com', '$2y$12$jViHTBqOP5hOKL0dbQgJz.kgLFEm9KHOvmyVVhjn5o2Vfzbpkgta.', '', '', 0),
(2, 'Júnior 2', 'junior2@email.com', '$2y$12$YqOJYcbLWnyzPsZbiOxs9elNXb.HmOPwHN6D3/4eaYbsFYIuj55AC', '', '', 0),
(3, 'Júnior 3', 'junior3@email.com', '$2y$12$Xi1Yth6Dl7uhDE7ldO5wf.82pLFcDlRmibX3KUrjQ0yFUCn8K5FRS', '', '', 0),
(4, 'Júnior 4', 'junior4@email.com', '$2y$12$gSYB9nMqGYWY0vXGHOqBG..a3/TpgjJnUKE8TLP8NFCObHlRQwpji', '', '', 0),
(5, 'Júnior 5', 'junior5@email.com', '$2y$12$wHioO5/rPT.v9vRGIDgtRuXRYtA7BDnRypWiV9oA5NP5Q69.Vo4/S', '', '', 0),
(6, 'Júnior 6', 'junior6@email.com', '$2y$12$qnujsiUcIhCwES8vDU4vCOOMt2BPhz5jj9taIfxPSK0wSST2dBPFO', '', '', 0);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `categories_blog`
--
ALTER TABLE `categories_blog`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `level_users`
--
ALTER TABLE `level_users`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usersite`
--
ALTER TABLE `usersite`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `categories_blog`
--
ALTER TABLE `categories_blog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `level_users`
--
ALTER TABLE `level_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `usersite`
--
ALTER TABLE `usersite`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
