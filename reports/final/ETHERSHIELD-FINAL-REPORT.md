# ETHERSHIELD
## Ethereum Smart Contract Security & Exploitation Lab

**Projet :** Blockchain & Cybersécurité  
**Environnement :** Windows 11 — Foundry — Solidity — Slither  
**Réseau de test :** Anvil (local)  
**Dépôt GitHub :** https://github.com/MrBlackX28/ethershield

---

# Table des matières

1. Introduction générale
2. Objectifs du projet
3. Architecture et environnement technique
4. Fondamentaux Ethereum et Solidity
5. Étude des vulnérabilités
   - 5.1 Reentrancy
   - 5.2 Access Control
   - 5.3 tx.origin
   - 5.4 Signature Replay
   - 5.5 Front-running / MEV
6. Tests et expérimentations avec Foundry
7. Audit de sécurité avec Slither
8. Analyse comparative des contrats
9. Limites du laboratoire
10. Conclusion générale et perspectives
11. Références et annexes

---

# 1. Introduction générale

La technologie blockchain a profondément transformé le domaine des systèmes informatiques en permettant la création de réseaux décentralisés, transparents et sécurisés. Ethereum constitue l'une des principales plateformes blockchain grâce à sa capacité à exécuter des contrats intelligents (*Smart Contracts*).

Les Smart Contracts sont des programmes autonomes déployés sur la blockchain. Ils permettent d'automatiser des transactions et des opérations sans nécessiter systématiquement l'intervention d'un intermédiaire. Cependant, une erreur de programmation ou une mauvaise conception de ces contrats peut introduire des vulnérabilités susceptibles de compromettre leur fonctionnement et la sécurité des actifs numériques.

Dans ce contexte, le projet **EtherShield – Ethereum Smart Contract Security & Exploitation Lab** a pour objectif d'étudier plusieurs vulnérabilités courantes des Smart Contracts Ethereum, de reproduire leurs effets dans un environnement contrôlé et de mettre en œuvre des mécanismes de protection.

Le laboratoire repose sur Solidity pour le développement des contrats intelligents, Foundry pour la compilation et l'exécution des tests, Anvil pour la simulation d'un réseau Ethereum local et Slither pour l'analyse statique du code.

Le projet adopte une approche pédagogique fondée sur la comparaison entre des contrats volontairement vulnérables et leurs versions sécurisées. Chaque vulnérabilité est étudiée à travers des scénarios expérimentaux permettant de comprendre son fonctionnement, ses conséquences et les solutions permettant de la prévenir.

Toutes les expérimentations sont réalisées dans un environnement local contrôlé, exclusivement sur les contrats du laboratoire.

# 2. Objectifs du projet

## 2.1 Objectif général

L'objectif principal d'EtherShield est de concevoir un laboratoire pratique permettant d'identifier, de comprendre, de reproduire et de corriger différentes vulnérabilités affectant les Smart Contracts sur Ethereum.

Le projet vise à renforcer les compétences en développement sécurisé Solidity, en exploitation contrôlée de vulnérabilités blockchain et en audit de sécurité.

## 2.2 Objectifs spécifiques

Les objectifs spécifiques sont les suivants :

- Comprendre le fonctionnement des Smart Contracts Ethereum et les mécanismes fondamentaux de la blockchain.
- Développer des contrats intelligents présentant volontairement des vulnérabilités.
- Reproduire les scénarios d'exploitation à l'aide de tests automatisés.
- Développer des versions sécurisées intégrant des mécanismes de protection adaptés.
- Utiliser Foundry pour compiler les contrats et vérifier leur comportement.
- Utiliser Slither pour effectuer une analyse statique et identifier des problèmes de sécurité.
- Comparer les résultats obtenus avant et après la mise en place des protections.
- Documenter les vulnérabilités, les résultats expérimentaux et les recommandations de sécurité.

## 2.3 Vulnérabilités étudiées

Le laboratoire couvre cinq catégories principales :

| Vulnérabilité | Objectif de l'étude |
|---|---|
| Reentrancy | Étudier les appels externes permettant une réentrée dans une fonction avant la mise à jour de l'état. |
| Access Control | Montrer les conséquences d'une absence de contrôle des permissions. |
| tx.origin | Comprendre les risques liés à l'utilisation de tx.origin pour l'autorisation. |
| Signature Replay | Étudier la réutilisation non autorisée d'une signature valide. |
| Front-running / MEV | Analyser l'impact de l'ordre des transactions et les protections contre le slippage. |

# 3. Architecture et environnement technique

## 3.1 Architecture générale

EtherShield adopte une architecture organisée autour de trois éléments principaux :

1. **Contrats vulnérables :** implémentations pédagogiques permettant de reproduire les failles étudiées.
2. **Contrats sécurisés :** versions corrigées intégrant des mécanismes de protection.
3. **Environnement de test et d'audit :** outils permettant de compiler, tester et analyser les contrats.

Les tests automatisés comparent le comportement des deux versions afin de vérifier qu'une attaque réussit sur le contrat vulnérable et qu'elle est bloquée ou correctement limitée sur le contrat sécurisé.

