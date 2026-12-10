# my_first_app

Application Flutter qui affiche des cartes de profil (`ProfileCard`) dans une liste
défilante, avec un thème Material 3 généré à partir d'une couleur (`ColorScheme.fromSeed`).

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Structure du dépôt

```
my_first_app/
├── lib/
│   └── main.dart        # toute l'application (ProfileCard, liste, thème)
├── docs/
│   ├── exercise7_overflow.png   # exercice 7 : erreur de débordement
│   ├── exercise7_correction.png  # exercice 7 : après correction avec Expanded
│   └── exercise8_inspector.png    # exercice 8 : Flutter Inspector (taille et contraintes)
└── README.md
```

## Travail réalisé

| Exercice | Contenu | Où le trouver |
|----------|---------|---------------|
| 1 à 4 | Fonctions `price` et `findTown`, `where` / `map` / `fold`, classe `Product`|
| 6 | Liste de trois cartes avec `ListView.builder`, `Scaffold` et `AppBar` | `lib/main.dart` |
| 7 | Débordement provoqué (`Row` sans `Expanded`) puis corrigé avec `Expanded` | `exercise7_overflow.png`, `docs/exercise7_correction.png` |
| 8 | Flutter Inspector : taille et contraintes d'un widget | `docs/exercise8_inspector.png` |

### Captures d'écran

![Overflow](docs/exercise7_overflow.png)
![Overflow corrigé](docs/exercise7_correction.png)
![Inspecteur](docs/exercise8_inspector.png)

### Historique Git

Un commit après chaque étape qui fonctionne, par exemple :

- `(HEAD -> master) docs: add README to my_first_app`
- `Merge branch 'ancien-my-first-app`
- `Initial commit: LAB2_DART_FLUTTER`
- `(ancien-my-first-app) fix: resolve Row overflow using Expanded`
- `feat: display three cards with ListView.builder`

## Ce que j'ai appris et ce qui m'a bloqué

**Ce que j'ai appris.** Dans ce TP, j'ai appris les bases de Dart : les variables
(`final`, `const`), les fonctions avec paramètres nommés (`required`, valeur par défaut)
et la null safety, avec `String?` et l'opérateur `??` qui évite les plantages quand une
valeur est `null`. J'ai aussi compris comment `where`, `map` et `fold` permettent de
filtrer, transformer et additionner une liste, et comment `async` / `await` attend un
résultat sans bloquer l'application. Côté Flutter, j'ai compris que tout est widget et
que l'interface est un arbre de widgets : `Row` et `Column` placent les éléments, `Card`
et `Padding` les mettent en forme, et `ListView.builder` affiche une liste à partir de
données. J'ai retenu la règle des contraintes (« les contraintes descendent, les tailles
remontent ») et l'intérêt d'extraire un widget réutilisable comme `ProfileCard`. Enfin,
le thème Material 3 avec `ColorScheme.fromSeed` permet de changer toutes les couleurs de
l'application en modifiant une seule ligne.

**Ce qui m'a bloqué.** Mon premier blocage a été le code du `ProfileCard` : une
parenthèse ou un crochet mal refermé empêchait l'application de compiler. Il y a beaucoup
de niveaux imbriqués, donc j'ai appris à lire le message d'erreur (fichier, ligne,
colonne) et à vérifier l'indentation pour retrouver l'accolade manquante. Le deuxième
blocage a concerné les paramètres de la fonction `price` : j'avais d'abord utilisé des
paramètres positionnels, alors que l'énoncé demande des paramètres nommés avec `required`
; j'ai corrigé la fonction et mes appels (`price(unit: 10.0, quantity: 2)`). Enfin,
Git m'a affiché un avertissement sur le remplacement de LF par CRLF après `git add .`. Je
me suis demandé s'il s'agissait d'une erreur, mais j'ai compris que ce sont seulement des
fins de ligne différentes entre Linux et Windows et que le commit n'est pas affecté.
