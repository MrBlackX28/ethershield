# EtherShield — Rapport d'audit Access Control

## 1. Informations générales

- Projet : EtherShield
- Module : Access Control
- Outil d'analyse statique : Slither 0.11.6
- Framework de test : Foundry
- Compilateur : Solidity 0.8.39
- Environnement : Blockchain Ethereum locale

## 2. Objectif

Identifier les défauts de contrôle d'accès dans les fonctions administratives d'un smart contract Ethereum et vérifier l'efficacité des mécanismes de protection.

## 3. Contrats analysés

- `src/vulnerable/VulnerableAccessControl.sol`
- `src/secure/SecureAccessControl.sol`

## 4. Vulnérabilité identifiée

**Nom :** Missing Access Control

**Contrat concerné :** VulnerableAccessControl

**Fonction concernée :** `changeOwner(address newOwner)`

### Description

La fonction `changeOwner()` permet de modifier le propriétaire du contrat sans vérifier l'identité de l'appelant.

Tout utilisateur peut donc prendre le contrôle du contrat en appelant cette fonction.

### Impact potentiel

Un utilisateur non autorisé peut devenir propriétaire et obtenir les privilèges administratifs associés.

## 5. Preuve d'exploitation

Le test Foundry `testVulnerableContractAllowsUnauthorizedOwnerChange()` démontre que Bob peut modifier le propriétaire initial Alice sans autorisation.

Résultat : l'exploitation réussit.

## 6. Mesures correctives

Le contrat `SecureAccessControl` utilise la bibliothèque OpenZeppelin Ownable.

Les protections appliquées sont :

- Initialisation du propriétaire avec `Ownable(msg.sender)`.
- Utilisation du modificateur `onlyOwner`.
- Transfert de propriété avec `transferOwnership()`.

Ces protections garantissent que seul le propriétaire actuel peut effectuer le transfert.

## 7. Validation des corrections

Trois tests Foundry ont été exécutés :

- `testVulnerableContractAllowsUnauthorizedOwnerChange()` : PASS.
- `testSecureContractBlocksUnauthorizedOwnerChange()` : PASS.
- `testSecureContractAllowsOwnerToTransferOwnership()` : PASS.

Résultat : 3 tests réussis, 0 échec.

## 8. Résultats Slither

Slither a analysé 8 contrats avec 102 détecteurs et retourné 4 résultats.

Les résultats concernent :

- Reentrancy ETH dans le module précédent.
- Différences de contraintes de versions Solidity.
- Utilisation d'appels bas niveau dans les contrats de coffre.

Le défaut de contrôle d'accès a été identifié par l'analyse du code et confirmé par les tests Foundry. Il n'a pas été automatiquement signalé par Slither.

## 9. Conclusion

Le laboratoire démontre qu'une fonction administrative dépourvue de contrôle d'accès peut permettre à un utilisateur non autorisé de prendre le contrôle d'un smart contract.

L'utilisation d'OpenZeppelin Ownable et du modificateur onlyOwner permet de corriger ce défaut.

La combinaison de l'analyse manuelle, des tests Foundry et de Slither permet une évaluation plus complète de la sécurité des smart contracts.