## 3.2 Technologies utilisées

| Technologie | Rôle dans le projet |
|---|---|
| Solidity 0.8.39 | Langage de programmation des Smart Contracts. |
| Foundry | Compilation, tests automatisés et gestion du projet Solidity. |
| Forge | Exécution des tests et compilation des contrats. |
| Anvil | Simulation d'un réseau Ethereum local. |
| Cast | Interaction avec les contrats et les réseaux de test. |
| Slither 0.11.6 | Analyse statique et détection de problèmes de sécurité. |
| OpenZeppelin Contracts 5.7.0 | Bibliothèque de composants de sécurité réutilisables. |
| Git et GitHub | Gestion du code source et suivi des modifications. |
| Visual Studio Code | Environnement de développement. |
| Windows 11 | Système d'exploitation utilisé pour le développement. |

## 3.3 Organisation du projet

Le dépôt EtherShield est organisé de manière à séparer les contrats vulnérables, les contrats sécurisés, les tests et les rapports d'audit.

Principaux répertoires :

- `src/vulnerable/` : contient les contrats présentant volontairement des vulnérabilités.
- `src/secure/` : contient les versions sécurisées des contrats.
- `test/exploits/` : contient les tests Foundry permettant de reproduire les scénarios d'exploitation et de vérifier les protections.
- `reports/slither/` : contient les résultats d'analyse Slither et les rapports d'audit.
- `reports/final/` : contient le rapport final du projet.
- `lib/` : contient les dépendances externes, notamment Foundry et OpenZeppelin.
- `script/` : répertoire destiné aux scripts de déploiement et d'interaction.

Le fichier `foundry.toml` centralise la configuration de Foundry, notamment les chemins des sources, des tests, des bibliothèques et la version du compilateur Solidity.

## 3.4 Gestion du code source et intégration continue

Le projet est hébergé sur GitHub à l'adresse :

https://github.com/MrBlackX28/ethershield

Git est utilisé pour suivre l'évolution du code et conserver l'historique des différentes étapes de développement.

Une intégration continue avec GitHub Actions permet de vérifier automatiquement le projet après les modifications poussées sur le dépôt. Les vérifications incluent notamment le formatage Solidity et l'exécution des tests automatisés.

Cette approche permet de détecter rapidement les régressions et de maintenir la qualité du code au cours du développement.

---

# 4. Fondamentaux Ethereum et Solidity

## 4.1 Présentation de la blockchain Ethereum

Ethereum est une plateforme blockchain décentralisée permettant l'exécution de programmes appelés Smart Contracts. Contrairement à une simple blockchain destinée au transfert de cryptomonnaies, Ethereum propose un environnement d'exécution programmable appelé Ethereum Virtual Machine (EVM).

La blockchain conserve l'état du réseau et les résultats des transactions. Les opérations sont exécutées et validées par les participants du réseau selon les règles du protocole.

## 4.2 Smart Contracts

Un Smart Contract est un programme déployé sur la blockchain. Il contient des variables d'état, des fonctions et des règles qui déterminent les opérations autorisées.

Dans EtherShield, les Smart Contracts sont développés en Solidity. Chaque vulnérabilité est représentée par un contrat volontairement vulnérable, accompagné d'une version sécurisée.

Les contrats peuvent notamment :

- Recevoir et transférer de l'ETH.
- Stocker des données dans la blockchain.
- Vérifier les permissions des utilisateurs.
- Exécuter des opérations conditionnelles.
- Vérifier des signatures cryptographiques.

## 4.3 Ethereum Virtual Machine (EVM)

L'Ethereum Virtual Machine est l'environnement d'exécution des Smart Contracts Ethereum.

Elle permet d'exécuter le bytecode généré à partir du code Solidity. Chaque opération consomme une certaine quantité de gas, qui représente le coût d'exécution des instructions.

Dans EtherShield, Foundry utilise un environnement Ethereum local afin de compiler et tester les contrats sans effectuer de transactions sur le réseau principal.

## 4.4 Concepts Solidity importants

Plusieurs éléments du langage Solidity sont utilisés dans le projet.

### Variables d'état

Les variables d'état sont stockées dans la blockchain et conservent leur valeur entre les appels de fonctions.

Exemple :

`mapping(address => uint256) public balances;`

Cette structure permet d'associer une adresse Ethereum à un solde numérique.

### msg.sender

`msg.sender` représente l'adresse qui appelle directement une fonction.

Il est utilisé pour identifier l'appelant et contrôler les permissions.

Dans EtherShield, la version sécurisée du module tx.origin utilise `msg.sender` pour vérifier l'identité de l'appelant direct.

### tx.origin

`tx.origin` représente l'adresse externe à l'origine de la transaction.

Son utilisation pour contrôler les permissions peut introduire des vulnérabilités lorsqu'un contrat intermédiaire malveillant intervient dans l'appel.

Cette problématique est étudiée dans le module TxOriginVault.

### payable

Le modificateur `payable` permet à une fonction ou à un constructeur de recevoir de l'ETH.

