<?php
namespace app\models;

use Flight;

class TourneeModel{
    public static function verifier(array $t): array
    {
        $db = Flight::db();
        $erreurs = [];

        if ($t['fin'] <= $t['debut']) {
            $erreurs[] = "La fin doit être postérieure au début.";
        }

        if(substr($t['debut'],0,10) !== substr($t['fin'],0,10)){
            $erreurs[] = "La tournee doit commencer et finir le même jour";
        }

        // livreur et moto doivent exister
        if (!$db->fetchField('SELECT COUNT(*) FROM livreurs WHERE id = ?', [$t['livreur_id']])) {
            $erreurs[] = "Livreur introuvable.";
        }
        if (!$db->fetchField('SELECT COUNT(*) FROM motos WHERE id = ?', [$t['moto_id']])) {
            $erreurs[] = "Moto introuvable.";
        }

        // le couple (dépôt, zone) doit exister
        if (!$db->fetchField('SELECT COUNT(*) FROM distances WHERE depot_id = ? AND zone_id = ?',
                             [$t['depot_id'], $t['zone_id']])) {
            $erreurs[] = "Aucune distance définie pour ce dépôt et cette zone.";
        }

        // chevauchement moto
        if ($db->fetchField('SELECT COUNT(*) FROM tournees WHERE moto_id = ? AND debut < ? AND fin > ?',
                            [$t['moto_id'], $t['fin'], $t['debut']])) {
            $erreurs[] = "Cette moto a déjà une tournée sur cette période.";
        }

        // chevauchement livreur = changement de moto en cours de tournée
        if ($db->fetchField('SELECT COUNT(*) FROM tournees WHERE livreur_id = ? AND debut < ? AND fin > ?',
                            [$t['livreur_id'], $t['fin'], $t['debut']])) {
            $erreurs[] = "Ce livreur a déjà une tournée sur cette période (il ne peut pas changer de moto en cours de tournée).";
        }

        // moto en panne
        if ($db->fetchField('SELECT COUNT(*) FROM pannes
                             WHERE moto_id = ? AND debut_date <= DATE(?)
                               AND COALESCE(fin_date, "9999-12-31") >= DATE(?)',
                            [$t['moto_id'], $t['fin'], $t['debut']])) {
            $erreurs[] = "Cette moto est en panne pendant la tournée.";
        }

        return $erreurs;
    }

    public static function creer(array $t): array
    {
        $erreurs = self::verifier($t);
        if ($erreurs) {
            return $erreurs;
        }
        Flight::db()->runQuery(
            'INSERT INTO tournees (livreur_id, moto_id, depot_id, zone_id, debut, fin, recette, carburant)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
            [$t['livreur_id'], $t['moto_id'], $t['depot_id'], $t['zone_id'],
             $t['debut'], $t['fin'], $t['recette'], $t['carburant']]
        );
        return [];
    }
}