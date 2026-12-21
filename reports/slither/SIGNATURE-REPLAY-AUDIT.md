# Signature Replay — Audit de sécurité

## 1. Objectif

L'objectif de cet audit est d'étudier la vulnérabilité Signature Replay dans les smart contracts Ethereum et de vérifier l'efficacité des mécanismes de protection implémentés dans EtherShield.

## 2. Contrat vulnérable

Le contrat `VulnerableSignature.sol` permet de valider un paiement à partir d'une signature numérique.

La signature est calculée à partir du destinataire et du montant. Cependant, aucun nonce ni mécanisme d'invalidation n'est utilisé.

Un attaquant peut donc réutiliser une signature valide plusieurs fois, tant que le solde du signataire est suffisant.

## 3. Contrat sécurisé

Le contrat `SecureSignature.sol` introduit plusieurs mécanismes de protection :

- Utilisation d'un nonce pour empêcher la réutilisation d'une signature.
- Inclusion de l'adresse du contrat dans le message signé.
- Inclusion du Chain ID pour limiter les rejeux entre blockchains.
- Utilisation de la bibliothèque ECDSA d'OpenZeppelin pour vérifier la signature.

Après chaque utilisation valide, le nonce est incrémenté.

## 4. Tests Foundry

Deux tests ont été exécutés :

| Test | Résultat |
|---|---|
| testVulnerableSignatureCanBeReplayed | PASS |
| testSecureSignatureBlocksReplay | PASS |

Les tests démontrent que le contrat vulnérable accepte deux utilisations de la même signature, tandis que le contrat sécurisé rejette la deuxième tentative.

Résultat : 2 tests réussis, 0 échec.

## 5. Analyse Slither

Commande exécutée :

`slither . --exclude-dependencies`

Résultat global : 12 détections sur 20 contrats analysés avec 102 détecteurs.

Slither n'a pas identifié directement la vulnérabilité Signature Replay. Il a néanmoins signalé le détecteur `locked-ether` sur les deux contrats Signature, car ils acceptent des dépôts ETH sans proposer de fonction de retrait.

D'autres résultats concernent notamment `reentrancy-eth`, `tx-origin`, `pragma`, `low-level-calls` et `immutable-states`.

## 6. Limites et observations

Le contrat sécurisé constitue une démonstration pédagogique de la protection contre le rejeu. Les soldes sont gérés dans un registre interne : les tests ne réalisent pas de transferts réels d'ETH lors de `claim`.

Une version destinée à une utilisation réelle nécessiterait notamment une conception complète des autorisations de retrait, une gestion robuste des fonds et des tests de sécurité supplémentaires.

## 7. Conclusion

Les tests confirment que l'absence de nonce expose le contrat à une attaque par rejeu de signature.

L'ajout d'un nonce, combiné à la liaison de la signature au contrat et au réseau, permet de bloquer la réutilisation de la signature dans les scénarios testés.

Cette expérience montre l'importance de combiner les tests automatisés Foundry et l'analyse statique Slither.