Il est notamment utilisé dans les contrats ReentrancyVault et les contrats DEX du laboratoire.

### require

L'instruction `require` vérifie une condition. Si celle-ci n'est pas satisfaite, l'exécution est annulée et les modifications d'état de la transaction sont révoquées.

Elle est utilisée pour contrôler les permissions, les montants, les délais et les conditions de sécurité.

### call

La fonction `call` permet d'effectuer un appel externe à une autre adresse.

Elle peut notamment transférer de l'ETH. Une mauvaise utilisation peut introduire une vulnérabilité de type Reentrancy si l'état du contrat n'est pas correctement mis à jour avant l'appel externe.

## 4.5 Gas et transactions

Le gas mesure le coût computationnel des opérations exécutées sur Ethereum.

Chaque transaction peut consommer du gas selon les opérations réalisées. Dans le cadre du laboratoire, Foundry affiche notamment la consommation de gas de chaque test.

Ces informations permettent de comparer le coût d'exécution des scénarios vulnérables et sécurisés.

## 4.6 Réseau Ethereum local avec Anvil

Anvil est un environnement Ethereum local fourni par Foundry.

Il permet de simuler une blockchain, de créer des comptes de test et d'exécuter des transactions sans utiliser le réseau principal.

Dans EtherShield, Anvil est utilisé comme environnement de développement et d'expérimentation. Il permet de tester les Smart Contracts dans un cadre contrôlé, avec des comptes et des ETH de test.

Les clés privées et les fonds de test générés localement ne doivent jamais être réutilisés sur un réseau réel.

# 5. Étude des vulnérabilités

Cette partie présente les cinq vulnérabilités étudiées dans EtherShield. Pour chaque vulnérabilité, une version volontairement vulnérable et une version sécurisée sont comparées à travers des tests automatisés.

## 5.1 Reentrancy

### 5.1.1 Présentation

La Reentrancy est une vulnérabilité qui se produit lorsqu'un contrat effectue un appel externe avant d'avoir correctement mis à jour son état interne.

Un contrat malveillant peut profiter de cet appel pour rappeler la fonction vulnérable avant la fin de son exécution initiale. Ce comportement peut provoquer plusieurs retraits successifs et entraîner la perte des fonds détenus par le contrat.

### 5.1.2 Implémentation vulnérable

Le contrat `src/vulnerable/ReentrancyVault.sol` contient une fonction de retrait qui effectue un transfert externe d'ETH avant de remettre le solde de l'utilisateur à zéro.

Cette mauvaise organisation des opérations permet une réentrée dans la fonction `withdraw()`.

### 5.1.3 Implémentation sécurisée

Le contrat `src/secure/SafeVault.sol` applique deux principes :

- **Checks-Effects-Interactions :** vérifier les conditions, mettre à jour l'état, puis effectuer l'appel externe.
- **ReentrancyGuard :** utiliser le modificateur `nonReentrant` d'OpenZeppelin afin d'empêcher les appels réentrants.

### 5.1.4 Résultats expérimentaux

Deux tests Foundry ont été exécutés :

| Test | Résultat |
|---|---|
| testVulnerableVaultCanBeDrained | PASS |
| testSafeVaultBlocksReentrancy | PASS |

Le test vulnérable démontre la possibilité de vider les fonds du contrat. Le test sécurisé démontre que la protection empêche cette exploitation.

## 5.2 Access Control

### 5.2.1 Présentation

Une vulnérabilité de contrôle d'accès apparaît lorsqu'une fonction sensible peut être exécutée par un utilisateur qui ne possède pas les permissions nécessaires.

Une absence de vérification peut permettre à un utilisateur non autorisé de modifier le propriétaire d'un contrat ou d'exécuter une opération réservée à l'administrateur.

### 5.2.2 Implémentation vulnérable

Le contrat `src/vulnerable/VulnerableAccessControl.sol` expose une fonction `changeOwner(address)` sans restriction d'accès.

Un utilisateur quelconque peut donc modifier le propriétaire du contrat.

### 5.2.3 Implémentation sécurisée

Le contrat `src/secure/SecureAccessControl.sol` utilise la bibliothèque OpenZeppelin `Ownable`.

Le modificateur `onlyOwner` limite l'exécution des fonctions sensibles au propriétaire du contrat. Le transfert de propriété est effectué avec `transferOwnership()`.

### 5.2.4 Résultats expérimentaux

Trois tests Foundry ont été exécutés :

| Test | Résultat |
|---|---|
| testVulnerableContractAllowsUnauthorizedOwnerChange | PASS |
| testSecureContractBlocksUnauthorizedOwnerChange | PASS |
| testSecureContractAllowsOwnerToTransferOwnership | PASS |

Les tests montrent que la version vulnérable autorise une modification non autorisée, tandis que la version sécurisée applique correctement les permissions.

## 5.3 tx.origin

### 5.3.1 Présentation

En Solidity, `tx.origin` désigne l'adresse externe à l'origine de la transaction, tandis que `msg.sender` désigne l'appelant direct de la fonction.

