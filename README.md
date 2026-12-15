# rehla
palier1:
![alt text](image-1.png)

palier2:


Réponse 1: 
L'avatar se colle juste à côté du texte au lieu d'être à droite. 
Sans Expanded, la Column ne prend pas toute la largeur disponible pour pousser l'avatar.

Réponse 2: 
Parce que StatelessWidget est immuable. Ses variables doivent être `final` et ne changent pas.

Réponse 3: 
- Colors.teal : Couleur fixe.
- cs.primary : Couleur dynamique qui change automatiquement avec la seedColor du thème.
![alt text](image-2.png)

palier3:

Réponse 1: 
L'image va couvrir le dégradé et le texte sera difficile à lire. 
Dans un Stack, les enfants sont superposés (le dernier est au premier plan).


Réponse 2: 
L'image perd ses coins arrondis et devient un rectangle carré.


Réponse 3: 
Pour réserver de l'espace à droite afin que le texte ne se superpose pas avec le bouton "Découvrir".

![alt text](image-3.png)

palier4:


Réponse 1: 
Parce que le Spacer a besoin de savoir qu'il y a un espace disponible fini pour s'étendre. Sans Expanded, la Column a une hauteur/largeur infinie ou non contrainte horizontalement.

Réponse 2: 
Aucune ligne de code à ajouter ! Il suffit d'ajouter la 7e destination dans le fichier `lib/data/destinations.dart` et la boucle `for` s'en chargera automatiquement.

![alt text](image-4.png)

palier5:

Réponse 1: 
À l'écran, rien ne change (la vue ne se met pas à jour). En mémoire, la variable _categorie change bien de valeur, mais Flutter n'est pas notifié qu'il doit redessiner (re-builder) l'interface.


Réponse 2: 
Pour qu'à chaque fois que setState() s'exécute et que l'écran se re-construit, la liste soit filtrée dynamiquement en fonction de la nouvelle valeur de   categorie.


Réponse 3: 
Parce que HeroBanner affiche une destination fixe (ici destinations.first) et n'a pas besoin de gérer d'état interne changeant lors du filtrage.

![alt text](image-5.png)

palier6:

![alt text](image-6.png)

palier7:

![alt text](image-7.png)




S4 Navigation

palier 2:
Q1:
Oui, le filtre est conservé.
HomeScreen reste dans la pile lorsque Navigator.push()
ouvre DetailScreen. Navigator.pop() retire DetailScreen
et affiche le même HomeScreen avec son état précédent.

Q2:
DetailScreen reçoit la destination à travers son constructeur.
Ce mécanisme réutilise le passage de données entre écrans
par les paramètres du constructeur, étudié dans le TP3.

Q3:
Sans clipBehavior, l'effet visuel du InkWell peut dépasser
les coins arrondis de la carte.
Clip.antiAlias permet de respecter la forme arrondie.

Palier 3:
![alt text](image-8.png)
Q1 :

_formKey.currentState!.validate() vérifie tous les champs du formulaire en exécutant leurs fonctions validator.

Elle renvoie true si tous les champs sont valides, sinon false. Les messages d'erreur s'affichent sous les champs incorrects.

Q2 :

inputFormatters contrôle la saisie pendant que l'utilisateur tape. Il empêche les lettres et limite le téléphone à 8 chiffres.

validator vérifie la valeur saisie lors de la validation du formulaire et affiche un message d'erreur si elle est incorrecte.

Q3 :

dispose() permet de libérer les ressources utilisées par les TextEditingController lorsque l'écran est détruit.

Cela évite de conserver inutilement des ressources en mémoire.

palier 4:
![alt text](image-9.png)
Q1 :
Le champ date est en readOnly pour empêcher l'utilisateur de saisir manuellement une date avec le clavier. Il doit choisir une date à partir du calendrier (showDatePicker). Cela garantit un format de date correct et évite les erreurs de saisie. Sans readOnly, l'utilisateur pourrait écrire une date incorrecte ou dans un format non valide.

