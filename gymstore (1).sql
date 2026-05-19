-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 19 mai 2026 à 22:57
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gymstore`
--

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `icone` varchar(50) DEFAULT '?️'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `nom`, `slug`, `icone`) VALUES
(1, 'Musculation', 'musculation', '🏋️'),
(2, 'Cardio', 'cardio', '🏃'),
(3, 'Accessoires', 'accessoires', '🧰'),
(4, 'Nutrition', 'nutrition', '💊'),
(5, 'Vêtements', 'vetements', '👕');

-- --------------------------------------------------------

--
-- Structure de la table `commandes`
--

CREATE TABLE `commandes` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `statut` enum('en_attente','confirmee','expediee','livree','annulee') DEFAULT 'en_attente',
  `adresse_livraison` text DEFAULT NULL,
  `date_commande` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `commandes`
--

INSERT INTO `commandes` (`id`, `utilisateur_id`, `total`, `statut`, `adresse_livraison`, `date_commande`) VALUES
(3, 2, 299.99, 'en_attente', 'tit mellil', '2026-05-06 11:17:49'),
(4, 2, 299.99, 'en_attente', 'tit mellil', '2026-05-06 16:18:21'),
(5, 2, 699.99, 'en_attente', 'tit mellil', '2026-05-06 17:54:15');

-- --------------------------------------------------------

--
-- Structure de la table `commande_items`
--

CREATE TABLE `commande_items` (
  `id` int(11) NOT NULL,
  `commande_id` int(11) DEFAULT NULL,
  `produit_id` int(11) DEFAULT NULL,
  `quantite` int(11) NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `commande_items`
--

INSERT INTO `commande_items` (`id`, `commande_id`, `produit_id`, `quantite`, `prix_unitaire`) VALUES
(5, 3, 25, 1, 299.99),
(6, 4, 25, 1, 299.99),
(7, 5, 35, 1, 699.99);

-- --------------------------------------------------------

--
-- Structure de la table `panier`
--

CREATE TABLE `panier` (
  `id` int(11) NOT NULL,
  `session_id` varchar(100) NOT NULL,
  `produit_id` int(11) DEFAULT NULL,
  `quantite` int(11) DEFAULT 1,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `panier`
--

INSERT INTO `panier` (`id`, `session_id`, `produit_id`, `quantite`, `date_ajout`) VALUES
(8, '17th3pk4n40md1f07pmuru9tal', 35, 1, '2026-05-06 17:55:41');

-- --------------------------------------------------------

--
-- Structure de la table `produits`
--

CREATE TABLE `produits` (
  `id` int(11) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `prix` decimal(10,2) NOT NULL,
  `prix_ancien` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `categorie_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT 'placeholder.jpg',
  `badge` varchar(50) DEFAULT NULL,
  `note` decimal(2,1) DEFAULT 4.5,
  `nb_avis` int(11) DEFAULT 0,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `produits`
--