Utiliser `tx.origin` pour contrôler les permissions peut permettre à un contrat intermédiaire malveillant de tromper un utilisateur autorisé et de provoquer l'exécution d'une fonction sensible.

### 5.3.2 Implémentation vulnérable

Le contrat `src/vulnerable/TxOriginVault.sol` utilise la condition `tx.origin == owner` pour autoriser une opération.

Un contrat intermédiaire peut exploiter cette logique lorsque le propriétaire interagit avec lui.

### 5.3.3 Implémentation sécurisée

Le contrat `src/secure/MsgSenderVault.sol` utilise `msg.sender` pour vérifier l'identité de l'appelant direct.

Cette approche empêche un contrat intermédiaire d'obtenir les privilèges du propriétaire simplement parce que celui-ci est à l'origine de la transaction.

### 5.3.4 Résultats expérimentaux

Trois tests Foundry ont été exécutés :

| Test | Résultat |
|---|---|
| testTxOriginVaultAllowsIntermediateAttack | PASS |
| testMsgSenderVaultBlocksIntermediateAttack | PASS |
| testMsgSenderVaultAllowsOwnerWithdrawal | PASS |

Les résultats confirment que la version vulnérable accepte le scénario d'attaque, alors que la version sécurisée le bloque.

## 5.4 Signature Replay

### 5.4.1 Présentation

Une attaque par Signature Replay consiste à réutiliser une signature cryptographique valide pour exécuter plusieurs fois une opération qui ne devrait être autorisée qu'une seule fois.

Cette vulnérabilité peut apparaître lorsque le message signé ne contient pas de mécanisme permettant d'identifier son contexte ou de vérifier qu'il a déjà été utilisé.

### 5.4.2 Implémentation vulnérable

Le contrat `src/vulnerable/VulnerableSignature.sol` vérifie une signature portant sur le destinataire et le montant, sans utiliser de nonce ni de mécanisme empêchant la réutilisation de la signature.

Une même signature peut donc être acceptée plusieurs fois tant que les conditions internes du contrat le permettent.

### 5.4.3 Implémentation sécurisée

Le contrat `src/secure/SecureSignature.sol` ajoute plusieurs protections :

- Un nonce associé au signataire.
- L'intégration de l'adresse du contrat dans le message signé.
- L'intégration du `chainId` afin de distinguer les réseaux.
- L'utilisation des fonctions ECDSA et MessageHashUtils d'OpenZeppelin pour la vérification des signatures.

Le nonce est incrémenté afin qu'une signature déjà utilisée ne puisse pas être réutilisée avec le même contexte.

### 5.4.4 Résultats expérimentaux

Deux tests Foundry ont été exécutés :

| Test | Résultat |
|---|---|
| testVulnerableSignatureCanBeReplayed | PASS |
| testSecureSignatureBlocksReplay | PASS |

Les tests démontrent que la signature peut être réutilisée dans la version vulnérable, tandis que la version sécurisée rejette la tentative de rejeu.

## 5.5 Front-running / MEV

### 5.5.1 Présentation

Le Front-running correspond à une situation dans laquelle une transaction est exécutée après une autre transaction qui modifie les conditions économiques de l'opération initialement prévue.

Dans un échange décentralisé, la modification préalable des réserves d'un pool peut entraîner un prix moins favorable pour un utilisateur.

Le MEV (*Maximal Extractable Value*) désigne plus largement la valeur pouvant être extraite en influençant l'inclusion, l'exclusion ou l'ordre des transactions dans un bloc.

### 5.5.2 Implémentation vulnérable

Le contrat `src/vulnerable/VulnerableDEX.sol` permet d'échanger de l'ETH contre des tokens selon une formule de type Constant Product Market Maker.

La fonction `swapExactETHForTokens()` ne définit aucune quantité minimale de tokens attendue par l'utilisateur.

Un échange préalable peut donc modifier les réserves et réduire la quantité reçue par le prochain utilisateur.

### 5.5.3 Implémentation sécurisée

Le contrat `src/secure/SecureDEX.sol` ajoute deux paramètres :

- `minAmountOut` : quantité minimale de tokens que l'utilisateur accepte de recevoir.
- `deadline` : date limite d'exécution de la transaction.

Si le résultat du swap devient inférieur à la quantité minimale demandée, la transaction est rejetée.

### 5.5.4 Résultats expérimentaux

Trois tests Foundry ont été exécutés :

| Test | Résultat |
|---|---|
| testVulnerableDEXAllowsFrontRunning | PASS |
| testSecureDEXBlocksUnfavorableFrontRunning | PASS |
| testSecureDEXAllowsNormalSwap | PASS |

Lors de l'expérience, Alice devait initialement recevoir environ 906,61 tokens. Après l'échange préalable de Bob, elle n'en reçoit plus qu'environ 639,57.

La perte expérimentale est d'environ 267,04 tokens, soit 29,45 %.

La version sécurisée rejette l'échange lorsque le résultat ne respecte plus la limite `minAmountOut`.

