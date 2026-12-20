# EtherShield — Rapport d'audit de sécurité

## 1. Informations générales

- **Projet :** EtherShield
- **Module :** Reentrancy
- **Outil d'analyse statique :** Slither 0.11.6
- **Compilateur Solidity :** 0.8.39
- **Framework de test :** Foundry
- **Environnement :** Blockchain Ethereum locale

## 2. Objectif

L'objectif de cet audit est d'identifier et d'analyser une vulnérabilité de type Reentrancy dans un contrat Solidity, puis de vérifier l'efficacité des mesures correctives appliquées dans une version sécurisée.

## 3. Contrats analysés

- `src/vulnerable/ReentrancyVault.sol`
- `src/secure/SafeVault.sol`

## 4. Vulnérabilité identifiée

**Nom :** Reentrancy ETH

**Détecteur Slither :** `reentrancy-eth`

**Contrat concerné :** `ReentrancyVault`

**Description :**

La fonction `withdraw()` effectue un transfert d'ETH vers une adresse externe avant de mettre à jour le solde de l'utilisateur.

Cet ordre d'exécution permet à un contrat malveillant de rappeler la fonction `withdraw()` avant la mise à jour du solde.

**Cause :**

L'interaction externe intervient avant la modification de l'état interne du contrat.

**Impact potentiel :**

Un attaquant peut retirer plusieurs fois les fonds associés à un solde initial et vider le coffre.

## 5. Preuve d'exploitation

Un test Foundry a démontré l'exploitation du contrat vulnérable.

- Dépôt de la victime : 10 ETH.
- Dépôt initial de l'attaquant : 1 ETH.
- Solde total avant attaque : 11 ETH.
- Solde après attaque : 0 ETH.

Résultat : l'attaque réussit sur le contrat vulnérable.

## 6. Mesures correctives

Le contrat `SafeVault` applique deux protections :

1. Mise à jour du solde avant le transfert externe (Checks-Effects-Interactions).
2. Utilisation du modificateur `nonReentrant` fourni par OpenZeppelin.

## 7. Validation des corrections

Les tests Foundry ont donné les résultats suivants :

- `testVulnerableVaultCanBeDrained()` : PASS.
- `testSafeVaultBlocksReentrancy()` : PASS.

Le contrat sécurisé conserve les 10 ETH de la victime et empêche la réentrée.

## 8. Résultats Slither

L'analyse ciblée a identifié :

- `reentrancy-eth` dans `ReentrancyVault`.
- `pragma` : différentes contraintes de versions Solidity.
- `low-level-calls` dans les deux contrats.

Les avertissements `low-level-calls` nécessitent une analyse contextuelle et ne prouvent pas à eux seuls une vulnérabilité exploitable.

## 9. Conclusion

L'expérience démontre l'impact d'une vulnérabilité Reentrancy dans un smart contract Ethereum.

La version vulnérable a été exploitée avec succès dans un environnement local contrôlé. La version sécurisée a résisté à la même tentative grâce à l'application du modèle Checks-Effects-Interactions et à l'utilisation de ReentrancyGuard.

Le laboratoire valide ainsi le cycle d'identification, d'exploitation, de correction et de vérification d'une vulnérabilité de smart contract.