INSERT INTO `produits` (`id`, `nom`, `description`, `prix`, `prix_ancien`, `stock`, `categorie_id`, `image`, `badge`, `note`, `nb_avis`, `date_ajout`) VALUES
(1, 'Haltères Réglables Pro 40kg', 'Haltères réglables en fonte avec poignée ergonomique antidérapante. Parfaits pour entraînement à domicile.', 799.99, 1199.99, 15, 1, 'placeholder.jpg', 'PROMO', 4.8, 124, '2026-05-05 17:21:34'),
(2, 'Barre Olympique 220cm', 'Barre olympique acier renforcé, capacité 500kg, revêtement chrome. Standard compétition.', 649.99, NULL, 8, 1, 'placeholder.jpg', 'BESTSELLER', 4.9, 87, '2026-05-05 17:21:34'),
(3, 'Rack de Musculation Multifonction', 'Rack complet avec cage, barre de traction, support pour barres. Acier 2mm, 300kg max.', 2499.99, 2999.99, 4, 1, 'placeholder.jpg', 'PROMO', 4.7, 56, '2026-05-05 17:21:34'),
(4, 'Tapis de Course Électrique 3HP', 'Tapis de course motorisé 3HP, vitesse 0.8-18km/h, inclinaison 0-15%, écran LCD, bluetooth.', 7999.00, NULL, 12, 2, 'placeholder.jpg', 'NOUVEAU', 4.6, 203, '2026-05-05 17:21:34'),
(5, 'Vélo Elliptique Magnétique', 'Elliptique 16 niveaux de résistance magnétique, 24 programmes, support tablette, silencieux.', 3000.00, NULL, 9, 2, 'placeholder.jpg', NULL, 4.5, 78, '2026-05-05 17:21:34'),
(6, 'Corde à Sauter Vitesse Pro', 'Corde à sauter avec câble acier gainé, roulements à billes, poignées ergonomiques alu.', 224.99, NULL, 50, 2, 'placeholder.jpg', NULL, 4.7, 312, '2026-05-05 17:21:34'),
(7, 'Gants de Musculation Cuir', 'Gants en cuir véritable avec protection poignet, ventilation mesh, taille S-XXL.', 199.99, 299.99, 35, 3, 'placeholder.jpg', NULL, 4.4, 189, '2026-05-05 17:21:34'),
(8, 'Tapis de Sol Épais 15mm', 'Tapis de yoga/gym 183x61cm, mousse NBR 15mm, antidérapant, sac de transport inclus.', 39.99, NULL, 40, 3, 'placeholder.jpg', NULL, 4.6, 256, '2026-05-05 17:21:34'),
(9, 'Bandes de Résistance Set 5', 'Set de 5 bandes élastiques (10-50kg), latex naturel, poignées et ancre de porte incluses.', 269.99, 299.99, 60, 3, 'placeholder.jpg', 'PROMO', 4.5, 445, '2026-05-05 17:21:34'),
(10, 'Protéine Whey Gold 2kg', 'Whey protein concentrée 80%, 24g protéines/dose, 30 saveurs disponibles, sans sucre ajouté.', 899.99, NULL, 99, 4, 'placeholder.jpg', 'BESTSELLER', 4.8, 892, '2026-05-05 17:21:34'),
(11, 'BCAA 2:1:1 Poudre 500g', 'Acides aminés branchés ratio 2:1:1, instantanée, 60 portions, saveur citron ou orange.', 334.99, NULL, 74, 4, 'placeholder.jpg', NULL, 4.6, 334, '2026-05-05 17:21:34'),
(12, 'Créatine Monohydrate 500g', 'Créatine micronisée pure, certifiée Creapure®, 100 portions, neutre sans additifs.', 359.99, NULL, 79, 4, 'placeholder.jpg', NULL, 4.9, 567, '2026-05-05 17:21:34'),
(13, 'T-Shirt Compression Dry-Fit', 'T-shirt technique compression, tissu polyester/élasthanne, évacuation humidité, UPF 50+.', 249.99, NULL, 45, 5, 'placeholder.jpg', 'NOUVEAU', 4.3, 78, '2026-05-05 17:21:34'),
(14, 'Short Training Pro', 'Short de sport léger avec poche zippée, ceinture élastique, doublure intégrée, séchage rapide.', 269.99, NULL, 38, 5, 'placeholder.jpg', NULL, 4.5, 123, '2026-05-05 17:21:34'),
(15, 'benchpress', NULL, 999.99, 1399.99, 50, 1, 'placeholder.jpg', NULL, 4.5, 467, '2026-05-05 22:11:26'),
(16, 'rameur', NULL, 2299.99, NULL, 70, 2, 'placeholder.jpg', NULL, 4.5, 678, '2026-05-05 22:16:45'),
(17, 'TRX', NULL, 229.99, NULL, 60, 3, 'placeholder.jpg', NULL, 4.5, 156, '2026-05-05 22:20:18'),
(18, 'rack squat', NULL, 1699.99, 1999.99, 90, 1, 'placeholder.jpg', NULL, 4.5, 897, '2026-05-05 22:24:20'),
(19, 'vélo spinning', 'comparatif et guide d\'achat 2026', 3299.99, NULL, 90, 2, 'placeholder.jpg', NULL, 4.5, 309, '2026-05-05 22:26:10'),
(20, 'banc de musculation', 'Banc De Musculation Réglable Multifonction: 5 angles', 999.99, NULL, 80, 1, 'placeholder.jpg', NULL, 4.5, 345, '2026-05-05 22:30:43'),
(21, 'PLATES', '', 899.99, NULL, 90, 3, 'placeholder.jpg', NULL, 4.5, 38, '2026-05-05 22:47:33'),
(22, 'LEGS PRESS', NULL, 7299.99, NULL, 30, 1, 'placeholder.jpg', NULL, 4.5, 678, '2026-05-06 09:33:43'),
(23, 'SHOULDER PRESS', NULL, 11299.99, NULL, 79, 1, 'placeholder.jpg', NULL, 4.5, 784, '2026-05-06 09:36:53'),
(24, 'CHEST PRESS', NULL, 9299.99, NULL, 78, 1, 'placeholder.jpg', NULL, 4.5, 957, '2026-05-06 09:40:15'),
(25, 'ENSEMBLE COMPRESSSION HOMME\r\n', NULL, 299.99, NULL, 78, 5, 'placeholder.jpg', NULL, 4.5, 578, '2026-05-06 09:46:48'),
(26, 'TRICEP ROPE 68cm', NULL, 239.99, NULL, 70, 3, 'placeholder.jpg', NULL, 4.5, 590, '2026-05-06 09:56:08'),
(27, 'AEROBIC STEPPER', NULL, 299.99, 399.99, 89, 3, 'placeholder.jpg', NULL, 4.5, 896, '2026-05-06 09:58:13'),
(28, 'Olympique Barbell Clamps', NULL, 199.99, 299.99, 89, 3, 'placeholder.jpg', NULL, 4.5, 200, '2026-05-06 10:02:29'),
(29, 'SQUAT PAD', NULL, 299.99, 399.99, 300, 3, 'placeholder.jpg', NULL, 4.5, 348, '2026-05-06 10:05:12'),
(30, 'FITNESS TRACKER', NULL, 399.99, NULL, 40, 3, 'placeholder.jpg', NULL, 4.5, 469, '2026-05-06 10:07:12'),
(31, 'GYM BAG WOMEN', NULL, 299.99, 399.99, 89, 3, 'placeholder.jpg', NULL, 4.5, 79, '2026-05-06 10:10:48'),
(32, 'GYM BAG MEN', NULL, 299.99, 399.99, 75, 3, 'placeholder.jpg', NULL, 4.5, 789, '2026-05-06 10:12:58'),
(33, 'WEIGHT VEST', 'Gilet lesté réglable de 20 kg pour homme et femme (96 plaques d\'acier incluses)', 499.99, 639.99, 789, 3, 'placeholder.jpg', NULL, 4.5, 896, '2026-05-06 10:15:49'),
(34, 'HYDRATION BOTTLE', NULL, 69.99, NULL, 89, 3, 'placeholder.jpg', NULL, 4.5, 965, '2026-05-06 10:20:34'),
(35, 'SURVETEMENT DE FITNESSE FEMME', 'ZETIY Survêtement de Fitness Femme 5 Pieces Costumes de Sport Yoga Fitness Tenue de Sport Sportswear pour Gym Jogging Athletisme', 699.99, 899.99, 78, 5, 'placeholder.jpg', NULL, 4.5, 899, '2026-05-06 10:32:09'),
(36, 'TENUE DE SPORT FEMME', 'DJKTTMKW Tenue de Sport Femme Ensemble Sport Jogging Gym Survêtement 5 Pièce Tenue Fitness Yoga Pilates Tennis Vêtements Sportswear', 599.99, 799.99, 89, 5, 'placeholder.jpg', NULL, 4.5, 879, '2026-05-06 10:34:47'),
(37, 'CALCIUM MARIN', NULL, 219.99, 299.99, 90, 4, 'placeholder.jpg', NULL, 4.5, 898, '2026-05-06 10:45:03'),
(38, 'PURE CALCIUM +', NULL, 139.99, NULL, 78, 4, 'placeholder.jpg', NULL, 4.5, 89, '2026-05-06 10:46:21'),
(39, 'CALCIUM + VITAMINE D3', NULL, 209.99, NULL, 78, 4, 'placeholder.jpg', NULL, 4.5, 70, '2026-05-06 10:50:25'),
(40, 'CREATINE MONOHYDRATE', NULL, 299.99, NULL, 79, 4, 'placeholder.jpg', NULL, 4.5, 677, '2026-05-06 10:55:48'),
(41, 'VITAMINE D3', NULL, 149.99, NULL, 98, 4, 'placeholder.jpg', NULL, 4.5, 788, '2026-05-06 11:00:23'),
(42, 'LEG CURL', NULL, 4299.99, 5399.99, 79, 1, 'placeholder.jpg', NULL, 4.5, 678, '2026-05-06 16:37:45'),
(43, 'LEG EXTENSION', NULL, 6499.99, 6999.99, 90, 1, 'placeholder.jpg', NULL, 4.5, 674, '2026-05-06 16:41:35'),
(44, 'VERICAL TRACTION ', NULL, 7299.99, 7999.99, 70, 1, 'placeholder.jpg', NULL, 4.5, 909, '2026-05-06 16:48:38'),
(45, 'ADDUCTOR MACHINE', NULL, 8999.99, NULL, 88, 1, 'placeholder.jpg', NULL, 4.5, 887, '2026-05-06 16:50:44'),
(46, 'BUTTERFLY & REAR DELTOID', NULL, 9999.99, 10399.99, 89, 1, 'placeholder.jpg', NULL, 4.5, 674, '2026-05-06 16:53:15'),
(47, 'ARM CURL', NULL, 7299.99, NULL, 67, 1, 'placeholder.jpg', NULL, 4.5, 887, '2026-05-06 16:54:50');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `adresse` text DEFAULT NULL,
  `role` enum('client','admin') DEFAULT 'client',
  `date_inscription` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `nom`, `email`, `mot_de_passe`, `telephone`, `adresse`, `role`, `date_inscription`) VALUES
