<?php

namespace app\controllers;

use app\models\TourneeModel;
use Flight;

class TourneeController
{
    public static function formulaire(array $erreurs = [], array $old = [])
    {
        $db = Flight::db();
        Flight::render('Tournee_saisie.php', [
            'livreurs' => $db->fetchAll('SELECT * FROM livreurs ORDER BY nom'),
            'motos'    => $db->fetchAll('SELECT * FROM motos ORDER BY immatriculation'),
            'depots'   => $db->fetchAll('SELECT * FROM depots ORDER BY nom'),
            'zones'    => $db->fetchAll('SELECT * FROM zones ORDER BY nom'),
            'erreurs'  => $erreurs,
            'old'      => $old,
            'succes'   => isset($_GET['ok']),
        ]);
    }

    public static function enregistrer()
    {
        $r = Flight::request()->data;
        $t = [
            'livreur_id' => (int) $r->livreur_id,
            'moto_id'    => (int) $r->moto_id,
            'depot_id'   => (int) $r->depot_id,
            'zone_id'    => (int) $r->zone_id,
            // datetime-local donne "2026-12-14T08:00" : on remplace le T par un espace
            'debut'      => str_replace('T', ' ', $r->debut),
            'fin'        => str_replace('T', ' ', $r->fin),
            'recette'    => (float) $r->recette,
            'carburant'  => (float) $r->carburant,
        ];
        $erreurs = [];

        if($t['livreur_id'] === 0 || $t['moto_id'] === 0 || $t['depot_id'] === 0 || $t['zone_id'] === 0){
            $erreurs[]  = "Veuillez choisir un livreur , une moto , un depot et une zone ";
        }

        if(trim($t['debut']) === "" || trim($t['fin']) === ""){
            $erreurs[] = "Les dates de début et de fin sont obligatoires";
        }

        if($erreurs){
            self::formulaire($erreurs,$t);
            return;
        }

        $erreurs = TourneeModel::creer($t);
        if ($erreurs) {
            self::formulaire($erreurs, $t);
            return;
        }
        Flight::redirect('/tournees/nouvelle?ok=1');
    }
}
