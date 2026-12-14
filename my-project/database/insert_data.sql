INSERT INTO motos (immatriculation, marque) VALUES
                ('1895 TAA', 'Kawasaki'),
                ('1414 TAA', 'Yamaha'),
                ('5678 TBA', 'Honda'),
                ('9999 TAC', 'Suzuki');

INSERT INTO livreurs (nom, prenom) VALUES
                    ('Rakoto', 'Jean'),
                    ('Rabe', 'Hery'),
                    ('Rabezaka', 'Mika'),
                    ('Randria', 'Mino');
INSERT INTO depots (nom, adresse) VALUES
('Dépôt Isoraka', 'Isoraka, Antananarivo'),
('Dépôt Ankorondrano', 'Ankorondrano, Antananarivo');

INSERT INTO zones (nom) VALUES ('Analakely'), ('Ivandry'), ('Behoririka'), ('Soarano');

INSERT INTO distances (depot_id, zone_id, distance_km) VALUES
(1,1,3.5),(1,2,8),(1,3,4.5),(1,4,2.5),
(2,1,6),  (2,2,3),(2,3,5.5),(2,4,3.5);