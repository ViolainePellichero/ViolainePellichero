
# &#10004; Procédure de décodage des données Argo – Installation et mise à jour

## 1. Installation du décodeur IFREMER

### 1.1. Télécharger le décodeur
Le code source du décodeur a été téléchargé depuis SEANOE :

-   Page de téléchargement :
    <https://www.seanoe.org/data/00345/45589/#120353>
-   Identifiant de version téléchargée : `decArgo_20250516_076a`


### 1.2. Décompresser le package

Décompresser l'archive dans :

`C:\Argo_float_chain\`

Le répertoire du décodeur doit ainsi être accessible à l'emplacement :

`C:\Argo_float_chain\decArgo_20250516_076a\`

Conserver l'arborescence et les fichiers d'origine IFREMER.

### 1.3. Télécharger les _vio.m

Les 2 scripts lancement du décodeur et affichages visuels des profils décodés sont téléchargeables ici : 

<https://github.com/ViolainePellichero/ViolainePellichero/tree/main/02_Decodage_Argo/02_Scripts_MATLAB/AUTO>


## 2. Préparer l'arborescence de travail

Créer les répertoires complémentaires suivants (s'ils n'existent pas déjà).

### 2.1. Répertoires de données

À la racine `C:\Argo_float_chain\`, créer les 10 répertoires suivants:

```text
data/
├── cycle/
├── rsync_list/
└── output/
    ├── iridium/
    ├── log/
    ├── csv/
    ├── xml/
    ├── nc/
    └── tmp/
```

Les répertoires `cycle` et `rsync_list` accueilleront chacun des sous-répertoires correspondant aux IMEI des flotteurs.

### 2.2. Répertoire des scripts personnels

Créer :

`C:\Argo_float_chain\scripts_vio\`

Ce répertoire accueille les scripts MATLAB personnels de lancement et de contrôle de la chaîne de décodage.

### 2.3. Arborescence finale

L'organisation générale doit être la suivante :

```text
C:\Argo_float_chain\
│
├── decArgo_20250516_076a\
│   ├── decArgo_config_floats\
│   │   ├── json_float_info\
│   │   ├── json_float_meta_ir_sbd\
│   │   └── float_dm_buffer_lists\
│   │
│   ├── decArgo_soft\
│   │   ├── config\
│   │   └── soft\
│   │       └── util\
│   │           └── start_decode_vio.m
│   │
│   └── decoder_conf.json
│
├── data\
│   ├── cycle\
│   ├── rsync_list\
│   └── output\
│       ├── iridium\
│       ├── log\
│       ├── csv\
│       ├── xml\
│       ├── nc\
│       └── tmp\
│
└── scripts_vio\
    ├── Control_Argo_chain_multiple_vio.m
    └── Run_Argo_chain_multiple_vio.m
```

## 3. Déposer les nouvelles données

À chaque réception de nouvelles données, répartir les fichiers dans les répertoires suivants.

### 3.1. Informations sur les flotteurs (JSON)

Déposer les fichiers JSON d'informations sur les flotteurs dans :

`C:\Argo_float_chain\decArgo_20250516_076a\decArgo_config_floats\json_float_info`

<ins>Convention de nommage</ins> : `WMO_IMEI_info.json`

<ins>Exemple</ins> : `6903014_300234068508780_info.json`

### 3.2. Métadonnées des flotteurs (JSON)

Déposer les fichiers JSON de métadonnées Iridium SBD dans :

`C:\Argo_float_chain\decArgo_20250516_076a\decArgo_config_floats\json_float_meta_ir_sbd`

<ins>Convention de nommage</ins> : `WMO_meta.json`

<ins>Exemple</ins> : `6903014_meta.json`

### 3.3. Données Iridium SBD

Déposer les fichiers de données Iridium (`co_*.txt`) dans le sous-répertoire correspondant à l'IMEI :

`C:\Argo_float_chain\data\cycle\IMEI\`

<ins>Exemple</ins> : `C:\Argo_float_chain\data\cycle\300234068508780\`

**Attention :** les répertoires de données Iridium sont organisés par IMEI et non par numéro WMO.

### 3.4. Journaux de synchronisation RSYNC

Déposer les fichiers journaux de synchronisation (`rsync_*.txt`) dans le sous-répertoire correspondant à l'IMEI :

`C:\Argo_float_chain\data\rsync_list\IMEI\`

<ins>Exemple</ins> : `C:\Argo_float_chain\data\rsync_list\300234068508780\`

**Attention :** les répertoires de données RSYNC sont organisés par IMEI et non par numéro WMO.

## 4. Mettre à jour la configuration du décodeur

Ouvrir le fichier :

`C:\Argo_float_chain\decArgo_20250516_076a\decoder_conf.json`

Vérifier que les chemins d'accès correspondent à l'installation locale :

- Répertoire des informations flotteurs (`json_float_info`).
- Répertoire des métadonnées (`json_float_meta_ir_sbd`).
- Répertoire des données Iridium SBD (`data\cycle`).
- Répertoire des journaux RSYNC (`data\rsync_list`).
- Répertoires de sortie (`data\output`).

Conserver les autres paramètres du fichier de configuration d'origine IFREMER

## 5. Mettre à jour la liste des flotteurs à décoder

Ouvrir le fichier MATLAB :

`C:\Argo_float_chain\decArgo_20250516_076a\decArgo_soft\soft\util\start_decode_vio.m`

Mettre à jour la variable `wmoList` en ajoutant les numéros WMO des flotteurs à traiter.

<ins>Exemple</ins>:

```matlab
wmoList = [6902892 6903014];
```

Conserver les numéros WMO des flotteurs déjà présents si leurs données doivent également être redécodées.

## 6. Lancer le décodage

Ouvrir MATLAB et exécuter le script :

`C:\Argo_float_chain\scripts_vio\Run_Argo_chain_multiple_vio.m`

Ce script initialise les chemins du décodeur et lance `start_decode_vio`.

Le décodeur traite les flotteurs indiqués dans `wmoList`, à partir des données Iridium et des journaux RSYNC disponibles.

Ce script lance également `Control_Argo_chain_multiple_vio` qui permet de visualiser rapidement les profils de température et de salinité enregistrés par le flotteur donné.


## 7. Vérifier les résultats

À l'issue du traitement, contrôler les messages affichés dans la fenêtre de commande de la chaine de traitement et vérifier la présence des fichiers produits dans :

`C:\Argo_float_chain\data\output\nc`

Vérifier notamment :
- La création du répertoire correspondant à chaque numéro WMO.
- La présence des fichiers NetCDF de profils dans le sous-répertoire `profiles`.
- La présence des fichiers complémentaires.
- L'absence de messages d'erreur lors du décodage  &rArr; `C:\Argo_float_chain\data\output\log`



Les fichiers NetCDF produits sont ensuite disponibles pour les étapes de contrôle et d'exploitation des données Argo.