Q2:
_total est un getter qui calcule automatiquement le prix total à partir du prix par personne et du nombre de voyageurs. Lorsque la formule change, setState() reconstruit l'interface et le getter est recalculé automatiquement avec la nouvelle valeur de _prixParPersonne. Il n'est donc pas nécessaire de mettre à jour _total

palier 5:
![alt text](image-10.png)
Q1:

La valeur de reservation est null, car l’utilisateur quitte l’écran sans valider le formulaire. 

Q2:
VS Code signale qu’on utilise le BuildContext après un await sans vérifier si le widget est toujours monté. Cela signifie que le widget peut avoir été supprimé pendant l’opération asynchrone.

Q3:
Il permet de fermer la boîte de dialogue (AlertDialog) et de revenir à l’écran précédent. Cela montre que Navigator.pop(context) permet de fermer la page ou le dialogue actuellement affiché.





S5 ConsomationAPI

palier 0:

![alt text](image-11.png)
![alt text](image-12.png)
![alt text](image-13.png)
![alt text](image-14.png)
![alt text](image-15.png)

1.

L'API retourne une réponse vide, car la destination demandée n'existe pas. Le code HTTP correspondant est 404 Not Found.

2.

C'est JSON Server qui génère automatiquement l'identifiant (id) lors de l'ajout d'une réservation. Flutter envoie uniquement les données de la réservation.

3.

Une requête GET sert à récupérer des données depuis le serveur. Les paramètres nécessaires peuvent être transmis dans l'URL. Une requête POST sert à envoyer de nouvelles données au serveur, donc elle utilise généralement un Body contenant les informations à enregistrer.

palier 2: 

1.

Le constructeur factory permet de créer et de retourner une instance de Destination à partir des données JSON. Il facilite la conversion des données reçues de l'API en objets Dart.

2.

Une erreur de type peut se produire, car "420" est une chaîne de caractères (String) alors que prix est un entier (int). Il faut convertir la valeur avec int.parse() ou int.tryParse().

3.
Parce que la récupération des données depuis l'API est asynchrone. Future représente un résultat disponible ultérieurement et List<Destination> représente la liste des destinations récupérées.


palier 3:
![alt text](image-16.png)

1.

On utilise late parce que _futureDestinations sera initialisée plus tard, dans initState(), avant son utilisation. Cela permet de déclarer la variable sans lui attribuer immédiatement une valeur.

2.

L'application ne gérerait pas correctement l'erreur de connexion. L'utilisateur pourrait voir un écran vide ou un comportement inattendu au lieu d'un message explicite indiquant que le chargement a échoué.

3.

Non. Les destinations sont déjà récupérées et stockées dans snapshot.data. Le changement de catégorie utilise setState() pour filtrer localement les données, sans envoyer une nouvelle requête à l'API.

palier 4:

![alt text](image-17.png)
1.
Pour éviter de dupliquer les données et réduire la taille de la requête.

2.
Le serveur risque de ne pas reconnaître les données comme du JSON et de ne pas les traiter correctement.

3.
Parce que l'utilisateur peut quitter l'écran pendant l'attente. mounted vérifie que le widget existe encore avant d'utiliser context ou setState.

---

TP 6 — 

Partie 1 — Créer une branche

Q1.

La branche `main` reste totalement intacte et fonctionnelle. Les modifications et erreurs éventuelles commises sur la branche `feature/favoris` sont complètement isolées. Tant que cette branche n'est pas fusionnée (`merge`) dans `main`, la branche `main` conserve son code stable d'origine sans aucun impact.

Partie 2 — 

Q1 :
Parce qu'il ne détient plus d'état mutable local (`State`). L'état est géré de manière globale par `FavorisModel`. Dès qu'une modification intervient et que `notifyListeners()` est appelé, `context.watch<FavorisModel>()` reconstruit le widget avec son nouvel affichage (cœur plein ou vide) sans nécessiter de `setState()`.

Q2 :
À chaque rechargement depuis json-server, de nouvelles instances de `Destination` sont créées en mémoire avec des adresses/références différentes. En stockant par clé `id` unique dans une `Map<String, Destination>`, on garantit l'unicité et la bonne identification de la destination, évitant les incohérences de comparaison d'objets en mémoire.

