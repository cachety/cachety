# Cachety

[English](README.md) · **Français** · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Nederlands](README.nl.md) · [Bahasa Indonesia](README.id.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [日本語](README.ja.md) · [简体中文](README.zh.md)

**Filigranez vos papiers d'identité et documents sensibles sans qu'ils quittent jamais votre appareil.**

Cachety ajoute un filigrane à vos PDF et à vos photos (carte d'identité, passeport, fiche de paie, avis d'imposition, relevé bancaire) entièrement dans votre navigateur. Aucun fichier n'est jamais envoyé : il n'existe d'ailleurs aucun serveur capable d'en recevoir un. C'est gratuit, sans compte, sans pistage, et open source.

### 👉 À utiliser tout de suite : **[cachety.com](https://cachety.com)**

Disponible en English, Français, Español, Português, Deutsch, Nederlands, Bahasa Indonesia, العربية, فارسی, 日本語 et 简体中文.

![Cachety : un PDF filigrané dans le navigateur](docs/preview.png)

## Pourquoi Cachety existe

On nous demande sans cesse des copies de nos papiers : pour louer un appartement, commencer un nouveau travail, ouvrir un compte en banque. Une fois envoyée, une copie sans protection peut servir à n'importe quoi, y compris à une usurpation d'identité. Un filigrane qui indique à quoi sert la copie, à qui elle est destinée et la date la limite à cet usage précis. C'est exactement ce que recommande [Cybermalveillance.gouv.fr](https://www.cybermalveillance.gouv.fr), le dispositif national d'assistance aux victimes de cybermalveillance.

La plupart des outils de filigrane en ligne le font en envoyant votre pièce d'identité sur leurs serveurs. Pas Cachety.

## Utilisez la version en ligne : c'est la meilleure solution

Rien à installer, rien à compiler. **[cachety.com](https://cachety.com)** est la version que nous recommandons à tout le monde :

- **Tout aussi confidentielle.** Même en ligne, vos fichiers ne quittent jamais votre appareil : la page fait tout le travail dans votre navigateur, et il lui est techniquement interdit d'envoyer des données où que ce soit. Vérifiez-le vous-même : ouvrez la page, passez en mode avion, et filigranez un document.
- **Mieux protégée.** Le site officiel est servi avec l'ensemble des en-têtes de sécurité (protection contre le clickjacking, HSTS, isolation cross-origin, Content-Security-Policy stricte page par page). Une copie hébergée soi-même sur un serveur web basique en oublie souvent une partie.
- **Toujours à jour.** Correctifs de sécurité et améliorations vous parviennent à votre prochaine visite, sans rien à mettre à jour.
- **Rapide partout.** Servie depuis un CDN mondial, elle s'ouvre vite où que vous soyez, et fonctionne hors connexion une fois chargée.
- **Agréable sur tous les appareils.** Fonctionne sur ordinateur, iPhone et Android. Ajoutez-la à votre écran d'accueil comme une appli ; sur Android, partagez un fichier directement vers Cachety.
- **Aide comprise.** Une visite guidée montre aux nouveaux venus par où commencer, et des guides pratiques expliquent les situations courantes.

L'auto-hébergement reste possible et pleinement pris en charge (voir plus bas), pour les organisations qui en ont besoin.

## Fonctionnalités

- **PDF et images :** JPG, PNG, WebP, GIF, BMP, AVIF et photos d'iPhone (HEIC). Un fichier ou plusieurs à la fois (jusqu'à 200 Mo par fichier, 500 pages par PDF).
- **Filigrane sur toute la page**, fondu dans l'image. Impossible de l'effacer en modifiant simplement le PDF, et sa disposition varie d'une copie à l'autre. Choix de la police, de la taille, de la couleur, de l'opacité et d'un effet de vague.
- **Trois étapes simples :** votre document, son usage et son destinataire, puis l'aperçu et le téléchargement. Le texte du filigrane est rédigé pour vous (« usage, destinataire, date », avec des exemples prêts à l'emploi) et reste librement modifiable.
- **Données cachées retirées :** texte sélectionnable, métadonnées et position GPS des photos. Chaque page est reconstruite à partir de ses pixels.
- **Masquage :** noircissez un IBAN, un numéro fiscal ou une photo. Le contenu est réellement supprimé, pas seulement recouvert.
- **Zones suggérées :** sur un PDF qui contient du texte, Cachety repère les IBAN, numéros de carte, de sécurité sociale, fiscaux ou d'identité, sur votre appareil, et masque d'un geste ceux que vous choisissez. Il ne masque jamais rien de lui-même, et il peut en oublier (photos, documents numérisés, codes-barres) : la page le dit.
- **Copies traçables :** ajoutez `{code}` au texte et chaque copie reçoit sa propre référence courte, listée après le téléchargement pour que vous la conserviez.
- **Plusieurs destinataires :** une copie par destinataire (jusqu'à 20), chacune à son nom, en un seul téléchargement.
- **Mot de passe :** chiffrement PDF AES-256 (PDF 2.0). Cocher « Verrouiller avec un mot de passe » crée un mot de passe facile à lire de 12 mots aléatoires (132 bits, liste de mots BIP39) ; votre propre mot de passe ou un mot de passe aléatoire de 256 bits restent disponibles. Effacement automatique du presse-papiers.
- **Taille du fichier affichée avant le téléchargement**, avec « Réduire la taille » (10, 5, 2 ou 1 Mo) pour les sites de dépôt et les e-mails qui la limitent.
- **Un seul PDF** dans l'ordre de votre choix (glisser-déposer), ou une archive **ZIP**.
- **Fonctionne sur téléphone**, s'installe comme une appli, et fonctionne **hors connexion** une fois chargé.
- **11 langues**, avec mise en page de droite à gauche pour l'arabe et le persan, et des polices dédiées à chaque écriture.
- **Visite guidée** pour les nouveaux venus, proposée quand quelqu'un semble ne pas savoir par où commencer.
- **92 guides pratiques** pour les situations de tous les jours en France, au Royaume-Uni, en Allemagne, aux Pays-Bas, en Espagne et en Amérique latine, au Brésil, en Indonésie, dans le monde arabe, en Iran, au Japon et en Chine.
- **82 comparatifs vérifiés** avec d'autres outils de filigrane (FiligraneFacile, iLovePDF, Proton, Smallpdf, PDF24, Adobe Acrobat, KopieID et d'autres), et **55** avec des outils de signature (DocuSign, Youtrust, Adobe Acrobat, iLovePDF et Smallpdf, 5 par langue), sources à l'appui, y compris quand un autre outil est le meilleur choix.
- **Sur des sites partenaires :** les sites approuvés peuvent afficher l'outil de filigrane, l'outil de signature, l'outil Dossier ou plusieurs d'entre eux dans leurs pages (une iframe servie par cachety.com : le site qui l'accueille ne voit pas les documents). Voir [docs/embed.md](docs/embed.md) et [cachety.com/fr/partners](https://cachety.com/fr/partners).

## Signer un document

Cachety sait aussi signer un PDF, sur **[cachety.com/fr/sign](https://cachety.com/fr/sign)**. Dessinez votre signature avec le doigt, un stylet ou la souris, tapez votre nom, ou importez-en une photo. Ajoutez si vous le souhaitez la date, le lieu et une mention comme « Lu et approuvé », placez-la sur la page, et téléchargez un PDF signé.

- **Même promesse :** rien n'est envoyé. La page de signature a le même verrou réseau que l'outil de filigrane, et le test du mode avion y marche aussi. Votre signature n'existe que dans la mémoire de l'onglet et n'est jamais enregistrée.
- **Pages aplaties :** chaque page est reconstruite à partir de ses pixels. La signature ne peut pas être déplacée ou supprimée en modifiant le PDF, et le texte caché, les métadonnées et la position GPS des photos sont retirés. Le texte n'est plus sélectionnable dans la copie signée ; votre original reste intact.
- **Options :** parapher chaque page, ajouter un filigrane (usage, destinataire, date), réduire la taille, verrouiller avec un mot de passe (désactivé par défaut, pour que le destinataire puisse l'ouvrir), et garder l'empreinte SHA-256 de chaque fichier téléchargé.
- **PDF et photos**, plusieurs documents à la fois, sur ordinateur et sur téléphone, dans les 11 langues.

**Quelle valeur ?** Une signature posée ainsi est ce qu'on appelle couramment une *signature électronique simple*. Elle est en général acceptée pour les documents de tous les jours (dossier de location, attestation, devis, formulaire d'école ou d'association). Ce n'est pas une signature qualifiée : pas de certificat, pas d'horodatage, et rien qui prouve qui a signé. Quand une signature qualifiée, une mention écrite de votre main, un testament ou un acte devant notaire est exigé, ou quand l'autre partie impose une plateforme précise, utilisez l'outil demandé. Ceci n'est pas un conseil juridique.

## Un seul fichier à envoyer (Dossier)

Cachety sait aussi réunir vos documents en un seul PDF, sur **[cachety.com/fr/dossier](https://cachety.com/fr/dossier)**. Déposez des PDF et des photos, rangez les pages, tournez celles qui sont de travers, retirez celles qu'on ne vous demande pas, et téléchargez un PDF, ou un par section, sous la taille qu'un site accepte.

- **Même promesse :** rien n'est envoyé. Même verrou réseau que les autres outils, et le test du mode avion y marche aussi.
- **Page par page :** toutes les pages de tous les fichiers dans une seule grille. Faites glisser une page (ou Alt + flèches), tournez-la, retirez-la, annulez. Séparez le fichier en sections nommées pour obtenir un PDF par type de pièce.
- **Franc sur la taille :** choisissez 1, 2, 5 ou 10 Mo, ou une autre taille. Avant le téléchargement, l'outil dit si le fichier tient, s'il tient avec des pages un peu moins nettes, ou s'il est impossible de passer dessous en restant lisible, et quoi faire alors : séparer, retirer des pages, ou choisir une taille plus grande.
- **Photos de papiers :** placez quatre coins sur la feuille pour la redresser et la recadrer, blanchissez le fond, ou passez en noir et blanc.
- **Pages reconstruites :** chaque page devient une image, ce qui retire le texte caché, les métadonnées, les pièces jointes, les liens et la position GPS des photos. Le texte n'est plus sélectionnable, et un PDF qui ne contenait que du texte peut ressortir plus lourd.
- **En option :** un filigrane (désactivé par défaut), des zones masquées, un mot de passe, et l'empreinte SHA-256 du fichier téléchargé.

Il ne modifie pas un PDF, ne convertit pas les fichiers Word ou Excel, ne reconnaît pas le texte (OCR) et ne garde pas les pages d'origine telles quelles.

## Confidentialité dès la conception, et vérifiable

- Tout le traitement se fait dans le navigateur (pdf.js, canvas, pdf-lib). Les fichiers n'existent qu'en mémoire, sous forme d'objets `File`/`Blob`.
- La Content-Security-Policy fixe `connect-src 'self'` : le navigateur lui-même refuse toute requête vers un autre domaine, même si du code malveillant parvenait à s'exécuter.
- Aucun cookie, aucune statistique de visite, aucun script tiers, aucun compte. Seules les préférences d'affichage sont conservées dans `localStorage`. Les polices sont servies par le site lui-même.
- Chaque garantie est vérifiée par des tests automatiques lancés à chaque modification : CSP, absence de ressources externes, nettoyage des fichiers produits, et une tentative d'exfiltration simulée.

Modèle de menace complet, mesures et tests : **[docs/security.md](docs/security.md)**. Pour signaler une faille, voir **[SECURITY.md](SECURITY.md)**.

## Auto-hébergement

Inutile de faire confiance à notre déploiement : le site est un export statique que vous pouvez héberger vous-même.

Prérequis : [Bun](https://bun.sh).

```sh
git clone https://github.com/cachety/cachety
cd cachety
bun install
bun run build      # static export in out/
bunx serve out     # or any static file server
```

Le dossier `out/` peut être déposé tel quel sur n'importe quel hébergement statique. Chaque page embarque sa propre Content-Security-Policy dans une balise `<meta>`, si bien que le verrou réseau fonctionne même sans nos en-têtes HTTP. Pour obtenir la même protection que cachety.com, configurez aussi les en-têtes de `out/_headers`. Voir [docs/deploy.md](docs/deploy.md) pour Cloudflare Pages, GitHub Pages et d'autres serveurs.

### Avec Docker

Pour lancer Cachety sur votre propre machine, sans rien installer d'autre que Docker :

```sh
docker run --rm -p 127.0.0.1:8000:8080 ghcr.io/cachety/cachety
```

Ouvrez ensuite http://localhost:8000. Vous obtenez la dernière version de `main`, le même code que cachety.com ; les versions publiées sont listées sur la [page du paquet](https://github.com/cachety/cachety/pkgs/container/cachety). Pour construire l'image vous-même : `docker build -t cachety .`

L'image est prévue pour un usage local : `127.0.0.1` la garde hors de votre réseau. Elle envoie les en-têtes de sécurité fixes (`X-Frame-Options`, `X-Content-Type-Options`, `Referrer-Policy`, `Cross-Origin-Opener-Policy`), mais ni l'en-tête Content-Security-Policy ni HSTS : la CSP de la balise `<meta>` de chaque page garde le verrou réseau. Pour exposer Cachety publiquement, placez-la derrière votre propre proxy inverse HTTPS et configurez les en-têtes de `out/_headers`.

## Intégrer Cachety à votre site (partenaires)

Agences immobilières, plateformes RH, associations : les sites approuvés peuvent afficher l'outil complet dans leurs pages, pour que ceux qui leur envoient des documents les filigranent sur place.

- **Privé par conception :** l'outil tourne dans un cadre servi par cachety.com. La page qui l'accueille, et tout script qu'elle contient, ne peut pas lire les documents. Ils ne quittent jamais l'appareil du visiteur.
- **Personnalisable :** motif et destinataire pré-remplis (le visiteur peut les modifier), couleur des boutons et langue. Seule la hauteur du cadre est transmise à la page.
- **Partenaires approuvés uniquement :** les sites autorisés sont listés dans [`partners.json`](partners.json). Le navigateur refuse tous les autres.
- **Gratuit**, comme le reste du projet. Un don est bienvenu s'il vous rend service.

**Comment devenir partenaire :** [ouvrez une demande](https://github.com/cachety/cachety/issues/new?template=partner.yml) avec l'adresse de votre site. Une fois approuvée et déployée, collez le code d'intégration :

```html
<iframe src="https://cachety.com/embed/fr#for=Dossier%20de%20location&to=Agence%20Martin"
        title="Cachety" loading="lazy" allow="clipboard-write"
        style="width: 100%; min-height: 640px; border: 0"></iframe>
```

Pour proposer aussi la signature, ajoutez `tools=sign` (signature seule) ou `tools=watermark,sign` (les deux, le visiteur passe de l'un à l'autre) au fragment, avec si besoin le lieu et la mention sous la signature déjà remplis : `#tools=watermark,sign&place=Lyon&note=Bon%20pour%20accord`.

L'outil Dossier s'obtient avec `tools=dossier` (seul ou avec les autres), avec si besoin une taille en Mo déjà choisie et des noms de sections : `#tools=dossier&size=5&sections=Identit%C3%A9,Fiches%20de%20paie,Avis%20d'imp%C3%B4t`.

La [page partenaires](https://cachety.com/fr/partners) génère ce code pour vous, avec un aperçu réel, le court script de hauteur automatique et un texte à reprendre. Détails techniques : [docs/embed.md](docs/embed.md).

## Développement

```sh
bun run dev        # development server
bun test           # unit tests and static security checks
bun run test:e2e   # browser suite (CHROMIUM_EXE=/path/to/chrome to use a local Chrome)
```

Technologies : Next.js (export statique), React, Tailwind CSS, PDF.js, pdf-lib, libheif.

- Textes de l'interface : `lib/i18n.tsx` (français, anglais, japonais, chinois) et `lib/locales/<lang>/strings.ts` (les autres langues).
- Textes du site : `lib/site-copy.ts` et `lib/locales/<lang>/site.ts`. Métadonnées des pages : `lib/site-meta.ts` et `lib/locales/<lang>/meta.ts`.
- Guides : `lib/guides/<lang>.ts`.
- Pages de comparatif (« Cachety vs X ») : `lib/compare/<lang>.ts`. Chaque affirmation sur un autre outil doit citer sa source (`sources`) et porter sa date de vérification (`checked`), et chaque page doit dire quand l'autre outil est le meilleur choix. Revérifiez ces faits régulièrement : les services évoluent.
- Les langues qui s'écrivent de droite à gauche utilisent les classes Tailwind logiques (`ms-`, `pe-`, `start-`, `end-`…) plutôt que `ml-`, `pr-`, `left-`, `right-`.

Toutes les langues doivent garder la même structure ; des tests le vérifient.

## Soutenir le projet

Cachety est gratuit et le restera. S'il vous a rendu service, vous pouvez [le soutenir sur GitHub Sponsors](https://github.com/sponsors/amirhmoradi). Les dons aident à payer le nom de domaine et les outils de développement, et surtout le temps que tout cela demande.

Il n'y a aucune publicité aujourd'hui. Le projet pourra un jour afficher quelques liens sponsorisés choisis à la main, dans le même esprit (outils de chiffrement, logiciels libres, partage sécurisé de documents). Les règles sont strictes et font partie de la promesse de confidentialité :

- clairement signalés comme sponsorisés ;
- servis depuis le domaine de Cachety lui-même (images et liens uniquement) : aucune régie publicitaire, aucun script tiers, aucun pixel de suivi ;
- jamais choisis ni affichés en fonction de ce que l'utilisateur met dans l'outil ;
- la Content-Security-Policy reste aussi stricte qu'aujourd'hui (`connect-src 'self'`).

## Crédits et licence

Cachety est un projet personnel, conçu et maintenu par **[Amir Moradi](https://amirmoradi.com)** en France.

C'est une version modifiée de **[Filigrane Local](https://github.com/KazeTachinuu/filigrane-local)** de Hugo Sibony (KazeTachinuu), lui-même une réécriture inspirée de **[Filigraneur](https://github.com/cyberclarence/filigraneur)** de CyberClarence. Merci à tous les deux. Voir [NOTICE](NOTICE) pour le détail.

Les mots de passe faciles à lire utilisent la **[liste de mots BIP39 en anglais](https://github.com/bitcoin/bips/blob/master/bip-0039/english.txt)** (licence MIT, © 2013 Marek Palatinus, Pavol Rusnak, Aaron Voisine, Sean Bowe).

Ce qui est prévu : **[ROADMAP.md](ROADMAP.md)**, également affiché sur [cachety.com/fr/roadmap](https://cachety.com/fr/roadmap).

Sous licence **GNU Affero General Public License v3.0** ([LICENSE](LICENSE)). Si vous proposez une version modifiée sous forme de service, l'AGPL vous oblige à en fournir le code source à vos utilisateurs.
