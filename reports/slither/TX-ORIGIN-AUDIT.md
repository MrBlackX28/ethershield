# EtherShield — Rapport d'audit TX.ORIGIN

## 1. Informations générales

- Projet : EtherShield
- Module : tx.origin Authentication
- Outil d'analyse : Slither 0.11.6
- Framework de test : Foundry
- Compilateur : Solidity 0.8.39
- Environnement : Blockchain Ethereum locale

## 2. Objectif

Étudier les risques liés à l'utilisation de tx.origin pour authentifier un utilisateur dans un smart contract Ethereum et démontrer pourquoi msg.sender est préférable pour vérifier l'appelant immédiat.

## 3. Contrats analysés

- `src/vulnerable/TxOriginVault.sol`
- `src/secure/MsgSenderVault.sol`

## 4. Vulnérabilité identifiée

**Nom :** Dangerous Usage of tx.origin

**Détecteur Slither :** `tx-origin`

**Fonction concernée :** `withdrawAll(address recipient)`

### Description

Le contrat vulnérable utilise `tx.origin` pour vérifier si l'utilisateur est propriétaire.

Lorsqu'un propriétaire appelle un contrat intermédiaire, puis que ce dernier appelle le coffre, tx.origin conserve l'adresse du propriétaire.

Le contrat intermédiaire peut ainsi déclencher une opération privilégiée au nom du propriétaire.

### Impact potentiel

Un contrat intermédiaire malveillant peut exploiter la confiance accordée à tx.origin et provoquer un retrait non autorisé des fonds du coffre.

## 5. Preuve d'exploitation

Le test Foundry `testTxOriginVaultAllowsIntermediateAttack()` démontre le scénario suivant :

1. Le propriétaire déploie le coffre avec 10 ETH.
2. Le propriétaire appelle un contrat intermédiaire.
3. Le contrat intermédiaire appelle `withdrawAll()`.
4. La vérification tx.origin réussit.
5. Les 10 ETH sont transférés à l'adresse de l'attaquant.

Résultat : l'exploitation réussit sur le contrat vulnérable.

## 6. Mesures correctives

Le contrat sécurisé `MsgSenderVault` utilise :

`require(msg.sender == owner, "Not authorized");`

Cette vérification contrôle l'appelant immédiat de la fonction.

Le contrat intermédiaire n'étant pas propriétaire, son appel est refusé.

## 7. Validation des corrections

Trois tests Foundry ont été exécutés :

- `testTxOriginVaultAllowsIntermediateAttack()` : PASS.
- `testMsgSenderVaultBlocksIntermediateAttack()` : PASS.
- `testMsgSenderVaultAllowsOwnerWithdrawal()` : PASS.

Résultat : 3 tests réussis, 0 échec.

## 8. Résultats Slither

Slither a analysé 10 contrats avec 102 détecteurs et identifié 9 résultats.

Le détecteur `tx-origin` a confirmé l'utilisation dangereuse de tx.origin dans `TxOriginVault`.

Les autres résultats concernent notamment la reentrancy du premier laboratoire, les contraintes Solidity, les appels bas niveau et les variables pouvant être immuables.

## 9. Conclusion

Ce laboratoire démontre que tx.origin ne doit pas être utilisé comme mécanisme d'authentification dans les fonctions sensibles d'un smart contract.

L'utilisation de msg.sender permet de vérifier l'appelant immédiat et bloque le scénario d'exploitation étudié.

Les tests Foundry et l'analyse Slither confirment la vulnérabilité et valident la correction.