Cette expérimentation reproduit l'effet de la modification de l'ordre des transactions dans un environnement de test. Elle ne constitue pas une simulation complète du mempool Ethereum.

## 5.6 Synthèse des vulnérabilités

| Vulnérabilité | Contrat vulnérable | Protection principale |
|---|---|---|
| Reentrancy | ReentrancyVault | ReentrancyGuard et Checks-Effects-Interactions |
| Access Control | VulnerableAccessControl | OpenZeppelin Ownable |
| tx.origin | TxOriginVault | Vérification avec msg.sender |
| Signature Replay | VulnerableSignature | Nonce, chainId et adresse du contrat |
| Front-running / MEV | VulnerableDEX | minAmountOut et deadline |



# 6. Tests et expérimentations avec Foundry

## 6.1 Présentation de Foundry

Foundry est un environnement de développement Ethereum permettant de compiler, tester et déployer des Smart Contracts.

Dans EtherShield, Foundry est utilisé principalement à travers l'outil Forge pour automatiser les tests de sécurité.

Les tests sont développés en Solidity et utilisent la bibliothèque `forge-std`, notamment le contrat `Test.sol`, qui fournit des fonctions d'assertion et des outils de simulation.

## 6.2 Méthodologie expérimentale

La méthodologie adoptée repose sur les étapes suivantes :

1. Développer un contrat volontairement vulnérable.
2. Développer une version sécurisée du même scénario.
3. Créer un test Foundry reproduisant le comportement vulnérable.
4. Vérifier que le scénario d'exploitation fonctionne sur la version vulnérable.
5. Vérifier que la protection empêche ou limite l'exploitation sur la version sécurisée.
6. Exécuter l'ensemble des tests afin de vérifier l'absence de régression.

Cette méthode permet de comparer directement le comportement des contrats vulnérables et sécurisés.

## 6.3 Organisation des tests

Les tests sont regroupés dans le répertoire `test/exploits/`.

| Fichier | Scénarios testés | Nombre de tests |
|---|---|---:|
| Reentrancy.t.sol | Exploitation et protection contre la réentrance | 2 |
| AccessControl.t.sol | Modification non autorisée et contrôle des permissions | 3 |
| TxOrigin.t.sol | Attaque par contrat intermédiaire et protection avec msg.sender | 3 |
| SignatureReplay.t.sol | Réutilisation de signature et protection par nonce | 2 |
| FrontRunning.t.sol | Modification des réserves, slippage et transaction normale | 3 |
| **Total** | **Cinq familles de vulnérabilités** | **13** |

## 6.4 Exécution des tests

La commande suivante permet d'exécuter tous les tests du projet :

`forge test -vvv`

L'option `-vvv` fournit des informations détaillées sur l'exécution des tests, notamment les résultats et les messages de journalisation.

La dernière exécution globale a produit le résultat suivant :

| Indicateur | Résultat |
|---|---:|
| Suites de tests | 5 |
| Tests réussis | 13 |
| Tests échoués | 0 |
| Tests ignorés | 0 |

Le résultat global est donc :

**13 tests passed, 0 failed, 0 skipped.**

## 6.5 Résultats expérimentaux

Les tests ont confirmé les comportements attendus :

- Reentrancy : le contrat vulnérable peut être vidé, tandis que le contrat sécurisé bloque la réentrée.
- Access Control : la version vulnérable permet une modification non autorisée du propriétaire, tandis que la version sécurisée applique le contrôle d'accès.
- tx.origin : le scénario utilisant un contrat intermédiaire fonctionne sur la version vulnérable et est bloqué par la version sécurisée.
- Signature Replay : la signature peut être réutilisée dans la version vulnérable, tandis que le nonce empêche le rejeu dans la version sécurisée.
- Front-running : la modification préalable des réserves réduit le résultat du swap vulnérable, tandis que la limite `minAmountOut` rejette un résultat devenu trop défavorable.

## 6.6 Compilation des contrats

La compilation est effectuée avec :

`forge build`

La dernière compilation a réussi avec Solidity 0.8.39.

Foundry a également signalé plusieurs avertissements de sécurité correspondant notamment aux contrats volontairement vulnérables et à certaines limites des contrats pédagogiques.

Ces avertissements sont conservés dans le cadre du laboratoire afin de faciliter l'étude et l'analyse des problèmes détectés.

## 6.7 Formatage du code

Le formatage des fichiers Solidity est vérifié avec :

`forge fmt --check`

Cette vérification a été exécutée avec succès avant le dernier commit du Module 5.

Elle permet de maintenir un style de code homogène et de satisfaire les contrôles automatisés de qualité.

## 6.8 Conclusion des expérimentations

Les tests automatisés démontrent l'intérêt de comparer les versions vulnérables et sécurisées des Smart Contracts.

Les 13 tests réussis confirment que les scénarios pédagogiques fonctionnent comme prévu et que les mécanismes de protection implémentés bloquent les comportements testés.

Foundry constitue ainsi un élément central de la validation expérimentale du projet EtherShield.

# 7. Audit de sécurité avec Slither

