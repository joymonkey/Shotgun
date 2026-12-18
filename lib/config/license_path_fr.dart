import 'license_path.dart';

/// French translations for state permit-to-license roadmaps.
const LicensePath massachusettsPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 16 ans avec accord parental. Réussissez l\'examen écrit.',
      details: [
        'Apportez preuve d\'âge, signature et justificatif de résidence au Massachusetts.',
        'Réussissez le test de vision et l\'examen de 25 questions.',
        'Un parent ou tuteur doit suivre une séance parentale de 2 heures.',
        'Terminez un programme certifié d\'éducation routière.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '40 heures supervisées et période de détention de 6 mois.',
      details: [
        'Au moins 6 heures devraient être effectuées de nuit.',
        'L\'accompagnateur doit avoir 21+ ans et 1+ an de permis.',
        'Interdiction de conduire de 0 h 00 à 5 h 00 sans parent ou tuteur.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réservez l\'examen pratique du RMV une fois heures et délai atteints.',
      details: [
        'L\'apprenti doit avoir au moins 16 ans et demi.',
        'Apportez le carnet signé et l\'attestation de votre parent.',
      ],
    ),
    LicenseStep(
      title: 'Permis Junior Operator (JOL)',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        'Interdiction de conduire de 0 h 30 à 5 h 00 sans parent ou tuteur.',
        '6 premiers mois : aucun passager de moins de 18 ans (hors famille immédiate) sans conducteur de 21+ ans.',
        'Sanctions plus sévères pour excès de vitesse et autres infractions.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Converti automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath californiaPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 15½ ans avec formation et accord parental.',
      details: [
        'Terminez ou inscrivez-vous à un cours de conduite approuvé par le DMV.',
        'Réussissez les examens théorique et visuel au DMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (10 de nuit) et délai de 6 mois.',
      details: [
        'Effectuez 6 heures de conduite avec un moniteur professionnel.',
        'L\'accompagnateur doit être un parent/tuteur ou conducteur CA de 25+ ans.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réservez l\'examen pratique du DMV dès 16 ans.',
      details: [
        'Apportez la preuve des 50 heures, des 6 mois et de la formation pratique.',
      ],
    ),
    LicenseStep(
      title: 'Permis provisoire',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        '12 premiers mois : interdiction de conduire de 23 h 00 à 5 h 00.',
        '12 premiers mois : aucun passager de moins de 20 ans sans adulte de 25+ ans.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath texasPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 15 ans après les heures théoriques de formation.',
      details: [
        'Réussissez les examens théorique et visuel du DPS.',
        'Apportez l\'accord parental et les justificatifs de résidence au Texas.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '30 heures supervisées (10 de nuit) et délai de 6 mois.',
      details: [
        'Inclut 14 heures d\'instruction pratique au volant.',
        'L\'accompagnateur doit avoir 21+ ans et 1+ an de permis valide.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Terminez le programme ITTD et passez l\'examen pratique dès 16 ans.',
      details: [
        'Visionnez la vidéo Impact Texas Teen Drivers (ITTD) dans les 90 jours avant l\'examen.',
        'Apportez votre carnet complété de 30 heures.',
      ],
    ),
    LicenseStep(
      title: 'Permis provisoire',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        'Interdiction de conduire de 0 h 00 à 5 h 00 (sauf travail, école ou urgence).',
        'Max. 1 passager de moins de 21 ans hors famille.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Converti à 18 ans.',
    ),
  ],
);

const LicensePath floridaPathFr = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 15 ans après le cours TLSAE.',
      details: [
        'Terminez le cours de 4 heures sur le code de la route et la prévention.',
        'Réussissez l\'examen théorique Classe E et le test visuel.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (10 de nuit) et délai de 12 mois.',
      details: [
        '3 premiers mois : de jour uniquement ; ensuite jusqu\'à 22 h 00.',
        'L\'accompagnateur doit être un conducteur de 21+ ans sur le siège avant.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Passez l\'examen pratique dès 16 ans une fois admissible.',
      details: [
        'Apportez l\'attestation parentale des 50 heures supervisées.',
      ],
    ),
    LicenseStep(
      title: 'Permis intermédiaire',
      summary: 'Des couvre-feux s\'appliquent à 16 et 17 ans.',
      details: [
        '16 ans : pas de conduite de 23 h 00 à 6 h 00 sans adulte de 21+ ans (ou travail).',
        '17 ans : pas de conduite de 1 h 00 à 5 h 00 sans adulte de 21+ ans (ou travail).',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath newYorkPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 16 ans avec accord parental et réussissez l\'examen écrit.',
      details: [
        'Réussissez les examens écrit et visuel du DMV.',
        'Des règles régionales s\'appliquent à NYC et Long Island.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (15 de nuit) et délai de 6 mois.',
      details: [
        'Suivez le cours pré-permis de 5 heures (ou une auto-école).',
        'Un parent/tuteur certifie les heures sur le formulaire MV-262.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réservez l\'examen pratique du NYSDMV une fois délai et heures atteints.',
      details: [
        'Apportez votre permis, le certificat de 5 heures et le MV-262 signé.',
      ],
    ),
    LicenseStep(
      title: 'Permis junior (DJ)',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        'Max. 1 passager de moins de 21 ans (hors famille immédiate).',
        'Limites nocturnes régionales dans l\'État de NY, Long Island et NYC.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Passe en Classe D à 18 ans (ou 17 ans avec formation agréée).',
    ),
  ],
);

const LicensePath pennsylvaniaPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 16 ans avec examen médical (DL-180) et accord parental.',
      details: [
        'Réussissez les examens théorique et visuel de PennDOT.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '65 heures supervisées (10 nuit, 5 mauvais temps) sur 6 mois.',
      details: [
        'Inclut 5 heures de conduite par mauvais temps.',
        'L\'accompagnateur doit avoir 21+ ans (ou parent, tuteur ou conjoint 18+).',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Planifiez l\'examen PennDOT après 6 mois et 65 heures.',
      details: [
        'Apportez l\'attestation parentale des 65 heures.',
      ],
    ),
    LicenseStep(
      title: 'Permis junior',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        'Interdiction de conduire de 23 h 00 à 5 h 00 (sauf travail ou bénévolat).',
        '6 premiers mois : max. 1 passager <18 hors famille ; max. 3 ensuite.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Passage à 18 ans (ou 17½ avec formation et dossier vierge).',
    ),
  ],
);

const LicensePath illinoisPathFr = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permis d\'instruction',
      summary: 'Demandez dès 15 ans en étant inscrit à un cours de conduite approuvé.',
      details: [
        'Réussissez les examens écrit et visuel du Secretary of State.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (10 de nuit) et délai de 9 mois.',
      details: [
        'L\'accompagnateur doit avoir 21+ ans et 1+ an de permis.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Passez l\'examen dès 16 ans après la formation et 9 mois.',
      details: [
        'Apportez votre carnet signé de 50 heures et le certificat de formation.',
      ],
    ),
    LicenseStep(
      title: 'Phase initiale du permis',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        'Couvre-feu : dim–jeu 22 h–6 h ; ven–sam 23 h–6 h.',
        '12 premiers mois : max. 1 passager <20 hors famille.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath ohioPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis temporaire (TIPIC)',
      summary: 'Demandez dès 15½ ans avec accord parental et réussissez l\'examen.',
      details: [
        'Réussissez les tests théorique et visuel du BMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (10 de nuit) et délai de 6 mois.',
      details: [
        'Terminez la formation (24 h de cours, 8 h de conduite).',
        'Un parent/tuteur doit signer une attestation notariée de 50 heures.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réussissez les tests de conduite et manœuvres du BMV dès 16 ans.',
      details: [
        'Apportez le certificat de formation et l\'attestation notariée de 50 h.',
      ],
    ),
    LicenseStep(
      title: 'Permis probatoire',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        '12 premiers mois : pas de conduite 0 h–6 h et max. 1 passager hors famille.',
        'Après 12 mois jusqu\'à 18 ans : pas de conduite 1 h–5 h sans parent.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath newJerseyPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 16 ans via une auto-école (ou dès 17 ans au MVC).',
      details: [
        'Réussissez les examens théorique et visuel du MVC.',
        'À 16 ans, exige 6 heures de conduite en auto-école.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (10 de nuit) et 6+ mois de pratique.',
      details: [
        'Il faut avoir au moins 17 ans pour passer l\'examen pratique.',
        'L\'accompagnateur doit avoir 21+ ans et 3+ ans de permis NJ.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réussissez l\'examen pratique du MVC dès 17 ans avec l\'attestation 50 h.',
      details: [
        'Le véhicule d\'examen doit disposer d\'un frein de secours accessible au centre.',
      ],
    ),
    LicenseStep(
      title: 'Permis probatoire',
      summary: 'Restreint pendant 1 an ; vignettes rouges GDL obligatoires sur les plaques.',
      details: [
        'Interdiction de conduire de 23 h 01 à 5 h 00.',
        'Max. 1 passager hors foyer sans présence d\'un parent ou tuteur.',
      ],
    ),
    LicenseStep(
      title: 'Permis de base (complet)',
      summary: 'Mise à niveau au MVC après 1 an de conduite probatoire (dès 18 ans).',
    ),
  ],
);

const LicensePath northCarolinaPathFr = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti Niveau 1',
      summary: 'Demandez dès 15 ans après un cours de conduite approuvé.',
      details: [
        'Réussissez les tests écrit, signalisation et vision du DMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '60 heures supervisées (10 de nuit) et délai de 9 mois.',
      details: [
        '6 premiers mois : conduite autorisée uniquement de 5 h 00 à 21 h 00.',
        'Après 6 mois : conduite à toute heure avec accompagnateur qualifié.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réussissez l\'examen du DMV dès 16 ans pour passer au Niveau 2.',
      details: [
        'Apportez votre carnet signé de 60 heures.',
      ],
    ),
    LicenseStep(
      title: 'Provisoire Niveau 2',
      summary: 'Conduite autonome avec couvre-feu et limite de passagers.',
      details: [
        'Pas de conduite de 21 h 00 à 5 h 00 (sauf travail ou bénévolat).',
        'Max. 1 passager de moins de 21 ans (hors famille immédiate).',
      ],
    ),
    LicenseStep(
      title: 'Provisoire complet Niveau 3',
      summary: 'Admissible après 6 mois sans infraction + 12 h supplémentaires (ou 18 ans).',
    ),
  ],
);

const LicensePath virginiaPathFr = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 15½ ans avec accord parental et réussissez l\'examen.',
      details: [
        'Réussissez l\'examen en deux parties (panneaux/code) et le test visuel.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '45 heures supervisées (15 de nuit) et délai de 9 mois.',
      details: [
        'Terminez l\'éducation routière (dont 7 séances pratiques).',
        'L\'accompagnateur doit avoir 21+ ans (ou membre de la famille de 18+).',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Passez l\'examen pratique dès 16 ans et 3 mois.',
      details: [
        'Apportez l\'attestation parentale de 45 heures et le certificat de formation.',
      ],
    ),
    LicenseStep(
      title: 'Permis provisoire',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        'Pas de conduite de 0 h 00 à 4 h 00 (exceptions travail/école).',
        '1re année : max. 1 passager <21 hors famille (max. 3 ensuite jusqu\'à 18 ans).',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath newHampshirePathFr = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Admissibilité à la pratique',
      summary: 'Le NH ne délivre pas de permis d\'apprenti ; la pratique commence à 15½ ans.',
      details: [
        'Accompagnement obligatoire par un adulte titulaire du permis de 25+ ans à l\'avant.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '40 heures supervisées (10 de nuit) plus formation approuvée.',
      details: [
        'La formation comprend 30 h théoriques, 10 h de conduite et 6 h d\'observation.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Demandez le permis Youth Operator dès 16 ans après la formation.',
      details: [
        'Réussissez les examens écrit, visuel et pratique du DMV ; apportez le carnet de 40 h.',
      ],
    ),
    LicenseStep(
      title: 'Permis Youth Operator',
      summary: 'Permis restreint pour les conducteurs de moins de 21 ans.',
      details: [
        'Moins de 18 ans : interdiction de conduire de 1 h 00 à 4 h 00.',
        '6 premiers mois : max. 1 passager <25 hors famille sans adulte de 25+ ans.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les limites prennent fin à 18 ans ; le statut Youth Operator à 21 ans.',
    ),
  ],
);

const LicensePath connecticutPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 16 ans avec accord parental et réussissez l\'examen de 25 questions.',
      details: [
        'Réussissez les examens théorique et visuel du DMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '40 heures supervisées (ou 30 avec auto-école) sur 6 mois.',
      details: [
        'Le délai est réduit à 4 mois en cas d\'inscription en auto-école.',
        'Terminez le cours Safe Driving de 8 h (incluant 2 h pour les parents).',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réservez l\'examen du DMV une fois heures, délai et cours terminés.',
      details: [
        'Apportez le carnet signé et le certificat Safe Driving.',
      ],
    ),
    LicenseStep(
      title: 'Permis restreint',
      summary: 'Règles strictes de passagers et couvre-feu à 16 et 17 ans.',
      details: [
        'Interdiction de conduire de 23 h 00 à 5 h 00.',
        '6 premiers mois : parents/moniteur uniquement ; mois 6–12 : famille immédiate.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin automatiquement à 18 ans.',
    ),
  ],
);

const LicensePath rhodeIslandPathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'instruction limité',
      summary: 'Demandez dès 16 ans après le cours de 33 heures.',
      details: [
        'Réussissez les examens théorique et visuel du DMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '50 heures supervisées (10 de nuit) et délai de 6 mois.',
      details: [
        'L\'accompagnateur doit avoir 21+ ans et 5+ ans de permis valide.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réussissez l\'examen du DMV dès 16½ ans avec carnet notarié de 50 h.',
      details: [
        'L\'attestation des heures doit être signée par un parent et notariée.',
      ],
    ),
    LicenseStep(
      title: 'Permis provisoire limité',
      summary: 'Permis restreint pendant 12 mois (ou jusqu\'à 18 ans).',
      details: [
        'Pas de conduite de 1 h 00 à 5 h 00 (sauf travail ou secours bénévole).',
        'Max. 1 passager de moins de 21 ans hors famille.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Admissible après 12 mois sans infraction (17½+) ou à 18 ans.',
    ),
  ],
);

const LicensePath mainePathFr = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 15 ans après un cours de conduite approuvé.',
      details: [
        'Réussissez les examens écrit et visuel du BMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '70 heures supervisées (10 de nuit) et délai de 6 mois.',
      details: [
        'L\'accompagnateur doit avoir 20+ ans et 2+ ans de permis valide.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réservez l\'examen du BMV dès 16 ans après 70 heures et 6 mois.',
      details: [
        'Apportez votre carnet signé de 70 heures.',
      ],
    ),
    LicenseStep(
      title: 'Permis intermédiaire',
      summary: 'Restreint pendant les 270 premiers jours (ou jusqu\'à 18 ans).',
      details: [
        'Interdiction de conduire de 0 h 00 à 5 h 00.',
        'Aucun passager <20 hors famille sans adulte de 20+ ans.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin après 270 jours (ou à 18 ans).',
    ),
  ],
);

const LicensePath vermontPathFr = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Demandez dès 15 ans avec accord parental et réussissez l\'examen écrit.',
      details: [
        'Réussissez les examens théorique et visuel du DMV.',
      ],
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: '40 heures supervisées (10 de nuit) et délai de 12 mois.',
      details: [
        'Terminez un cours de conduite approuvé.',
        'L\'accompagnateur doit être un parent, moniteur ou adulte de 25+ ans.',
      ],
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réussissez l\'examen du DMV dès 16 ans après le délai d\'un an.',
      details: [
        'Apportez le certificat de formation et le carnet signé de 40 heures.',
      ],
    ),
    LicenseStep(
      title: 'Permis Junior Operator',
      summary: 'Permis restreint pour les conducteurs de moins de 18 ans.',
      details: [
        '3 premiers mois : seul ou avec parent/moniteur uniquement.',
        'Mois 3–6 : famille immédiate uniquement ; complet après 6 mois.',
      ],
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Converti à 18 ans (sous réserve d\'un dossier sans infraction).',
    ),
  ],
);

const LicensePath genericPathFr = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Permis d\'apprenti',
      summary: 'Faites la demande auprès du DMV de votre État et réussissez l\'examen théorique.',
    ),
    LicenseStep(
      title: 'Conduite supervisée',
      summary: 'Enregistrez les heures requises avec un accompagnateur titulaire du permis.',
    ),
    LicenseStep(
      title: 'Examen pratique',
      summary: 'Réservez l\'examen pratique de votre État dès que vous êtes admissible.',
    ),
    LicenseStep(
      title: 'Permis provisoire',
      summary: 'La plupart des États délivrent un permis restreint avant 18 ans.',
    ),
    LicenseStep(
      title: 'Permis complet',
      summary: 'Les restrictions prennent fin avec l\'âge ou le temps. Vérifiez votre État.',
    ),
  ],
);

const Map<String, LicensePath> licensePathsFr = {
  'CA': californiaPathFr,
  'CT': connecticutPathFr,
  'FL': floridaPathFr,
  'IL': illinoisPathFr,
  'MA': massachusettsPathFr,
  'ME': mainePathFr,
  'NC': northCarolinaPathFr,
  'NH': newHampshirePathFr,
  'NJ': newJerseyPathFr,
  'NY': newYorkPathFr,
  'OH': ohioPathFr,
  'PA': pennsylvaniaPathFr,
  'RI': rhodeIslandPathFr,
  'TX': texasPathFr,
  'VT': vermontPathFr,
  'VA': virginiaPathFr,
};
