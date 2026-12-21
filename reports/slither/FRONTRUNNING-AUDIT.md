# Front-running / MEV — Security Audit

## 1. Objectif

Cet audit étudie l'impact du Front-running sur un échange décentralisé (DEX). L'objectif est de démontrer comment la modification de l'ordre d'exécution des transactions peut entraîner une perte économique pour un utilisateur.

## 2. Contrat vulnérable

Le contrat `VulnerableDEX.sol` implémente un échange ETH contre des tokens selon une formule Constant Product Market Maker.

La fonction `swapExactETHForTokens()` ne prévoit aucune limite minimale de tokens à recevoir.

Un participant peut donc modifier les réserves avant l'exécution de la transaction d'un autre utilisateur, ce qui entraîne une variation défavorable du prix.

## 3. Contrat sécurisé

Le contrat `SecureDEX.sol` introduit deux protections :

- `minAmountOut` : définit la quantité minimale de tokens que l'utilisateur accepte de recevoir.
- `deadline` : limite la durée de validité de la transaction.

Si la quantité calculée devient inférieure à `minAmountOut`, la transaction est annulée.

## 4. Tests Foundry

Trois tests ont été exécutés :

| Test | Résultat |
|---|---|
| testVulnerableDEXAllowsFrontRunning | PASS |
| testSecureDEXBlocksUnfavorableFrontRunning | PASS |
| testSecureDEXAllowsNormalSwap | PASS |

### Résultats expérimentaux

Quantité attendue par Alice : 906,61089388 tokens.

Quantité réellement reçue après l'échange préalable de Bob : 639,56986828 tokens.

Perte : environ 267,04102559 tokens, soit 29,45 %.

Ces résultats illustrent l'impact économique de la modification préalable des réserves.

## 5. Analyse Slither

Commande exécutée :

`slither . --exclude-dependencies`

Résultat global : 15 détections sur 22 contrats analysés avec 102 détecteurs.

Les résultats comprennent notamment :

- `reentrancy-eth` sur ReentrancyVault.
- `locked-ether` sur VulnerableDEX et SecureDEX.
- `tx-origin` sur TxOriginVault.
- `timestamp` sur SecureDEX.
- `pragma` concernant les différentes versions Solidity.
- `low-level-calls`.
- `immutable-states`.

Slither n'a pas identifié directement le scénario de Front-running. Cette limite montre l'importance des tests dynamiques Foundry.

## 6. Limites

Le laboratoire reproduit l'effet économique d'une modification de l'ordre des transactions. Il ne simule pas réellement le mempool Ethereum.

Les soldes de tokens sont internes aux contrats et ne correspondent pas à un véritable token ERC-20.

Les contrats ne disposent pas encore d'un mécanisme de retrait des réserves ETH. Cette fonctionnalité devra être étudiée avant une utilisation réelle.

## 7. Conclusion

Les expérimentations démontrent qu'un échange sans protection contre le slippage peut subir une exécution à un prix défavorable.

L'ajout de `minAmountOut` permet de rejeter les transactions lorsque le résultat ne respecte plus les conditions acceptées par l'utilisateur.

Ce module démontre l'importance de la protection contre le slippage et de la combinaison des tests Foundry avec l'analyse statique Slither.