## 7.1 Présentation de Slither

Slither est un outil d'analyse statique destiné aux Smart Contracts Solidity. Il examine le code source afin d'identifier des erreurs de programmation, des pratiques risquées et des problèmes de sécurité potentiels.

Dans EtherShield, Slither est utilisé pour compléter les tests dynamiques effectués avec Foundry.

La version utilisée dans l'environnement de développement est Slither 0.11.6.

## 7.2 Méthodologie d'audit

L'analyse a été réalisée depuis la racine du projet avec la commande :

`slither . --exclude-dependencies`

L'option `--exclude-dependencies` permet de limiter l'analyse aux contrats du projet, sans inclure les bibliothèques externes.

Le résultat de l'analyse a été enregistré dans :

`reports/slither/frontrunning-audit.txt`

Les rapports spécifiques des différents modules sont également conservés dans le répertoire `reports/slither/`.

## 7.3 Résultats globaux

Lors de l'analyse complète réalisée après l'intégration du module Front-running, Slither a analysé 22 contrats avec 102 détecteurs.

Le résultat global était de 15 détections.

Les principaux types de détections comprenaient :

| Détecteur | Contrat ou zone concernée | Interprétation |
|---|---|---|
| reentrancy-eth | ReentrancyVault | Appel externe d'ETH avant la mise à jour de l'état. |
| tx-origin | TxOriginVault | Utilisation de tx.origin pour l'autorisation. |
| locked-ether | SecureDEX, VulnerableDEX et contrats Signature | ETH reçu sans mécanisme de retrait correspondant. |
| timestamp | SecureDEX | Utilisation de block.timestamp dans la vérification du délai. |
| pragma | Plusieurs contrats | Différences entre les versions déclarées de Solidity. |
| low-level-calls | Plusieurs contrats | Utilisation d'appels externes de bas niveau. |
| immutable-states | Plusieurs contrats | Variables pouvant éventuellement être déclarées immutable. |

## 7.4 Analyse des principales détections

### Reentrancy

Slither a détecté le problème `reentrancy-eth` dans `ReentrancyVault.sol`.

Cette détection correspond au scénario étudié dans le premier module : un transfert externe est effectué avant la mise à jour du solde.

La version sécurisée utilise ReentrancyGuard et le principe Checks-Effects-Interactions.

### tx.origin

Le détecteur `tx-origin` a identifié l'utilisation de `tx.origin` dans `TxOriginVault.sol`.

Cette détection confirme le risque associé à l'utilisation de l'origine de la transaction pour contrôler les autorisations.

La version sécurisée utilise `msg.sender`.

### Locked Ether

Le détecteur `locked-ether` a signalé plusieurs contrats, notamment les deux contrats DEX et les contrats de signature.

Ces contrats peuvent recevoir de l'ETH sans disposer d'une fonction permettant de le retirer.

Cette détection constitue une limite connue de l'implémentation pédagogique actuelle. Les contrats concernés ne doivent pas être considérés comme prêts pour un déploiement en production.

### Timestamp

Slither a signalé l'utilisation de `block.timestamp` dans `SecureDEX.sol`.

Cette variable est utilisée pour vérifier le paramètre `deadline` d'un échange.

Il s'agit d'un avertissement à prendre en considération dans la conception des applications dépendant du temps. Il ne signifie pas automatiquement que le mécanisme de délai est exploitable.

## 7.5 Limites de l'analyse statique

Slither ne détecte pas nécessairement toutes les vulnérabilités.

Dans EtherShield, le scénario de Front-running n'a pas été directement identifié par l'analyse statique. Sa démonstration repose principalement sur les tests Foundry qui reproduisent la modification préalable des réserves.

De même, les problèmes de contrôle d'accès et de rejeu de signature ont nécessité des tests et une analyse logique complémentaires.

Cela montre qu'un audit efficace doit combiner plusieurs méthodes :

- Analyse statique avec Slither.
- Tests dynamiques avec Foundry.
- Analyse manuelle du code.
- Vérification des mécanismes de protection.

## 7.6 Conclusion de l'audit

L'utilisation de Slither a permis d'identifier plusieurs problèmes et pratiques à risque dans les contrats du laboratoire.

Les résultats ont été enregistrés dans des fichiers de rapport afin de conserver une trace des analyses réalisées.

L'analyse statique complète les tests automatisés, mais ne remplace pas une vérification approfondie du comportement des Smart Contracts.

# 8. Analyse comparative des contrats

## 8.1 Objectif de la comparaison

Cette section compare les contrats volontairement vulnérables et leurs versions sécurisées.

L'objectif est de mettre en évidence les différences de conception, les protections introduites et les résultats obtenus lors des tests automatisés.

## 8.2 Tableau comparatif

