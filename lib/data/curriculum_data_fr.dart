import '../models/curriculum.dart';
import 'curriculum_data.dart';

/// French translations for the 6-phase driving curriculum and attributions.
const List<EducationalAttribution> curriculumAttributionsFr = [
  EducationalAttribution(
    title: "The Parent's Supervised Driving Program (Programme de conduite supervisée pour parents)",
    developer:
        'Safe Roads Alliance en collaboration avec les autorités d\'État (ex. : RMV du Massachusetts, DMV de Californie et DOT participants).',
    focus:
        '13 compétences clés au volant, progression par environnement et guide structuré d\'accompagnement parental.',
  ),
  EducationalAttribution(
    title: 'The 45-Hour Parent/Teen Driving Guide (Guide de 45 heures pour parents et jeunes)',
    developer:
        'Virginia Department of Education (VDOE) et Virginia Department of Motor Vehicles.',
    focus:
        'Listes de compétences détaillées au volant, objectifs d\'heures et critères progressifs de maîtrise.',
  ),
  EducationalAttribution(
    title: 'Normes administratives nationales d\'éducation routière des jeunes (NTDETAS)',
    developer:
        'Association of National Stakeholders in Traffic Safety Education (ANSTSE) et American Driver and Traffic Safety Education Association (ADTSEA).',
    focus:
        'Normes nationales d\'éducation routière, modèles d\'exploration visuelle IPDE et reconnaissance des dangers.',
  ),
];

