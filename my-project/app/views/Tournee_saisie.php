<h1>Nouvelle tournée</h1>

<?php if (!empty($succes)): ?>
  <p style="color:green">Tournée enregistrée.</p>
<?php endif; ?>

<?php foreach ($erreurs as $e): ?>
  <p style="color:red"><?= htmlspecialchars($e) ?></p>
<?php endforeach; ?>

<form method="post" action="/tournees/nouvelle">
  <label>Livreur
    <select name="livreur_id" required>
      <?php foreach ($livreurs as $l): ?>
        <option value="<?= $l['id'] ?>" <?= ($old['livreur_id'] ?? '') == $l['id'] ? 'selected' : '' ?>>
          <?= htmlspecialchars($l['nom'] . ' ' . $l['prenom']) ?>
        </option>
      <?php endforeach; ?>
    </select>
  </label><br>

  <label>Moto
    <select name="moto_id" required>
      <?php foreach ($motos as $m): ?>
        <option value="<?= $m['id'] ?>" <?= ($old['moto_id'] ?? '') == $m['id'] ? 'selected' : '' ?>>
          <?= htmlspecialchars($m['immatriculation'] . ' - ' . $m['marque']) ?>
        </option>
      <?php endforeach; ?>
    </select>
  </label><br>

  <label>Dépôt de départ
    <select name="depot_id" required>
      <?php foreach ($depots as $d): ?>
        <option value="<?= $d['id'] ?>" <?= ($old['depot_id'] ?? '') == $d['id'] ? 'selected' : '' ?>>
          <?= htmlspecialchars($d['nom']) ?>
        </option>
      <?php endforeach; ?>
    </select>
  </label><br>

  <label>Zone de livraison
    <select name="zone_id" required>
      <?php foreach ($zones as $z): ?>
        <option value="<?= $z['id'] ?>" <?= ($old['zone_id'] ?? '') == $z['id'] ? 'selected' : '' ?>>
          <?= htmlspecialchars($z['nom']) ?>
        </option>
      <?php endforeach; ?>
    </select>
  </label><br>

  <label>Début
    <input type="datetime-local" name="debut" required
           value="<?= htmlspecialchars(str_replace(' ', 'T', $old['debut'] ?? '')) ?>">
  </label><br>

  <label>Fin
    <input type="datetime-local" name="fin" required
           value="<?= htmlspecialchars(str_replace(' ', 'T', $old['fin'] ?? '')) ?>">
  </label><br>

  <label>Recette (frais de livraison encaissés, Ar)
    <input type="number" name="recette" min="0" step="0.01" required
           value="<?= htmlspecialchars($old['recette'] ?? '') ?>">
  </label><br>

  <label>Carburant (montant, Ar)
    <input type="number" name="carburant" min="0" step="0.01" required
           value="<?= htmlspecialchars($old['carburant'] ?? '') ?>">
  </label><br>

  <button type="submit">Enregistrer</button>
</form>