| Vulnérabilité | Version vulnérable | Version sécurisée | Protection |
|---|---|---|---|
| Reentrancy | ReentrancyVault.sol | SafeVault.sol | ReentrancyGuard et Checks-Effects-Interactions |
| Access Control | VulnerableAccessControl.sol | SecureAccessControl.sol | Ownable et onlyOwner |
| tx.origin | TxOriginVault.sol | MsgSenderVault.sol | Contrôle avec msg.sender |
| Signature Replay | VulnerableSignature.sol | SecureSignature.sol | Nonce, chainId et adresse du contrat |
| Front-running / MEV | VulnerableDEX.sol | SecureDEX.sol | minAmountOut et deadline |

## 8.3 Comparaison des comportements

### Reentrancy

La version vulnérable permet à un contrat malveillant de rappeler la fonction de retrait avant la mise à jour du solde.

La version sécurisée applique une protection contre la réentrée et modifie l'état avant l'appel externe.

### Access Control

La version vulnérable permet à un utilisateur non autorisé de modifier le propriétaire.

La version sécurisée réserve cette opération au propriétaire grâce au mécanisme Ownable d'OpenZeppelin.

### tx.origin

La version vulnérable se base sur l'origine de la transaction pour autoriser une opération.

La version sécurisée vérifie l'appelant direct avec msg.sender, empêchant le scénario d'attaque par contrat intermédiaire testé dans le laboratoire.

### Signature Replay

La version vulnérable accepte une signature réutilisable lorsque les conditions de validation restent satisfaites.

La version sécurisée utilise un nonce et lie la signature au contexte du contrat et de la blockchain.

### Front-running / MEV

La version vulnérable ne fixe aucune quantité minimale de tokens à recevoir.

La version sécurisée utilise minAmountOut pour refuser un échange dont le résultat devient trop défavorable.

## 8.4 Synthèse des résultats expérimentaux

Les tests automatisés ont validé les scénarios suivants :

- Les attaques pédagogiques réussissent sur les contrats vulnérables.
- Les protections empêchent ou limitent les scénarios correspondants sur les contrats sécurisés.
- Les opérations légitimes prévues par les tests restent possibles sur les versions sécurisées.
- L'ensemble des 13 tests Foundry est réussi.

## 8.5 Apport des protections

L'étude montre qu'une conception sécurisée des Smart Contracts repose sur plusieurs principes complémentaires :

- Respecter l'ordre des opérations et éviter les appels externes dangereux.
- Appliquer un contrôle d'accès strict aux fonctions sensibles.
- Utiliser correctement les informations d'identification de l'appelant.
- Empêcher la réutilisation des signatures.
- Protéger les utilisateurs contre les variations défavorables des prix.
- Vérifier automatiquement les comportements attendus.

L'utilisation de bibliothèques reconnues telles qu'OpenZeppelin facilite l'intégration de mécanismes de sécurité éprouvés.

## 8.6 Conclusion

La comparaison entre les versions vulnérables et sécurisées constitue le cœur de la démarche pédagogique d'EtherShield.

Elle permet de démontrer concrètement les conséquences des erreurs de programmation et l'efficacité des mécanismes de protection testés.

Les résultats obtenus confirment l'intérêt de combiner le développement sécurisé, les tests automatisés et l'analyse statique pour améliorer la sécurité des Smart Contracts.

# 9. Limites du laboratoire

## 9.1 Limites de l'environnement expérimental

EtherShield est un laboratoire pédagogique exécuté dans un environnement local contrôlé. Il permet de reproduire plusieurs scénarios de vulnérabilité sans interagir avec des contrats ou des actifs réels.

L'utilisation d'Anvil et des comptes de test permet de limiter les expérimentations au réseau local.

Cependant, les résultats obtenus dans cet environnement ne représentent pas nécessairement tous les comportements observables sur le réseau Ethereum principal.

## 9.2 Limites des contrats

Les contrats développés sont destinés à l'apprentissage et à la démonstration des vulnérabilités.

Certaines fonctionnalités nécessaires à une application réelle ne sont pas implémentées.

En particulier, les contrats DEX utilisent un registre interne de soldes de tokens et ne constituent pas une implémentation complète basée sur ERC-20.

De plus, certains contrats peuvent recevoir de l'ETH sans disposer d'une fonction de retrait. Slither a notamment identifié cette situation avec le détecteur `locked-ether`.

Ces contrats ne doivent donc pas être utilisés en production.

## 9.3 Limites des tests Front-running

Le scénario Front-running reproduit l'effet de l'exécution préalable d'un échange qui modifie les réserves du DEX.

Toutefois, le test Foundry simule directement l'ordre des appels aux contrats. Il ne reproduit pas l'ensemble des mécanismes du mempool Ethereum, de la construction des blocs ou des stratégies MEV réelles.

L'expérience permet donc de démontrer l'impact économique de la modification des réserves, sans constituer une simulation complète de l'infrastructure MEV.

## 9.4 Limites de l'analyse Slither

Slither permet d'identifier plusieurs problèmes potentiels dans le code Solidity, mais ses résultats ne représentent pas une preuve exhaustive de sécurité ou d'insécurité.

Certaines vulnérabilités dépendent du contexte d'exécution et de la logique métier. Elles peuvent nécessiter des tests dynamiques ou une analyse manuelle.

