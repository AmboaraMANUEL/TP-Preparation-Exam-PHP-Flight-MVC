Légende : souligné = clé primaire ; # = clé étrangère

- motos (<ins>id</ins>, immatriculation, marque)
- livreurs (<ins>id</ins>, nom, prenom)
- depots (<ins>id</ins>, nom, adresse)
- zones (<ins>id</ins>, nom)
- distances (<ins>#depot_id, #zone_id</ins>, distance_km)
- tournees (<ins>id</ins>, #livreur_id, #moto_id, #depot_id, #zone_id, debut, fin, recette, carburant)
- pannes (<ins>id</ins>, #moto_id, debut_date, fin_date)
- versements_minimum (<ins>#moto_id, effet_date</ins>, montant)
- parametres_salaire (<ins>effet_date</ins>, taux_atteint, taux_non_atteint)

Dans `tournees`, le couple (#depot_id, #zone_id) référence `distances`.
