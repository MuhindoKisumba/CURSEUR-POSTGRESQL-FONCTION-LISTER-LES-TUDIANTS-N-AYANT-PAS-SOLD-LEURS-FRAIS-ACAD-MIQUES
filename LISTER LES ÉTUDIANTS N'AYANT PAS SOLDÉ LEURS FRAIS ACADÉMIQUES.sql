/*****************************************************************************************
 CURSEUR POSTGRESQL
 FONCTION : LISTER LES ÉTUDIANTS N'AYANT PAS SOLDÉ LEURS FRAIS ACADÉMIQUES
 AUTEUR : MUHINDO KISUMBA Abdiel
******************************************************************************************/

CREATE OR REPLACE FUNCTION liste_etudiants_non_solde()
RETURNS VOID
LANGUAGE plpgsql
AS
$$
DECLARE

    v_matricule      VARCHAR(20);
    v_nom            VARCHAR(100);
    v_prenom         VARCHAR(100);
    v_total          NUMERIC(10,2);
    v_paye           NUMERIC(10,2);
    v_reste          NUMERIC(10,2);

    cur_non_solde CURSOR FOR
        SELECT
            e.matricule,
            e.nom,
            e.prenom,
            p.montant_total,
            p.montant_paye,
            (p.montant_total - p.montant_paye) AS reste
        FROM etudiant e
        JOIN paiement p
            ON e.id_etudiant = p.id_etudiant
        WHERE p.montant_paye < p.montant_total
        ORDER BY e.nom, e.prenom;

BEGIN

    OPEN cur_non_solde;

    LOOP

        FETCH cur_non_solde
        INTO v_matricule,
             v_nom,
             v_prenom,
             v_total,
             v_paye,
             v_reste;

        EXIT WHEN NOT FOUND;

        RAISE NOTICE 'Matricule : %', v_matricule;
        RAISE NOTICE 'Nom : % %', v_nom, v_prenom;
        RAISE NOTICE 'Montant total : %', v_total;
        RAISE NOTICE 'Montant payé : %', v_paye;
        RAISE NOTICE 'Reste à payer : %', v_reste;
        RAISE NOTICE '-----------------------------------------';

    END LOOP;

    CLOSE cur_non_solde;

END;
$$;