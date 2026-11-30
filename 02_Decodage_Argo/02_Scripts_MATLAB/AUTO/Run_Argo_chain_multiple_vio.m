

% ------------------------------------------------------------------------------
% Lancement de la chaine de decodage Argo pour plusieurs flotteurs
% Script personnel Violaine Pellichero
%
% Ce script lance start_decode_vio.m
% ------------------------------------------------------------------------------

% Chemin de l'installation du decodeur
decoderPath = 'C:/Argo_float_chain/decArgo_20250516_076a/decArgo_soft/soft';

% Ajout du decodeur et de ses sous-dossiers au chemin MATLAB
addpath(genpath(decoderPath));

% Lancement du decodage
start_decode_vio;


Control_Argo_chain_multiple_vio

