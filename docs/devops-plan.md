# DevOps-plan – dotNOVI

## 1. Inleiding

Voor de applicatie dotNOVI heb ik een eerste DevOps-plan
opgesteld. Het doel hiervan is om het ontwikkelen, testen,
opleveren en beheren van de applicatie beter te organiseren
en waar mogelijk te automatiseren.

Per fase van de DevOps Lifecycle heb ik gekeken welke
tooling geschikt is en hoe ik deze kan toepassen binnen
dotNOVI.

## 2. DevOps Lifecycle

### 2.1 Plan – GitHub Issues

Ik maak gebruik van GitHub Issues om werkzaamheden,
verbeterpunten en fouten vast te leggen. Hierdoor kan ik
bijhouden welke werkzaamheden nog uitgevoerd moeten worden
en aan welke voorwaarden deze moeten voldoen.

### 2.2 Code – Git en GitHub

Voor het ontwikkelen en beheren van de broncode maak ik
gebruik van Git en GitHub. Hiermee kan ik wijzigingen
vastleggen, samenwerken met andere ontwikkelaars en
eerdere versies van de broncode terugvinden.

### 2.3 Build – Docker

Ik wil Docker gebruiken om de applicatie en de benodigde
afhankelijkheden te verpakken in een containerimage.
Hierdoor kan de applicatie op een consistente manier
worden uitgevoerd in verschillende omgevingen.

### 2.4 Test – Jest, Supertest en ESLint

Met Jest en Supertest wil ik automatisch controleren of
de functionaliteiten en API-endpoints correct werken.
Daarnaast gebruik ik ESLint om de kwaliteit van de
broncode te controleren.

### 2.5 Release – GitHub Container Registry

Ik wil GitHub Container Registry gebruiken om geteste
containerimages op te slaan en te voorzien van
versienummers. Hierdoor blijven verschillende versies
van de applicatie beschikbaar voor deployment.

### 2.6 Deploy – GitHub Actions

Met GitHub Actions wil ik het uitrollen van de applicatie
naar Microsoft Azure automatiseren. Hierdoor zijn minder
handmatige handelingen nodig en wordt de kans op fouten
tijdens het opleveren verkleind.

### 2.7 Operate – Microsoft Azure

Ik wil Microsoft Azure gebruiken als omgeving waarin
de applicatie draait. Binnen deze omgeving wil ik de
beschikbaarheid, configuratie en benodigde resources
van de applicatie beheren.

### 2.8 Monitor – Prometheus en Grafana

Met Prometheus wil ik meetgegevens over de werking en
prestaties van de applicatie verzamelen. Deze gegevens
wil ik met Grafana inzichtelijk maken, zodat problemen
en afwijkingen eerder kunnen worden opgemerkt.

## 3. Branchingstrategie

### 3.1 GitHub Flow

Voor dotNOVI kies ik voor GitHub Flow. Deze strategie
spreekt mij aan omdat deze relatief eenvoudig en
overzichtelijk is en goed aansluit op het werken
met CI/CD-pipelines.

Binnen deze strategie wordt voor iedere wijziging een
afzonderlijke branch aangemaakt. Hierdoor kunnen
ontwikkelaars aan verschillende functionaliteiten werken
zonder direct wijzigingen aan te brengen in de main-branch.

Wanneer een wijziging klaar is, wordt een Pull Request
aangemaakt. De wijziging kan vervolgens worden gecontroleerd,
getest en beoordeeld voordat deze wordt samengevoegd
met de main-branch.

### 3.2 Werkwijze

1. Werkzaamheden registreren in GitHub Issues.
2. Een afzonderlijke branch aanmaken.
3. De wijziging ontwikkelen en testen.
4. De wijziging vastleggen met een commit.
5. De branch naar GitHub pushen.
6. Een Pull Request aanmaken.
7. De wijziging controleren en beoordelen.
8. De wijziging samenvoegen met de main-branch.
9. De afgeronde werkzaamheden afsluiten.

## 4. Conventional Commits

Voor het vastleggen van wijzigingen wil ik gebruikmaken
van Conventional Commits. Hierdoor is aan de hand van
een commit message snel te herkennen wat voor soort
wijziging is uitgevoerd.

Voorbeelden:

- feat: add about endpoint
- fix: resolve database connection error
- docs: add devops plan
- test: add integration tests
- ci: add automated testing pipeline

## 5. Conclusie

Met dit DevOps-plan wil ik het ontwikkel- en
opleverproces van dotNOVI overzichtelijker, betrouwbaarder
en beter reproduceerbaar maken.

Door gebruik te maken van versiebeheer, automatische
tests, containerisatie, CI/CD en monitoring wil ik de
kans op fouten verkleinen en de kwaliteit van de
applicatie verbeteren.

Dit plan vormt een eerste opzet. Tijdens de volgende
lessen zal ik de gekozen tooling verder onderzoeken,
toepassen en waar nodig mijn keuzes aanpassen.