(1, 'Administrateur', 'admin@gymstore.ma', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, 'admin', '2026-05-05 17:21:34'),
(2, 'OUALIDERRAFIK', 'walidrafik42@gmail.com', '$2y$10$IKu/yzxsNx.dbf7fj46/h.zK74wANf.IZh3qCYX3JCkmLOLkpQgn.', NULL, NULL, 'client', '2026-05-05 20:49:01'),
(3, 'said', 'azizawahib@gmail.com', '$2y$10$4tU2X0.QoIxGS/3NTcpRMuIyV4rR5a605qLmMcXXzkwqKVGHWS7.e', NULL, NULL, 'admin', '2026-05-19 20:52:17'),
(4, 'aya', 'aya@gmail.com', '$2y$10$tFmS54b7R4/Eik0hmIb0C.qknNl/jXg4BOJz4pRSC/6kak940Fpf6', NULL, NULL, 'admin', '2026-05-19 20:55:23');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Index pour la table `commandes`
--
ALTER TABLE `commandes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`);

--
-- Index pour la table `commande_items`
--
ALTER TABLE `commande_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `commande_id` (`commande_id`),
  ADD KEY `produit_id` (`produit_id`);

--
-- Index pour la table `panier`
--
ALTER TABLE `panier`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produit_id` (`produit_id`);

--
-- Index pour la table `produits`
--
ALTER TABLE `produits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categorie_id` (`categorie_id`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `commandes`
--
ALTER TABLE `commandes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `commande_items`
--
ALTER TABLE `commande_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `panier`
--
ALTER TABLE `panier`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `produits`
--
ALTER TABLE `produits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commandes`
--
ALTER TABLE `commandes`
  ADD CONSTRAINT `commandes_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`);

--
-- Contraintes pour la table `commande_items`
--
ALTER TABLE `commande_items`
  ADD CONSTRAINT `commande_items_ibfk_1` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`),
  ADD CONSTRAINT `commande_items_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`);

--
-- Contraintes pour la table `panier`
--
ALTER TABLE `panier`
  ADD CONSTRAINT `panier_ibfk_1` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`);

--
-- Contraintes pour la table `produits`
--
ALTER TABLE `produits`
  ADD CONSTRAINT `produits_ibfk_1` FOREIGN KEY (`categorie_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
