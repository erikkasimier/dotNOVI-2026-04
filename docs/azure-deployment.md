# Les 5 – Azure Deployment – Ronde 2

## 1. Architectuur

De dotNOVI-applicatie maakt gebruik van GitHub Actions,
Azure Container Registry (ACR) en Azure Container Apps (ACA).

De CI/CD-pipeline bestaat uit de volgende onderdelen:

1. Code push naar GitHub.
2. Uitvoeren van ESLint en Jest-tests.
3. Controleren van de Docker-build.
4. Authenticatie bij Azure via OIDC.
5. Docker-image bouwen met de volledige commit-SHA.
6. Docker-image publiceren naar de private ACR.
7. Bestaande Azure Container App bijwerken.
8. Deployment automatisch verifiëren via HTTPS.

## 2. Azure-infrastructuur

| Onderdeel | Configuratie |
|---|---|
| Resource Group | rg-dotnovi-lab |
| Regio applicatie | North Europe |
| Container Registry | acrdotnoviblokbaard |
| Registry SKU | Basic |
| Autorisatiemodel | RBAC Registry Permissions |
| Registry admin | Uitgeschakeld (te controleren) |
| Container App | ca-dotnovi-lab |
| Container Environment | cae-dotnovi-lab |
| Workload profile | Consumption |
| CPU | 0.25 vCPU |
| Geheugen | 0.5 GiB |
| Min replicas | 0 |
| Max replicas | 1 |
| Target port | 3000 |
| Revision mode | Single |

Bovenstaande tabel beschrijft de beoogde configuratie.

Het Consumption-model en de ingestelde schaalgrenzen
beperken het resourcegebruik. De Basic ACR is voldoende
voor deze oefenomgeving.

## 3. Identiteiten en toegangsrechten

| Identiteit | Doel | Azure-rol | Scope | Waarom is deze rol nodig? |
|---|---|---|---|---|
| id-github-dotnovi | Images publiceren | AcrPush | ACR | Docker-images publiceren naar de eigen registry. |
| id-github-dotnovi | Registryconfiguratie uitlezen | Container Registry Configuration Reader and Data Access Configuration Reader | ACR | Registrygegevens uitlezen voor de ACR-login. |
| id-github-dotnovi | Applicatie bijwerken | Container Apps Contributor | Resource Group | Bestaande Container Apps binnen de oefenomgeving beheren. |
| id-github-dotnovi | Resources uitlezen | Reader | Resource Group | Azure-resourcegegevens binnen de oefenomgeving uitlezen. |
| System-assigned identity van ca-dotnovi-lab | Images ophalen | AcrPull | ACR | Private images ophalen zonder registrywachtwoorden. |

De GitHub Actions-identity gebruikt OpenID Connect (OIDC).
Hierdoor hoeft geen langdurig client secret in de
GitHub Actions-workflow te worden opgeslagen.

De Container App krijgt een eigen system-assigned managed
identity. Hierdoor blijven publicatie en het ophalen van
images gescheiden.

De bestaande Resource Group-rollen zijn overgenomen uit
de voorbereiding. De noodzaak en verdere beperking van
deze scopes worden bij de eindcontrole beoordeeld.

## 4. Herleidbaarheid van deployments

De volledige Git-commit-SHA wordt gebruikt als Docker-image-tag.

Deze SHA wordt tijdens de deployment ook beschikbaar
gemaakt via de environment variable APP_COMMIT_SHA.

De applicatie retourneert deze waarde via /version.

Hierdoor kunnen de GitHub Actions-run, de gepubliceerde
Docker-image en de draaiende applicatie met elkaar
worden vergeleken.

### Deploymentbewijs

| Controle | Deployment 1 | Deployment 2 |
|---|---|---|
| Commit-SHA | Nog invullen | Nog invullen |
| Image-tag in ACR | Nog invullen | Nog invullen |
| /version | Nog invullen | Nog invullen |
| GitHub Actions-run | Nog invullen | Nog invullen |
| Actieve revisie | Nog invullen | Nog invullen |
| /health/live | Nog invullen | Nog invullen |

### Health checks

Het endpoint /health/live controleert of de applicatie
actief is.

Het endpoint /health/ready kan HTTP 503 retourneren
omdat PostgreSQL nog niet is geconfigureerd, terwijl
de container en de HTTP-service correct functioneren.

## 5. Fouten en blokkeringen

### 5.1 Falende CI-controle

Nog invullen na uitvoering van de negatieve test.

### 5.2 Revisiestatus en logging

Nog invullen op basis van de daadwerkelijke
Azure-revisiestatus, console logs en system logs.

### 5.3 Foutscenario – Verkeerde target port

#### Verwachte fout

De Node.js-applicatie luistert op TCP-poort 3000.
Wanneer Azure Container Apps het inkomende verkeer
doorstuurt naar poort 80, kan de applicatie
onbereikbaar worden.

Wanneer ook de health probes naar de verkeerde poort
verwijzen, kunnen startup probes mislukken en kan de
nieuwe revisie problemen ondervinden bij activatie.

#### Onderzoek

Als eerste controleer ik:

- Networking > Ingress > Target port.
- De geconfigureerde containerpoort.
- De Startup-, Liveness- en Readiness-probes.
- De status van de actieve revisie.
- De Azure system logs en console logs.

#### Bevestigen van de oorzaak

Ik vergelijk de poort waarop de applicatie volgens
de console logs en applicatieconfiguratie luistert
met de ingress target port en de probe-instellingen.

Een verschil tussen deze poorten ondersteunt de diagnose.
Daarnaast controleer ik of de applicatie daadwerkelijk
is gestart en er geen image-pullproblemen aanwezig zijn.

#### Oplossing

Ik wijzig de ingress target port naar 3000 en controleer
of alle drie de TCP-health-probes eveneens poort 3000
gebruiken.

Vervolgens controleer ik de nieuwe revisie en test ik
via HTTPS of /health/live HTTP 200 retourneert.

#### Bron

Microsoft Learn:
https://learn.microsoft.com/en-us/azure/container-apps/troubleshoot-target-port-settings
