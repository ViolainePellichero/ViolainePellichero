Dans cette procedure, on lance la chaine de traitement en mode PI
dans ''_argo_decoder_conf.txt'', on a ajouté deux paramètres pour éviter l'erreur de lecture de configuration :
DIR_INPUT_JSON_FLOAT_DECODING_PARAMETERS_FILE = unused
GENERATE_NC_TRAJ = 0

On a également activé ces trois paramètres de test :
TEST058_CDOM = 1
TEST060_PAR = 1
TEST061_IRRADIANCE = 1

Puis dans matlab 3 repertoires de configuration sont à ajouter

racine = 'C:\Argo_float_chain_vincent_pi\decArgo_20261109_088a';

addpath(fullfile(racine, 'decArgo_soft', 'config'));
addpath(fullfile(racine, 'decArgo_soft', 'config', '_techParamNames'));
addpath(fullfile(racine, 'decArgo_soft', 'config', '_configParamNames'));

et les repertoires du decodeur
addpath(fullfile(racine, 'decArgo_soft', 'soft'));
addpath(genpath(fullfile(racine, 'decArgo_soft', 'soft')));