L'absence de détection d'une vulnérabilité par Slither ne garantit donc pas l'absence de cette vulnérabilité.

## 9.5 Perspectives d'amélioration

Plusieurs améliorations peuvent être envisagées pour faire évoluer EtherShield :

- Ajouter des contrats ERC-20 réels pour les expérimentations DEX.
- Implémenter des mécanismes de retrait sécurisés et une meilleure gestion des réserves.
- Étudier plus en profondeur les scénarios MEV et les stratégies de sandwich attack dans un environnement local.
- Ajouter des tests de fuzzing et des tests d'invariants avec Foundry.
- Étudier d'autres vulnérabilités, notamment les erreurs d'arrondi, les problèmes de logique métier et les attaques par déni de service.
- Ajouter des scripts de déploiement et des scénarios de démonstration automatisés.
- Améliorer la documentation technique et les rapports d'audit.

## 9.6 Conclusion

Les limites identifiées montrent que le laboratoire constitue une base pédagogique et expérimentale plutôt qu'une solution destinée au déploiement de contrats financiers en production.

Les améliorations proposées permettraient d'approfondir l'analyse des risques et de renforcer les mécanismes de validation et de protection.

# 10. Conclusion générale et perspectives

## 10.1 Conclusion générale

Le projet EtherShield – Ethereum Smart Contract Security & Exploitation Lab a permis d'étudier plusieurs vulnérabilités importantes affectant les Smart Contracts développés sur la blockchain Ethereum.

À travers une approche pratique, le laboratoire a permis de concevoir des contrats volontairement vulnérables, de reproduire des scénarios d'exploitation dans un environnement local et de développer des versions sécurisées intégrant des mécanismes de protection adaptés.

Cinq catégories de vulnérabilités ont été étudiées : Reentrancy, Access Control, tx.origin, Signature Replay et Front-running / MEV.

L'utilisation de Foundry a permis d'automatiser les expérimentations et de vérifier le comportement des contrats. Les résultats obtenus lors de la dernière exécution globale ont confirmé la réussite de 13 tests, sans échec.

En complément, Slither a permis d'effectuer une analyse statique des contrats et d'identifier plusieurs problèmes et pratiques à risque. Cette analyse a également montré qu'un outil automatisé ne peut pas détecter à lui seul toutes les vulnérabilités, ce qui rend nécessaire la combinaison de plusieurs méthodes d'audit.

Ce projet a ainsi permis de mettre en pratique les principes du développement sécurisé en Solidity, de comprendre les conséquences de certaines erreurs de programmation et d'expérimenter différentes techniques de protection.

## 10.2 Compétences acquises

La réalisation d'EtherShield a permis de développer des compétences dans plusieurs domaines :

- Programmation de Smart Contracts avec Solidity.
- Compréhension du fonctionnement de l'EVM et des transactions Ethereum.
- Utilisation de Foundry pour la compilation et les tests automatisés.
- Reproduction contrôlée de scénarios d'exploitation.
- Utilisation de bibliothèques de sécurité OpenZeppelin.
- Analyse statique de contrats avec Slither.
- Gestion de versions avec Git et GitHub.
- Mise en place d'une intégration continue avec GitHub Actions.
- Documentation technique et rédaction de rapports d'audit.

## 10.3 Perspectives

Le projet peut être enrichi par l'ajout de nouveaux scénarios de vulnérabilité, l'intégration de tests de fuzzing et d'invariants, ainsi que le développement de contrats ERC-20 plus complets.

Une simulation plus approfondie des mécanismes MEV et du mempool pourrait également permettre d'étudier des scénarios plus proches des conditions réelles du réseau Ethereum.

Enfin, l'amélioration des mécanismes de gestion des fonds et l'ajout de scripts de déploiement permettraient de rendre le laboratoire plus complet.

En conclusion, EtherShield constitue une base expérimentale pour comprendre les risques de sécurité des Smart Contracts et appliquer des méthodes de développement et d'audit visant à les réduire.

# 11. Références et annexes

## 11.1 Documentation officielle

- Solidity Documentation : https://docs.soliditylang.org/
- Ethereum Documentation : https://ethereum.org/developers/docs/
- Foundry Book : https://book.getfoundry.sh/
- Slither Documentation : https://github.com/crytic/slither
- OpenZeppelin Contracts : https://docs.openzeppelin.com/contracts/

## 11.2 Dépôt du projet

Dépôt GitHub EtherShield :

https://github.com/MrBlackX28/ethershield

## 11.3 Outils utilisés

- Solidity 0.8.39
- Foundry / Forge / Anvil / Cast 1.11.0
- Slither 0.11.6
- OpenZeppelin Contracts 5.7.0
- Git et GitHub
- Visual Studio Code
- Windows 11

## 11.4 Annexes

Les annexes du projet comprennent :

- Les contrats vulnérables et sécurisés.
- Les tests Foundry de chaque vulnérabilité.
- Les rapports d'analyse Slither.
- Les résultats de compilation et d'exécution des tests.
- Les captures d'écran des expérimentations.
- L'historique des commits et les résultats de GitHub Actions.