Q3 :
Le Hot Restart réinitialise totalement l'état de la machine virtuelle Dart (Dart VM) et remet la mémoire vive (RAM) à zéro. Comme les données du `FavorisModel` sont actuellement conservées uniquement en mémoire vive sans persistance (disque ou `shared_preferences`), elles sont remises à leur valeur initiale par défaut (vide).

Partie 4 — 

Q1 :

Parce que la branche `main` n'avait reçu aucun nouveau commit depuis la création de la branche `feature/favoris`. Git a donc pu intégrer facilement les modifications (historique linéaire / fast-forward ou merge sans divergence sur les mêmes lignes).

Q2:

Le code source comportera une erreur de syntaxe Dart (`SyntaxError`), car les marqueurs de conflit Git (`<<<<<<<`, `=======`, `>>>>>>>`) ne constituent pas du code Dart valide. En conséquence, l'application ne pourra pas compiler et `flutter run` échouera.

---

TP 7 — Rihla se souvient

Partie 1 

Q1 :
`shared_preferences` ne stocke nativement que des types de données primitifs (`int`, `double`, `bool`, `String`, `List<String>`). Il ne sait pas enregistrer directement des objets métier complexes comme `Destination`. On convertit donc chaque objet `Destination` en texte JSON avec `jsonEncode()` pour pouvoir sauvegarder une `List<String>`.

Q2 :
`FavorisModel()..charger()` utilise l'opérateur de cascade (`..`). Il crée l'instance de `FavorisModel`, déclenche l'exécution de la méthode `charger()` sur cette instance, puis renvoie l'objet `FavorisModel` lui-même (ce qui est requis par le paramètre `create` du Provider).
Avec `FavorisModel().charger()`, l'expression renverrait la valeur retournée par la méthode, soit un `Future<void>`, ce qui provoquerait une erreur de compilation car le Provider attend une instance de `FavorisModel`.

Q3 :
L'opération `charger()` est asynchrone (`await`). Les widgets de l'interface sont construits avant la fin de la lecture sur le disque. Si on oublie `notifyListeners()`, les données sont bien chargées dans la Map en mémoire, mais Flutter n'en est pas informé : l'interface ne se reconstruit pas et continue d'afficher 0 favori (cœurs vides, badge à 0) jusqu'à ce qu'un autre événement force un rafraîchissement.

Partie 2 — Un thème mémorisé

Suggestion IA modifiée ou rejetée :
Copilot a suggéré d'attendre l'écriture sur le disque (`await prefs.setBool(...)`) avant d'appeler `notifyListeners()` dans `basculerTheme()`.
Cette suggestion a été modifiée : on met à jour la variable `_sombre` et on appelle `notifyListeners()` immédiatement pour que l'interface bascule sans aucun délai perceptible, puis on sauvegarde dans `SharedPreferences` en arrière-plan.

Partie 3 — Le mode hors-ligne

Q1 :
Parce qu'une réponse HTTP avec un code d'erreur (ex. 404, 500) contient souvent un message d'erreur ou du HTML et non le JSON valide attendu. Si on mettait en cache avant la vérification du code de statut HTTP, on écraserait des données valides précédemment enregistrées par du contenu corrompu.

Q2 :
L'utilisateur voit l'écran d'erreur avec le texte « Impossible de charger les destinations » et le bouton « Réessayer ». Comme c'est la toute première ouverture sans connexion, aucun cache n'existe encore sur l'appareil (`prefs.getString(_cleCache)` retourne `null`), ce qui déclenche le `rethrow` et fait passer le `FutureBuilder` dans sa branche d'erreur.

Q3 :
`rethrow` relance l'exception interceptée dans le bloc `catch` en conservant sa pile d'appels d'origine. C'est le `FutureBuilder` dans `HomeScreen` qui récupère cette erreur via `snapshot.hasError`, ce qui lui permet d'afficher l'interface d'erreur et de proposer à l'utilisateur de réessayer.