const List<CurriculumPhase> curriculumPhasesFr = [
  // -------------------------------------------------------------
  // PHASE 1
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_1',
    phaseNumber: 1,
    title: 'Poste de conduite et bases à basse vitesse',
    environment: 'Stationnement vide ou grand espace dégagé (0–15 mph)',
    targetHoursMin: 3,
    targetHoursMax: 5,
    milestoneBadgeName: 'Maître du Poste',
    milestoneBadgeDescription:
        'A maîtrisé l\'ergonomie du poste, le dosage des pédales, la direction et le stationnement en case à basse vitesse.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_1_1',
        lessonNumber: '1.1',
        title: 'Ergonomie du poste et réglage des rétroviseurs',
        shortTitle: 'Poste et rétros',
        parentCoachingCue:
            'Laissez l\'apprenti tout régler sans votre aide. Vérifiez qu\'il peut enfoncer le frein à fond sans tendre complètement la jambe.',
        tasks: [
          CurriculumTask(
            id: 'task_1_1_1',
            title: 'Position du siège et de l\'appuie-tête',
            description:
                'Bassin calé au fond du siège, genou légèrement fléchi frein à fond, et 25–30 cm (10–12 po) entre la poitrine et l\'airbag du volant.',
          ),
          CurriculumTask(
            id: 'task_1_1_2',
            title: 'Réglage des rétroviseurs (angles morts)',
            description:
                'Orientez les rétroviseurs latéraux vers l\'extérieur jusqu\'à ce que la carrosserie disparaisse tout juste, réduisant les angles morts.',
          ),
          CurriculumTask(
            id: 'task_1_1_3',
            title: 'Tableau de bord et commandes secondaires',
            description:
                'Repérez sans aide essuie-glaces, dégivrage, feux de détresse, feux de route et frein de stationnement sans quitter la route plus d\'1 seconde.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'A besoin d\'aide pour régler le siège ou les rétroviseurs.',
          level2Description:
              'Règle siège et rétroviseurs seul ; trouve les commandes de base sur demande.',
          level3Description:
              'Effectue toute l\'installation avec aisance avant même de démarrer.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_2',
        lessonNumber: '1.2',
        title: 'Dosage des pédales et freinage précis',
        shortTitle: 'Pédales et freinage',
        parentCoachingCue:
            'Observez son pied droit. Le talon doit rester posé au plancher entre l\'accélérateur et le frein, en pivotant d\'une pédale à l\'autre.',
        tasks: [
          CurriculumTask(
            id: 'task_1_2_1',
            title: 'Pivot sur le talon',
            description:
                'Talon ancré au plancher devant la pédale de frein, pivotant vers l\'accélérateur sans soulever le talon.',
          ),
          CurriculumTask(
            id: 'task_1_2_2',
            title: 'Freinage progressif',
            description:
                'Appliquez ~70 % de pression au début puis relâchez légèrement juste avant l\'arrêt complet pour éviter l\'à-coup final.',
          ),
          CurriculumTask(
            id: 'task_1_2_3',
            title: 'Arrêt sur repère',
            description:
                'Arrêtez-vous en douceur avec le pare-chocs avant aligné sur une ligne peinte ou un cône.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Soulève toute la jambe pour freiner ; arrêts brusques par à-coups.',
          level2Description:
              'Pivote le pied sur le talon ; s\'arrête en douceur près de la ligne.',
          level3Description:
              'Réalise régulièrement des arrêts fluides, sans rebond, exactement sur le repère.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_3',
        lessonNumber: '1.3',
        title: 'Direction et trajectoire à basse vitesse',
        shortTitle: 'Direction et cap',
        parentCoachingCue:
            'Rappelez-lui de garder le regard haut. Il doit regarder vers où la voiture doit aller, pas le capot ni le pare-chocs.',
        tasks: [
          CurriculumTask(
            id: 'task_1_3_1',
            title: 'Position des mains et technique de volant',
            description:
                'Maintenez 9h15 ou 8h20 ; pratiquez le pousser-tirer et le chevauchement contrôlé sans croiser les mains en ligne droite.',
          ),
          CurriculumTask(
            id: 'task_1_3_2',
            title: 'Portée du regard',
            description:
                'Regardez 15+ mètres devant dans les virages plutôt que le bitume juste devant le véhicule.',
          ),
          CurriculumTask(
            id: 'task_1_3_3',
            title: 'Marche arrière droite et virages',
            description:
                'Reculez droit sur 30 m, main gauche à midi en regardant par-dessus l\'épaule droite ; effectuez des virages à 90° en reculant.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Croise maladroitement les bras ; fixe le capot ; louvoie en marche arrière.',
          level2Description:
              'Mouvements fluides ; garde le regard loin ; recule droit avec peu de corrections.',
          level3Description:
              'Placement des mains et regard impeccables ; maîtrise sereine à basse vitesse.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_4',
        lessonNumber: '1.4',
        title: 'Stationnement en case et gabarit',
        shortTitle: 'Stationnement',
        parentCoachingCue:
            'Apprenez-lui à vérifier dans les rétroviseurs latéraux la distance par rapport aux lignes une fois entré dans la place.',
        tasks: [
          CurriculumTask(
            id: 'task_1_4_1',
            title: 'Entrée en bataille (90°)',
            description:
                'Préparez l\'approche, utilisez un repère (rétroviseur aligné sur la première ligne) et centrez la voiture dans la case.',
          ),
          CurriculumTask(
            id: 'task_1_4_2',
            title: 'Stationnement en épi (45°)',
            description:
                'Approchez à 45° et centrez le véhicule du premier coup sans mordre sur les lignes.',
          ),
          CurriculumTask(
            id: 'task_1_4_3',
            title: 'Sécurisation à l\'arrêt',
            description:
                'Passer en Park -> Mettre le frein de stationnement -> Couper le contact -> Détacher la ceinture.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Garé de travers ou sur les lignes ; oublie le frein de stationnement.',
          level2Description:
              'Centré avec quelques corrections ; séquence d\'arrêt correcte.',
          level3Description:
              'Se gare proprement et centré du premier coup ; sécurise le véhicule automatiquement.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // PHASE 2
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_2',
    phaseNumber: 2,
    title: 'Rues résidentielles et circulation calme',
    environment: 'Quartiers résidentiels à 20–25 mph avec faible trafic',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Navigateur de Quartier',
    milestoneBadgeDescription:
        'A démontré le centrage de voie, l\'anticipation visuelle 12–15 s, les priorités aux 4-Way Stops, les demi-tours et le stationnement en pente.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_2_1',
        lessonNumber: '2.1',
        title: 'Placement sur la voie et anticipation visuelle',
        shortTitle: 'Voie et regard',
        parentCoachingCue:
            'Demandez-lui la couleur de la troisième voiture plus loin dans la rue. Cela l\'habitue à regarder 12–15 secondes devant.',
        tasks: [
          CurriculumTask(
            id: 'task_2_1_1',
            title: 'Centrage dans la voie (LP1)',
            description:
                'Maintenez le véhicule centré sans raser le trottoir ni dériver vers la ligne médiane.',
          ),
          CurriculumTask(
            id: 'task_2_1_2',
            title: 'Balayage visuel 12–15 secondes',
            description:
                'Scrutez 1 à 2 pâtés de maisons devant (ballons, portières, véhicules reculant, piétons, livreurs).',
          ),
          CurriculumTask(
            id: 'task_2_1_3',
            title: 'Gestion stable de la vitesse',
            description:
                'Maintenez 20–25 mph régulièrement sans fixer le compteur ni donner d\'à-coups.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Serre trop le trottoir ou le centre ; vitesse irrégulière (>5 mph) ; regard limité à 2 s.',
          level2Description:
              'Trajectoire centrée et vitesse stable ; repère les dangers tôt.',
          level3Description:
              'Conduite fluide et centrée avec une anticipation visuelle constante.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_2',
        lessonNumber: '2.2',
        title: 'Intersections et priorités de passage',
        shortTitle: 'Intersections',
        parentCoachingCue:
            'Rappelez : « Regarde gauche, centre, droite, puis gauche encore avant chaque intersection, même au feu vert. »',
        tasks: [
          CurriculumTask(
            id: 'task_2_2_1',
            title: 'Balayage Gauche-Centre-Droite-Gauche',
            description:
                'Mouvement actif de la tête à chaque croisement avant de s\'engager.',
          ),
          CurriculumTask(
            id: 'task_2_2_2',
            title: 'Priorité aux arrêts 4 voies (4-Way Stop)',
            description:
                'Identifiez l\'ordre d\'arrivée et cédez le passage à droite en cas d\'arrivée simultanée.',
          ),
          CurriculumTask(
            id: 'task_2_2_3',
            title: 'Intersections en T sans panneau',
            description:
                'Cédez la priorité en arrivant d\'une rue qui se termine vers une voie prioritaire.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Hésite aux 4-Way Stops ; oublie de balayer des yeux ; a besoin de rappels sur la priorité.',
          level2Description:
              'Observe bien les croisements ; applique correctement l\'ordre de priorité.',
          level3Description:
              'Anticipe les dangers aux intersections et décide vite et juste.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_3',
        lessonNumber: '2.3',
        title: 'Demi-tours en espace restreint',
        shortTitle: 'Demi-tour 3 temps',
        parentCoachingCue:
            'Lors d\'un demi-tour en 3 temps, insistez sur une vérification complète à 360° avant de passer la marche arrière.',
        tasks: [
          CurriculumTask(
            id: 'task_2_3_1',
            title: 'Demi-tour en 3 temps (en K)',
            description:
                'Contrôle 360° -> clignotant gauche -> traverser -> contrôle 360° -> marche arrière braquée à droite -> repartir.',
          ),
          CurriculumTask(
            id: 'task_2_3_2',
            title: 'Demi-tour en 2 temps avec allée',
            description:
                'Reculer dans une allée à droite ou entrer de face à gauche pour faire demi-tour en sécurité.',
          ),
          CurriculumTask(
            id: 'task_2_3_3',
            title: 'Demi-tours en impasse (cul-de-sac)',
            description:
                'Négociez les demi-tours circulaires en tenant compte des voitures garées.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Oublie le contrôle 360° avant de reculer ; touche le trottoir.',
          level2Description:
              'Réalise le demi-tour en sécurité sans toucher le trottoir en surveillant le trafic.',
          level3Description:
              'Manœuvre fluide, bien rythmée et parfaite conscience spatiale.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_4',
        lessonNumber: '2.4',
        title: 'Stationnement en bordure et en pente',
        shortTitle: 'Pentes et bordures',
        parentCoachingCue:
            'Règle simple : Montée avec trottoir = roues vers la gauche. Dans tous les autres cas en pente (descente ou montée sans trottoir), braquez les roues vers la droite.',
        tasks: [
          CurriculumTask(
            id: 'task_2_4_1',
            title: 'Stationnement en montée avec trottoir',
            description:
                'Braquez à fond à gauche, laissez le pneu s\'appuyer doucement contre le trottoir et serrez le frein de stationnement.',
          ),
          CurriculumTask(
            id: 'task_2_4_2',
            title: 'Descente ou montée sans trottoir',
            description:
                'Braquez à fond à droite vers l\'accotement pour que la voiture quitte la chaussée si les freins lâchent ; serrez le frein.',
          ),
          CurriculumTask(
            id: 'task_2_4_3',
            title: 'Séquence d\'immobilisation en pente',
            description:
                'Passer au Neutre -> Serrer le frein de stationnement pour retenir le poids -> Passer en Park.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Confond le sens des roues ; laisse tout le poids sur la boîte en Park.',
          level2Description:
              'Oriente correctement les roues ; applique bien le frein de stationnement en pente.',
          level3Description:
              'Applique automatiquement le bon protocole selon la pente et le trottoir.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // PHASE 3
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_3',
    phaseNumber: 3,
    title: 'Artères multivoies et zones commerciales',
    environment: 'Routes 30–45 mph à plusieurs voies, commerces et feux',
    targetHoursMin: 8,
    targetHoursMax: 10,
    milestoneBadgeName: 'À l\'aise en Trafic',
    milestoneBadgeDescription:
        'A maîtrisé les changements de voie SMOG, les feux complexes, les voies centrales de virage à gauche et le créneau.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_3_1',
        lessonNumber: '3.1',
        title: 'Changement de voie et protocole SMOG',
        shortTitle: 'Changements de voie',
        parentCoachingCue:
            'Clignotant d\'abord, puis rétroviseurs, puis contrôle d\'angle mort. Ne tournez pas le volant en tournant la tête !',
        tasks: [
          CurriculumTask(
            id: 'task_3_1_1',
            title: 'Exécution du protocole SMOG',
            description:
                'Signal (clignotant) -> Rétroviseur intérieur -> Rétroviseur extérieur -> Coup d\'œil par-dessus l\'épaule.',
          ),
          CurriculumTask(
            id: 'task_3_1_2',
            title: 'Maintien de la vitesse',
            description:
                'Gardez une allure régulière sans freiner ni ralentir pendant le déport latéral.',
          ),
          CurriculumTask(
            id: 'task_3_1_3',
            title: 'Arrêt du clignotant',
            description:
                'Coupez le clignotant dans les 3 secondes une fois bien installé dans la nouvelle voie.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Freine en changeant de voie ; dévie lors du contrôle d\'épaule ; oublie l\'angle mort.',
          level2Description:
              'Suit SMOG de façon fiable ; maintient sa vitesse pendant la manœuvre.',
          level3Description:
              'Changements de voie fluides et sûrs avec pleine conscience de l\'environnement.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_2',
        lessonNumber: '3.2',
        title: 'Feux complexes et règles de virage',
        shortTitle: 'Feux et virages',
        parentCoachingCue:
            'Pour un virage à gauche non protégé, gardez les roues droites en attendant dans le carrefour. En cas de choc arrière, vous ne serez pas projeté face au trafic.',
        tasks: [
          CurriculumTask(
            id: 'task_3_2_1',
            title: 'Virages à gauche protégés vs non protégés',
            description:
                'Distinguez flèche verte et feu vert plein ; cédez le passage au trafic en face et aux piétons.',
          ),
          CurriculumTask(
            id: 'task_3_2_2',
            title: 'Flèche jaune clignotante et attente',
            description:
                'Avancez prudemment roues droites ; tournez lorsque l\'intervalle est dégagé.',
          ),
          CurriculumTask(
            id: 'task_3_2_3',
            title: 'Virage à droite au feu rouge',
            description:
                'Arrêt complet avant la ligne -> vérifiez le passage piéton -> avancez pour voir -> cédez au trafic et aux demi-tours.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Braque les roues en attendant ; tourne au rouge sans arrêt complet.',
          level2Description:
              'Garde les roues droites en cédant ; vérifie la voie libre avant de tourner.',
          level3Description:
              'Anticipe les cycles de feux et évalue avec précision les intervalles.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_3',
        lessonNumber: '3.3',
        title: 'Voies centrales de virage à gauche (TWLTL)',
        shortTitle: 'Voie centrale',
        parentCoachingCue:
            'La voie centrale est une zone de transition, pas une voie de circulation. N\'y roulez pas sur plus de 30–45 m (100–150 pieds).',
        tasks: [
          CurriculumTask(
            id: 'task_3_3_1',
            title: 'Entrée dans la voie centrale partagée',
            description:
                'Signalez et engagez-vous 30–45 m avant le virage ; ajustez la vitesse en douceur.',
          ),
          CurriculumTask(
            id: 'task_3_3_2',
            title: 'Gestion des conflits',
            description:
                'Surveillez les véhicules en sens inverse entrant dans la même voie centrale.',
          ),
          CurriculumTask(
            id: 'task_3_3_3',
            title: 'Insertion depuis une rue latérale',
            description:
                'Utilisez la voie centrale comme zone tampon en sortant à gauche d\'un commerce ou d\'une allée.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'S\'engage trop tôt (>60 m) ; roule dans la voie centrale comme sur une voie normale.',
          level2Description:
              'Utilise bien la voie centrale et surveille le trafic opposé.',
          level3Description:
              'Entre et sort avec fluidité même dans un trafic dense.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_4',
        lessonNumber: '3.4',
        title: 'Maîtrise du créneau (stationnement parallèle)',
        shortTitle: 'Créneau',
        parentCoachingCue:
            'Alignez vos pare-chocs arrière à 60–90 cm du véhicule avant de braquer à fond à droite.',
        tasks: [
          CurriculumTask(
            id: 'task_3_4_1',
            title: 'Placement initial',
            description:
                'Placez-vous parallèle à 60–90 cm de la voiture de devant, pare-chocs arrière alignés ; clignotant actif.',
          ),
          CurriculumTask(
            id: 'task_3_4_2',
            title: 'Entrée à 45 degrés',
            description:
                'Reculez à 45° jusqu\'à ce que votre pare-chocs avant dégage la voiture de devant, puis redressez et braquez à fond à gauche.',
          ),
          CurriculumTask(
            id: 'task_3_4_3',
            title: 'Alignement au trottoir',
            description:
                'Redressez -> braquez à gauche -> placez la voiture à 15–30 cm du trottoir en 3 mouvements max.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Heurte le trottoir ou reste à >45 cm ; nécessite plusieurs essais.',
          level2Description:
              'Garé à moins de 30 cm du trottoir avec un léger ajustement.',
          level3Description:
              'Réussit un créneau propre du premier coup à 15–30 cm du trottoir.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // PHASE 4
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_4',
    phaseNumber: 4,
    title: 'Ronds-points, axes complexes et centre-ville',
    environment: 'Carrefours giratoires multivoies et rues à sens unique',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Spécialiste Urbain',
    milestoneBadgeDescription:
        'A maîtrisé les giratoires multivoies, la vigilance vélos/piétons et les ponts ou axes urbains restreints.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_4_1',
        lessonNumber: '4.1',
        title: 'Giratoires modernes et ronds-points multivoies',
        shortTitle: 'Ronds-points',
        parentCoachingCue:
            'Choisissez votre voie avant d\'entrer dans le rond-point. Ne changez jamais de voie à l\'intérieur !',
        tasks: [
          CurriculumTask(
            id: 'task_4_1_1',
            title: 'Céder le passage à l\'entrée',
            description:
                'Cédez au trafic circulant à gauche ; ne vous arrêtez pas dans l\'anneau une fois engagé.',
          ),
          CurriculumTask(
            id: 'task_4_1_2',
            title: 'Choix de voie',
            description:
                'Voie de droite pour la 1re ou 2e sortie ; voie de gauche/intérieure pour la 3e sortie ou un demi-tour.',
          ),
          CurriculumTask(
            id: 'task_4_1_3',
            title: 'Signalisation de sortie',
            description:
                'Mettez le clignotant droit dès que vous dépassez la sortie précédant la vôtre.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'S\'arrête dans l\'anneau ; change de voie à l\'intérieur ; oublie le clignotant de sortie.',
          level2Description:
              'Choisit la bonne voie ; cède correctement ; signale avant de sortir.',
          level3Description:
              'Franchit les giratoires multivoies avec fluidité et assurance.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_4_2',
        lessonNumber: '4.2',
        title: 'Dangers urbains, cyclistes et piétons',
        shortTitle: 'Urbain et piétons',
        parentCoachingCue:
            'Méfiez-vous de la « zone d\'emportiérage » le long des voitures garées. Laissez au moins 1 mètre au cas où une portière s\'ouvrirait.',
        tasks: [
          CurriculumTask(
            id: 'task_4_2_1',
            title: 'Contrôle des pistes cyclables',
            description:
                'Vérifiez le rétroviseur droit et l\'angle mort avant de tourner à droite en traversant une bande cyclable.',
          ),
          CurriculumTask(
            id: 'task_4_2_2',
            title: 'Marge zone d\'emportiérage',
            description:
                'Maintenez environ 1 mètre de marge par rapport aux véhicules stationnés en rue étroite.',
          ),
          CurriculumTask(
            id: 'task_4_2_3',
            title: 'Vigilance piétons et transports',
            description:
                'Scrutez les passages piétons, arrêts de bus et zones où la visibilité est masquée.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Passe trop près des voitures garées ; coupe une piste cyclable sans contrôle d\'épaule.',
          level2Description:
              'Garde une marge de sécurité et recherche activement cyclistes et piétons.',
          level3Description:
              'Anticipe constamment les dangers urbains et adapte son allure en douceur.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_4_3',
        lessonNumber: '4.3',
        title: 'Voies rapides urbaines et sens uniques',
        shortTitle: 'Sens uniques et ponts',
        parentCoachingCue:
            'Faites très attention aux panneaux de hauteur libre sur les ponts et parkways. Connaissez la hauteur de votre véhicule.',
        tasks: [
          CurriculumTask(
            id: 'task_4_3_1',
            title: 'Ponts bas et voies étroites',
            description:
                'Lisez les panneaux de gabarit sur les ponts bas et restez centré dans les voies étroites.',
          ),
          CurriculumTask(
            id: 'task_4_3_2',
            title: 'Rues à sens unique',
            description:
                'Repérez les panneaux sens unique / sens interdit et tournez de la bonne voie vers la bonne voie.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Manque les panneaux de hauteur ; tourne dans la mauvaise voie en sens unique.',
          level2Description:
              'Identifie les sens uniques ; reste centré dans les voies étroites.',
          level3Description:
              'Circule avec assurance en centre-ville dense et sur les axes restreints.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // PHASE 5
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_5',
    phaseNumber: 5,
    title: 'Autoroutes et insertions à haute vitesse',
    environment: 'Voies rapides divisées et autoroutes inter-États (55–65+ mph)',
    targetHoursMin: 8,
    targetHoursMax: 10,
    milestoneBadgeName: 'Prêt pour l\'Autoroute',
    milestoneBadgeDescription:
        'A maîtrisé les bretelles d\'accélération, les distances de sécurité, la règle Move-Over et les sorties d\'autoroute.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_5_1',
        lessonNumber: '5.1',
        title: 'Accélération sur bretelle et insertion',
        shortTitle: 'Insertion autoroute',
        parentCoachingCue:
            'La bretelle sert à atteindre la vitesse de l\'autoroute. N\'attendez pas d\'être sur la voie principale pour accélérer !',
        tasks: [
          CurriculumTask(
            id: 'task_5_1_1',
            title: 'Évaluation de la bretelle',
            description:
                'Respectez la vitesse conseillée en courbe puis observez le flux autoroutier.',
          ),
          CurriculumTask(
            id: 'task_5_1_2',
            title: 'Mise à niveau de la vitesse',
            description:
                'Accélérez franchement dans la voie d\'insertion pour égaler le flux principal (55–65 mph).',
          ),
          CurriculumTask(
            id: 'task_5_1_3',
            title: 'Choix de l\'intervalle et insertion',
            description:
                'Repérez un créneau libre sans obliger les véhicules de l\'autoroute à freiner.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'S\'insère à 40 mph dans un trafic à 65 mph ; hésite ou s\'arrête en bout de bretelle.',
          level2Description:
              'Atteint la vitesse du trafic sur la bretelle et s\'insère en douceur.',
          level3Description:
              'Évalue les intervalles naturellement et adapte sa vitesse dynamiquement.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_5_2',
        lessonNumber: '5.2',
        title: 'Distances de sécurité et dépassements',
        shortTitle: 'Distances autoroute',
        parentCoachingCue:
            'À 65 mph, choisissez un panneau sur le bord. Quand la voiture devant le passe, comptez « 1001, 1002, 1003, 1004 ». Vous ne devez pas l\'atteindre avant 3–4 secondes.',
        tasks: [
          CurriculumTask(
            id: 'task_5_2_1',
            title: 'Règle des 3 à 4 secondes',
            description:
                'Utilisez un repère fixe pour maintenir une distance de sécurité à 65 mph.',
          ),
          CurriculumTask(
            id: 'task_5_2_2',
            title: 'Éviter les angles morts (poids lourds)',
            description:
                'Ne roulez pas à hauteur d\'un camion et ne restez pas dans l\'angle mort d\'un autre véhicule.',
          ),
          CurriculumTask(
            id: 'task_5_2_3',
            title: 'Discipline de dépassement',
            description:
                'Clignotant -> SMOG -> accélérez -> voyez tout l\'avant du véhicule dépassé dans le rétro intérieur avant de vous rabattre.',
          ),
          CurriculumTask(
            id: 'task_5_2_4',
            title: 'Respect de la loi Move-Over',
            description:
                'Décalez-vous d\'une voie à gauche ou ralentissez à l\'approche de véhicules d\'urgence ou d\'entretien sur l\'accotement.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Colle au pare-chocs (<2 s) ; reste dans les angles morts des camions ; se rabat trop près.',
          level2Description:
              'Garde 3–4 s d\'intervalle ; dépasse proprement ; respecte la loi Move-Over.',
          level3Description:
              'Excellente allure sur autoroute, choix de voie et gestion proactive de l\'espace.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_5_3',
        lessonNumber: '5.3',
        title: 'Voies de décélération et sorties rapides',
        shortTitle: 'Sorties d\'autoroute',
        parentCoachingCue:
            'Gardez votre vitesse d\'autoroute jusqu\'à être complètement dans la voie de sortie. Ne freinez pas sur la voie principale !',
        tasks: [
          CurriculumTask(
            id: 'task_5_3_1',
            title: 'Moment de la décélération',
            description:
                'Maintenez votre allure jusqu\'à être entièrement dans la bretelle de sortie avant de freiner.',
          ),
          CurriculumTask(
            id: 'task_5_3_2',
            title: 'Maîtrise de la vitesse en bretelle',
            description:
                'Adaptez votre décélération dans les échangeurs serrés et boucles de sortie.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Freine sur l\'autoroute avant la sortie ; aborde la courbe trop vite.',
          level2Description:
              'Freine seulement dans la voie de décélération ; ralentit bien avant la courbe.',
          level3Description:
              'Timing de sortie impeccable et contrôle précis de la vitesse en bretelle.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // PHASE 6
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_6',
    phaseNumber: 6,
    title: 'Intempéries, nuit et situations d\'urgence',
    environment: 'Conduite de nuit, pluie/mauvais temps et manœuvres d\'urgence',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Prêt à l\'Examen / Tous Temps',
    milestoneBadgeDescription:
        'A maîtrisé les feux de route/croisement, l\'aquaplanage, le freinage d\'urgence ABS et le retour depuis l\'accotement.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_6_1',
        lessonNumber: '6.1',
        title: 'Conduite de nuit, phares et éblouissement',
        shortTitle: 'Nuit et phares',
        parentCoachingCue:
            'Si une voiture en face garde ses pleins phares, portez le regard vers la ligne blanche à droite de votre voie pour éviter l\'éblouissement.',
        tasks: [
          CurriculumTask(
            id: 'task_6_1_1',
            title: 'Gestion feux de route / croisement',
            description:
                'Passez en feux de croisement à moins de 150 m (500 pi) d\'un véhicule en face ou 60 m (200 pi) derrière un autre.',
          ),
          CurriculumTask(
            id: 'task_6_1_2',
            title: 'Distance de visibilité',
            description:
                'Adaptez la vitesse pour pouvoir vous arrêter dans la zone éclairée par les feux de croisement.',
          ),
          CurriculumTask(
            id: 'task_6_1_3',
            title: 'Gestion de l\'éblouissement',
            description:
                'Dirigez le regard vers la ligne de rive droite en cas d\'éblouissement.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Oublie de baisser les pleins phares ; fixe les phares venant en face.',
          level2Description:
              'Gère bien feux de route/croisement ; utilise la ligne droite contre l\'éblouissement.',
          level3Description:
              'Conduite de nuit assurée avec excellente gestion des feux et de la vitesse.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_6_2',
        lessonNumber: '6.2',
        title: 'Pluie, flaques et aquaplanage',
        shortTitle: 'Pluie et chaussée',
        parentCoachingCue:
            'En cas d\'aquaplanage, levez doucement le pied de l\'accélérateur. Ne pilez pas et ne donnez pas de coup de volant !',
        tasks: [
          CurriculumTask(
            id: 'task_6_2_1',
            title: 'Suivre les traces de pneus',
            description:
                'Roulez dans les traces laissées par les pneus du véhicule devant pour optimiser l\'adhérence sous la pluie.',
          ),
          CurriculumTask(
            id: 'task_6_2_2',
            title: 'Récupération d\'aquaplanage',
            description:
                'Relâchez doucement l\'accélérateur sans freiner ; gardez les roues droites jusqu\'au retour de l\'adhérence.',
          ),
          CurriculumTask(
            id: 'task_6_2_3',
            title: 'Allongement de la distance de sécurité',
            description:
                'Passez de 3 secondes à 5–6 secondes de marge sur chaussée mouillée ou glissante.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Roule à vitesse de route sèche sous la pluie ; freine fort dans les flaques.',
          level2Description:
              'Augmente la distance sous la pluie ; franchit les flaques en douceur.',
          level3Description:
              'Adapte proactivement vitesse et placement selon l\'eau et la visibilité.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_6_3',
        lessonNumber: '6.3',
        title: 'Réaction d\'urgence et retour de l\'accotement',
        shortTitle: 'Urgence et ABS',
        parentCoachingCue:
            'Si deux roues descendent sur l\'accotement en terre, ne donnez pas de coup de volant ! Lâchez l\'accélérateur, gardez le cap, ralentissez puis revenez doucement.',
        tasks: [
          CurriculumTask(
            id: 'task_6_3_1',
            title: 'Freinage d\'urgence ABS (Appuyer, Maintenir, Diriger)',
            description:
                'Exercez une pression ferme et continue sur le frein pour activer l\'ABS tout en contournant l\'obstacle.',
          ),
          CurriculumTask(
            id: 'task_6_3_2',
            title: 'Retour depuis l\'accotement',
            description:
                'Relâchez l\'accélérateur si les roues droites sortent ; stabilisez le volant et revenez en douceur à vitesse réduite.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Panique ou donne un coup de volant sur la terre ; pompe le frein ABS au lieu d\'appuyer ferme.',
          level2Description:
              'Appuie fermement sur l\'ABS ; revient de l\'accotement sans surcorriger.',
          level3Description:
              'Réaction calme et maîtrisée en freinage d\'urgence et perte d\'adhérence.',
        ),
      ),
    ],
  ),
];
