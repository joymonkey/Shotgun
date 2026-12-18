import '../models/curriculum.dart';
import 'curriculum_data.dart';

/// Neutral US Spanish translations for the 6-phase driving curriculum and attributions.
const List<EducationalAttribution> curriculumAttributionsEs = [
  EducationalAttribution(
    title: "The Parent's Supervised Driving Program (Programa de Manejo Supervisado para Padres)",
    developer:
        'Safe Roads Alliance en colaboración con autoridades estatales de licencias (p. ej., RMV de Massachusetts, DMV de California y departamentos de transporte estatales).',
    focus:
        '13 habilidades clave al volante, progresión por entornos y guías estructuradas de acompañamiento para padres.',
  ),
  EducationalAttribution(
    title: 'The 45-Hour Parent/Teen Driving Guide (Guía de 45 Horas para Padres y Jóvenes)',
    developer:
        'Departamento de Educación de Virginia (VDOE) y el Departamento de Vehículos Motorizados de Virginia.',
    focus:
        'Listas de verificación por competencias al volante, horas objetivo y criterios progresivos de dominio de habilidades.',
  ),
  EducationalAttribution(
    title: 'Estándares Administrativos Nacionales de Educación Vial para Jóvenes (NTDETAS)',
    developer:
        'Association of National Stakeholders in Traffic Safety Education (ANSTSE) y American Driver and Traffic Safety Education Association (ADTSEA).',
    focus:
        'Estándares nacionales de educación vial, modelos de exploración visual IPDE y protocolos de reconocimiento de peligros.',
  ),
];

const List<CurriculumPhase> curriculumPhasesEs = [
  // -------------------------------------------------------------
  // FASE 1
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_1',
    phaseNumber: 1,
    title: 'Cabina y fundamentos a baja velocidad',
    environment: 'Estacionamiento vacío o explanada escolar amplia (0–15 mph)',
    targetHoursMin: 3,
    targetHoursMax: 5,
    milestoneBadgeName: 'Maestro de Cabina',
    milestoneBadgeDescription:
        'Dominó ergonomía de cabina, control de pedales, dirección y estacionamiento en cajón a baja velocidad.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_1_1',
        lessonNumber: '1.1',
        title: 'Ergonomía de cabina y geometría de espejos',
        shortTitle: 'Cabina y espejos',
        parentCoachingCue:
            'Deja que el aprendiz ajuste todo sin tu ayuda. Asegúrate de que pueda pisar el freno a fondo sin estirar por completo la pierna.',
        tasks: [
          CurriculumTask(
            id: 'task_1_1_1',
            title: 'Posición del asiento y cabecera',
            description:
                'Acomoda la cadera contra el respaldo, ligera flexión de rodilla al frenar a fondo y 10–12 pulgadas entre el pecho y la bolsa de aire del volante.',
          ),
          CurriculumTask(
            id: 'task_1_1_2',
            title: 'Ajuste de espejos para punto ciego',
            description:
                'Ajusta los espejos laterales hacia afuera hasta que la carrocería apenas salga de vista, reduciendo los puntos ciegos.',
          ),
          CurriculumTask(
            id: 'task_1_1_3',
            title: 'Tablero y controles secundarios',
            description:
                'Ubica de forma independiente limpiaparabrisas, desempañadores, luces de emergencia, luces altas y freno de mano sin apartar la vista del parabrisas por más de 1 segundo.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Requiere ayuda del supervisor o ajuste manual del asiento y espejos.',
          level2Description:
              'Ajusta asiento y espejos por sí solo; ubica controles básicos cuando se le pide.',
          level3Description:
              'Realiza la preparación completa de la cabina con fluidez antes de encender el motor.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_2',
        lessonNumber: '1.2',
        title: 'Control de pedales y frenado de precisión',
        shortTitle: 'Pedales y frenado',
        parentCoachingCue:
            'Observa su pie derecho. El talón debe permanecer apoyado en el piso entre el acelerador y el freno, girando de un pedal a otro.',
        tasks: [
          CurriculumTask(
            id: 'task_1_2_1',
            title: 'Apoyo del talón como pivote',
            description:
                'Talón apoyado en el piso frente al pedal de freno, girando hacia el acelerador sin levantar el talón del suelo.',
          ),
          CurriculumTask(
            id: 'task_1_2_2',
            title: 'Frenado progresivo',
            description:
                'Aplica ~70% de presión al inicio y suelta ligeramente justo antes de detenerse por completo para evitar el jalón final.',
          ),
          CurriculumTask(
            id: 'task_1_2_3',
            title: 'Parada en punto objetivo',
            description:
                'Detén el auto suavemente alineando la defensa delantera sobre una línea pintada o cono de referencia.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Levanta toda la pierna para frenar; paradas bruscas y con tirones.',
          level2Description:
              'Gira el pie sobre el talón; se detiene suavemente cerca de la línea objetivo.',
          level3Description:
              'Ejecuta de forma constante paradas suaves, sin rebote y exactas en la marca.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_3',
        lessonNumber: '1.3',
        title: 'Geometría de dirección y trayectoria lenta',
        shortTitle: 'Dirección y control',
        parentCoachingCue:
            'Recuérdale mantener la vista arriba. Debe mirar hacia donde quiere que vaya el auto, no hacia el cofre ni la defensa delantera.',
        tasks: [
          CurriculumTask(
            id: 'task_1_3_1',
            title: 'Posición de manos y técnica de volante',
            description:
                'Mantén agarre en 9 y 3 o 8 y 4; practica dirección empujar-jalar y mano sobre mano controlada sin cruzar las manos en rectas.',
          ),
          CurriculumTask(
            id: 'task_1_3_2',
            title: 'Seguimiento visual del objetivo',
            description:
                'Mantén la vista en alto mirando 50+ pies adelante en las vueltas en lugar del pavimento justo frente al vehículo.',
          ),
          CurriculumTask(
            id: 'task_1_3_3',
            title: 'Reversa en línea recta y giros',
            description:
                'Retrocede 100 pies en línea recta con la mano izquierda a las 12 mirando sobre el hombro derecho; ejecuta giros de 90° en reversa hacia cajones vacíos.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Cruza los brazos con torpeza; mira hacia el cofre; zigzaguea en reversa.',
          level2Description:
              'Transiciones suaves de manos; mantiene la mirada al frente; retrocede recto con mínimas correcciones.',
          level3Description:
              'Colocación impecable de manos y seguimiento visual; control seguro a baja velocidad.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_4',
        lessonNumber: '1.4',
        title: 'Estacionamiento en cajón y orientación del auto',
        shortTitle: 'Estacionamiento',
        parentCoachingCue:
            'Enséñale a usar los espejos laterales para comprobar la distancia con las líneas una vez que el vehículo entra en el cajón.',
        tasks: [
          CurriculumTask(
            id: 'task_1_4_1',
            title: 'Entrada perpendicular (90°)',
            description:
                'Prepara la aproximación, usa puntos de referencia (p. ej., espejo alineado con la primera línea antes de girar) y centra el auto entre las líneas.',
          ),
          CurriculumTask(
            id: 'task_1_4_2',
            title: 'Estacionamiento en batería (45°)',
            description:
                'Acércate a 45° y centra el vehículo dentro de las líneas en el primer intento sin pisarlas.',
          ),
          CurriculumTask(
            id: 'task_1_4_3',
            title: 'Asegurar el vehículo',
            description:
                'Cambiar a Park -> Poner freno de mano -> Apagar motor -> Desabrochar cinturón.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Estacionado chueco o sobre las líneas; olvida poner el freno de estacionamiento.',
          level2Description:
              'Centrado en el espacio con ajustes menores; completa correctamente la secuencia de apagado.',
          level3Description:
              'Entra limpio y centrado al primer intento; asegura el vehículo automáticamente.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // FASE 2
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_2',
    phaseNumber: 2,
    title: 'Calles residenciales y vías tranquilas',
    environment: 'Zonas residenciales de 20–25 mph con poco tráfico transversal',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Navegante Vecinal',
    milestoneBadgeDescription:
        'Demostró centrado de carril, exploración visual de 12–15 s, derecho de paso en altos de 4 vías, vueltas en U y estacionamiento en pendiente.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_2_1',
        lessonNumber: '2.1',
        title: 'Posición en el carril y anticipación visual',
        shortTitle: 'Carril y visión',
        parentCoachingCue:
            'Pregúntale de qué color es el tercer auto calle abajo. Esto lo obliga a mirar 12–15 segundos adelante en lugar de mirar justo frente al auto.',
        tasks: [
          CurriculumTask(
            id: 'task_2_1_1',
            title: 'Centrado en el carril (LP1)',
            description:
                'Alinea el centro del vehículo usando referencias visuales, evitando pegarse a la banqueta o desviarse hacia la línea central.',
          ),
          CurriculumTask(
            id: 'task_2_1_2',
            title: 'Exploración visual de 12–15 segundos',
            description:
                'Mira 1 o 2 cuadras adelante buscando pelotas, puertas abriéndose, autos en reversa, peatones y camionetas de reparto.',
          ),
          CurriculumTask(
            id: 'task_2_1_3',
            title: 'Control de velocidad constante',
            description:
                'Mantén una velocidad estable de 20–25 mph sin mirar constantemente el velocímetro ni acelerar de golpe.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Se pega a la banqueta o línea central; la velocidad varía >5 mph; mira solo 2 segundos adelante.',
          level2Description:
              'Mantiene posición centrada y velocidad estable; identifica peligros con anticipación.',
          level3Description:
              'Manejo suave y centrado con excelente anticipación visual continua.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_2',
        lessonNumber: '2.2',
        title: 'Intersecciones y derecho de paso',
        shortTitle: 'Intersecciones',
        parentCoachingCue:
            "Recuérdale: 'Mira izquierda, centro, derecha e izquierda otra vez antes de cruzar cualquier intersección, incluso con luz verde o sin señal de alto.'",
        tasks: [
          CurriculumTask(
            id: 'task_2_2_1',
            title: 'Revisión Izquierda-Centro-Derecha-Izquierda',
            description:
                'Demuestra movimiento activo de cabeza en cada cruce antes de entrar a la intersección.',
          ),
          CurriculumTask(
            id: 'task_2_2_2',
            title: 'Derecho de paso en altos de 4 vías',
            description:
                'Identifica correctamente el orden de llegada y cede el paso al vehículo de la derecha si llegan al mismo tiempo.',
          ),
          CurriculumTask(
            id: 'task_2_2_3',
            title: 'Intersecciones en T sin control',
            description:
                'Reconoce la prioridad de paso al incorporarse desde calles que terminan hacia calles continuas.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Duda en altos de 4 vías; omite mirar a los lados; necesita que le indiquen quién pasa.',
          level2Description:
              'Explora intersecciones con constancia; identifica bien el orden de derecho de paso.',
          level3Description:
              'Anticipa peligros en cruces; toma decisiones rápidas y correctas de derecho de paso.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_3',
        lessonNumber: '2.3',
        title: 'Vueltas de retorno en espacios reducidos',
        shortTitle: 'Vuelta en 3 puntos',
        parentCoachingCue:
            'En una vuelta en 3 puntos, enfatiza revisar los 360 grados alrededor del auto antes de poner reversa.',
        tasks: [
          CurriculumTask(
            id: 'task_2_3_1',
            title: 'Vuelta en 3 puntos (en K)',
            description:
                'Revisión 360° -> direccional izquierda -> cruzar -> revisión 360° -> reversa girando a la derecha -> avanzar con seguridad.',
          ),
          CurriculumTask(
            id: 'task_2_3_2',
            title: 'Retorno en 2 puntos usando entrada',
            description:
                'Entrar en reversa a una entrada a la derecha o entrar de frente a una a la izquierda para dar vuelta con seguridad.',
          ),
          CurriculumTask(
            id: 'task_2_3_3',
            title: 'Retornos en calles cerradas (cul-de-sac)',
            description:
                'Navega retornos circulares cuidando autos estacionados y espacios estrechos.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Olvida revisión 360° antes de retroceder; toca la banqueta durante la maniobra.',
          level2Description:
              'Completa el retorno con seguridad; evita banquetas; revisa el tráfico entre cambios.',
          level3Description:
              'Maniobra fluida, oportuna y con completa conciencia espacial.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_4',
        lessonNumber: '2.4',
        title: 'Estacionamiento junto a banqueta y pendientes',
        shortTitle: 'Pendientes y banqueta',
        parentCoachingCue:
            'Recuerda la regla: Subida con banqueta = llantas a la izquierda. En todos los demás casos en pendiente (bajada, o subida sin banqueta), gira las llantas a la derecha hacia la orilla.',
        tasks: [
          CurriculumTask(
            id: 'task_2_4_1',
            title: 'Estacionar en subida con banqueta',
            description:
                'Gira el volante todo a la izquierda (lejos de la banqueta), deja rodar suavemente hasta que la llanta toque la banqueta y pon el freno de mano.',
          ),
          CurriculumTask(
            id: 'task_2_4_2',
            title: 'Bajada o subida sin banqueta',
            description:
                'Gira el volante todo a la derecha (hacia la banqueta u orilla) para que el auto se salga del camino si fallan los frenos; pon freno de mano.',
          ),
          CurriculumTask(
            id: 'task_2_4_3',
            title: 'Secuencia de aseguramiento en pendiente',
            description:
                'Cambiar a Neutral -> Poner freno de mano para sostener el peso -> Cambiar a Park.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Se confunde con la dirección de las llantas; deja todo el peso sobre la transmisión en Park.',
          level2Description:
              'Gira las llantas en la dirección correcta; aplica bien el freno de mano en pendientes.',
          level3Description:
              'Ejecuta automáticamente el protocolo de pendientes según inclinación y banqueta.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // FASE 3
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_3',
    phaseNumber: 3,
    title: 'Avenidas de varios carriles y zonas comerciales',
    environment: 'Avenidas de 30–45 mph con varios carriles, comercios y semáforos',
    targetHoursMin: 8,
    targetHoursMax: 10,
    milestoneBadgeName: 'Seguro en Tráfico',
    milestoneBadgeDescription:
        'Ejecutó con fluidez cambios de carril SMOG, intersecciones con semáforos complejos, carriles centrales de giro y estacionamiento en paralelo.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_3_1',
        lessonNumber: '3.1',
        title: 'Cambio de carril y protocolo SMOG',
        shortTitle: 'Cambio de carril',
        parentCoachingCue:
            'Primero direccional, luego espejos y después mira por encima del hombro. ¡No gires el volante mientras giras la cabeza!',
        tasks: [
          CurriculumTask(
            id: 'task_3_1_1',
            title: 'Ejecución del protocolo SMOG',
            description:
                'Señal (direccional) -> Espejo retrovisor -> Espejo lateral -> Mirada sobre el hombro (punto ciego).',
          ),
          CurriculumTask(
            id: 'task_3_1_2',
            title: 'Mantener velocidad al cambiar de carril',
            description:
                'Mantén velocidad constante sin frenar ni reducir ritmo durante el movimiento lateral.',
          ),
          CurriculumTask(
            id: 'task_3_1_3',
            title: 'Desactivar direccional',
            description:
                'Apaga la direccional dentro de los 3 segundos posteriores a entrar por completo al carril destino.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Frena al cambiar de carril; se desvía al revisar el punto ciego; olvida mirar sobre el hombro.',
          level2Description:
              'Sigue la secuencia SMOG con consistencia; mantiene la velocidad durante el cambio.',
          level3Description:
              'Cambios de carril suaves y seguros con total conciencia situacional.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_2',
        lessonNumber: '3.2',
        title: 'Semáforos complejos y reglas de giro',
        shortTitle: 'Semáforos y giros',
        parentCoachingCue:
            'En un giro a la izquierda sin flecha, mantén las llantas rectas mientras esperas en la intersección. Si te chocan por detrás, así no te empujan hacia el tráfico contrario.',
        tasks: [
          CurriculumTask(
            id: 'task_3_2_1',
            title: 'Giros a la izquierda protegidos vs. no protegidos',
            description:
                'Distingue flecha verde vs. luz verde fija; cede el paso al tráfico contrario y a peatones en el cruce.',
          ),
          CurriculumTask(
            id: 'task_3_2_2',
            title: 'Flecha amarilla intermitente y espera segura',
            description:
                'Avanza con precaución al cruce con llantas rectas; completa el giro cuando el espacio esté libre.',
          ),
          CurriculumTask(
            id: 'task_3_2_3',
            title: 'Protocolo de vuelta derecha con luz roja',
            description:
                'Alto total antes de la línea -> revisa cruce peatonal -> asómate para visibilidad -> cede el paso a tráfico y vueltas en U.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Gira las llantas mientras espera en el cruce; da vuelta en rojo sin detenerse primero.',
          level2Description:
              'Mantiene llantas rectas al ceder el paso; verifica que la vía esté libre al girar.',
          level3Description:
              'Anticipa los cambios de semáforo; calcula con precisión los espacios en el tráfico.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_3',
        lessonNumber: '3.3',
        title: 'Carriles centrales de giro a la izquierda (TWLTL)',
        shortTitle: 'Carril central',
        parentCoachingCue:
            'El carril central es una zona de transición, no un carril de circulación. No recorras más de 100–150 pies dentro de él.',
        tasks: [
          CurriculumTask(
            id: 'task_3_3_1',
            title: 'Entrar al carril central compartido',
            description:
                'Pon direccional y entra al carril 100–150 pies antes del giro; ajusta la velocidad suavemente.',
          ),
          CurriculumTask(
            id: 'task_3_3_2',
            title: 'Manejo de conflictos en el carril',
            description:
                'Revisa si vehículos en sentido contrario están entrando al mismo carril central compartido.',
          ),
          CurriculumTask(
            id: 'task_3_3_3',
            title: 'Incorporación desde calles laterales',
            description:
                'Usa el carril central como zona de espera segura al girar a la izquierda saliendo de plazas o entradas.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Entra demasiado pronto (>200 pies); maneja en el carril central como si fuera de circulación.',
          level2Description:
              'Usa correctamente el carril central para girar; vigila tráfico contrario.',
          level3Description:
              'Entra y sale con fluidez del carril central incluso en tráfico denso.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_4',
        lessonNumber: '3.4',
        title: 'Dominio del estacionamiento en paralelo',
        shortTitle: 'En paralelo',
        parentCoachingCue:
            'Alinea tu defensa trasera con la del auto de adelante, a unos 2 o 3 pies de distancia lateral, antes de girar todo el volante a la derecha.',
        tasks: [
          CurriculumTask(
            id: 'task_3_4_1',
            title: 'Alineación inicial',
            description:
                'Detente paralelo a 2–3 pies del auto delantero con defensas traseras alineadas; pon direccional.',
          ),
          CurriculumTask(
            id: 'task_3_4_2',
            title: 'Entrada en ángulo de 45 grados',
            description:
                'Retrocede en ángulo de 45° hasta que tu defensa delantera libre el auto de enfrente, luego endereza y gira todo a la izquierda.',
          ),
          CurriculumTask(
            id: 'task_3_4_3',
            title: 'Centrado junto a la banqueta',
            description:
                'Endereza el volante -> gira todo a la izquierda -> deja el auto a 6–12 pulgadas de la banqueta en máximo 3 movimientos.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Golpea fuerte la banqueta o queda a >18 pulgadas; requiere varios intentos.',
          level2Description:
              'Estaciona dentro de 12 pulgadas de la banqueta con un ajuste menor.',
          level3Description:
              'Logra estacionarse en paralelo en un solo intento a 6–12 pulgadas de la banqueta.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // FASE 4
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_4',
    phaseNumber: 4,
    title: 'Glorietas, corredores complejos y densidad urbana',
    environment: 'Glorietas modernas de varios carriles, rotondas y calles céntricas de un sentido',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Especialista Urbano',
    milestoneBadgeDescription:
        'Dominó con confianza glorietas de varios carriles, vigilancia de ciclistas y peatones, y puentes o vías urbanas restringidas.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_4_1',
        lessonNumber: '4.1',
        title: 'Glorietas modernas y rotondas de varios carriles',
        shortTitle: 'Glorietas',
        parentCoachingCue:
            'Elige tu carril antes de entrar a la glorieta. ¡Nunca cambies de carril estando dentro del círculo!',
        tasks: [
          CurriculumTask(
            id: 'task_4_1_1',
            title: 'Disciplina de ceder el paso al entrar',
            description:
                'Cede el paso al tráfico que ya circula por la izquierda; no te detengas dentro de la glorieta una vez adentro.',
          ),
          CurriculumTask(
            id: 'task_4_1_2',
            title: 'Selección de carril',
            description:
                'Elige carril derecho para la primera o segunda salida; carril izquierdo/interior para la tercera salida o retorno completo.',
          ),
          CurriculumTask(
            id: 'task_4_1_3',
            title: 'Señalización de salida',
            description:
                'Enciende la direccional derecha justo después de pasar la salida anterior a la tuya.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Se detiene dentro de la glorieta; cambia de carril adentro; olvida señalar la salida.',
          level2Description:
              'Elige bien el carril de entrada; cede el paso correctamente; señala antes de salir.',
          level3Description:
              'Navega glorietas de varios carriles con fluidez y sin dudar.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_4_2',
        lessonNumber: '4.2',
        title: 'Peligros urbanos, ciclistas y peatones',
        shortTitle: 'Zona urbana y peatones',
        parentCoachingCue:
            "Cuidado con la 'zona de puertas' junto a autos estacionados. Deja al menos 3 pies de espacio por si alguien abre una puerta de repente.",
        tasks: [
          CurriculumTask(
            id: 'task_4_2_1',
            title: 'Revisión de ciclovías',
            description:
                'Revisa el espejo lateral derecho y el punto ciego antes de girar a la derecha cruzando carriles para bicicletas.',
          ),
          CurriculumTask(
            id: 'task_4_2_2',
            title: 'Distancia en zona de puertas',
            description:
                'Mantén 3–4 pies de separación respecto a autos estacionados en calles urbanas estrechas.',
          ),
          CurriculumTask(
            id: 'task_4_2_3',
            title: 'Atención a peatones y transporte público',
            description:
                'Explora cruces a mitad de cuadra, paradas de autobús y zonas donde la vista de peatones esté bloqueada.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Maneja demasiado cerca de autos estacionados; gira a la derecha sobre ciclovías sin revisar el punto ciego.',
          level2Description:
              'Deja margen de seguridad; busca proactivamente ciclistas y peatones.',
          level3Description:
              'Explora peligros urbanos de forma constante y adapta la velocidad suavemente.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_4_3',
        lessonNumber: '4.3',
        title: 'Vías rápidas urbanas y calles de un sentido',
        shortTitle: 'Un sentido y puentes',
        parentCoachingCue:
            'Pon mucha atención a los letreros de altura libre en puentes y vías históricas. Conoce siempre la altura de tu vehículo.',
        tasks: [
          CurriculumTask(
            id: 'task_4_3_1',
            title: 'Puentes bajos y carriles estrechos',
            description:
                'Lee advertencias de altura libre en puentes bajos y vías históricas; mantén el auto centrado en carriles angostos.',
          ),
          CurriculumTask(
            id: 'task_4_3_2',
            title: 'Calles de un solo sentido',
            description:
                'Identifica señales de un sentido y sentido contrario, y gira desde el carril correcto hacia el carril correspondiente.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'No nota señales de altura baja; gira hacia el carril equivocado en calles de un sentido.',
          level2Description:
              'Identifica señales de un sentido; se mantiene centrado en carriles angostos.',
          level3Description:
              'Navega con seguridad cuadrículas urbanas densas y puentes restringidos.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // FASE 5
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_5',
    phaseNumber: 5,
    title: 'Autopistas de alta velocidad e incorporaciones',
    environment: 'Carreteras estatales divididas y autopistas interestatales (55–65+ mph)',
    targetHoursMin: 8,
    targetHoursMax: 10,
    milestoneBadgeName: 'Listo para Autopista',
    milestoneBadgeDescription:
        'Dominó rampas de aceleración, distancias de seguridad a alta velocidad, ley Move-Over y salidas oportunas.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_5_1',
        lessonNumber: '5.1',
        title: 'Aceleración en rampa e incorporación',
        shortTitle: 'Incorporación autopista',
        parentCoachingCue:
            'La rampa de entrada es para igualar la velocidad de la autopista. ¡No esperes a llegar al carril principal para pisar el acelerador!',
        tasks: [
          CurriculumTask(
            id: 'task_5_1_1',
            title: 'Evaluación de la rampa',
            description:
                'Evalúa la velocidad recomendada de la curva y observa el flujo de la autopista desde la salida de la curva.',
          ),
          CurriculumTask(
            id: 'task_5_1_2',
            title: 'Igualar velocidad',
            description:
                'Acelera con firmeza en el carril de aceleración para igualar el flujo principal (55–65 mph).',
          ),
          CurriculumTask(
            id: 'task_5_1_3',
            title: 'Elección de espacio e ingreso',
            description:
                'Identifica un espacio libre detrás o delante de otros vehículos sin obligar al tráfico de la autopista a frenar.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Se incorpora a 40 mph en tráfico de 65 mph; duda o se detiene al final de la rampa.',
          level2Description:
              'Iguala la velocidad del tráfico en la rampa; se incorpora suavemente al espacio.',
          level3Description:
              'Calcula espacios con naturalidad y ajusta la velocidad de la rampa de forma dinámica.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_5_2',
        lessonNumber: '5.2',
        title: 'Distancia de seguridad y disciplina al rebasar',
        shortTitle: 'Distancia en autopista',
        parentCoachingCue:
            "A 65 mph, elige un letrero al costado del camino. Cuando pase el auto de adelante, cuenta 'Mil uno, mil dos, mil tres, mil cuatro'. No debes llegar antes de 3–4 segundos.",
        tasks: [
          CurriculumTask(
            id: 'task_5_2_1',
            title: 'Regla de 3 a 4 segundos de distancia',
            description:
                'Usa un punto fijo para mantener una distancia segura de seguimiento a 65 mph.',
          ),
          CurriculumTask(
            id: 'task_5_2_2',
            title: 'Evitar puntos ciegos (zona ciega de camiones)',
            description:
                'Evita circular a la par de tráileres o quedarte en los puntos ciegos de otros autos.',
          ),
          CurriculumTask(
            id: 'task_5_2_3',
            title: 'Disciplina al rebasar',
            description:
                'Direccional -> protocolo SMOG -> acelera -> confirma ver el frente completo del auto rebasado en tu retrovisor antes de volver al carril derecho.',
          ),
          CurriculumTask(
            id: 'task_5_2_4',
            title: 'Cumplimiento de la ley Move-Over',
            description:
                'Cambia un carril a la izquierda o reduce velocidad al acercarte a vehículos de emergencia o servicio en el acotamiento.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Se pega al auto de adelante (<2 s); permanece en puntos ciegos de camiones; regresa muy pegado tras rebasar.',
          level2Description:
              'Mantiene margen de 3–4 segundos; rebasa con seguridad; cumple la ley Move-Over.',
          level3Description:
              'Excelente ritmo en autopista, elección de carril y manejo proactivo del espacio.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_5_3',
        lessonNumber: '5.3',
        title: 'Carriles de desaceleración y salidas rápidas',
        shortTitle: 'Salidas de autopista',
        parentCoachingCue:
            'Mantén la velocidad de autopista hasta que el auto esté por completo dentro del carril de salida. ¡No frenes en el carril principal!',
        tasks: [
          CurriculumTask(
            id: 'task_5_3_1',
            title: 'Momento adecuado para desacelerar',
            description:
                'Mantén velocidad de crucero hasta estar completamente dentro de la rampa de salida antes de frenar.',
          ),
          CurriculumTask(
            id: 'task_5_3_2',
            title: 'Control de velocidad en curvas de salida',
            description:
                'Controla la desaceleración en rampas cerradas tipo trébol o curvas pronunciadas.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Frena en la autopista antes de entrar a la rampa; entra demasiado rápido a la curva de salida.',
          level2Description:
              'Frena solo al estar en el carril de desaceleración; reduce bien para la curva.',
          level3Description:
              'Sincronización impecable al salir y control preciso de velocidad en la rampa.',
        ),
      ),
    ],
  ),

  // -------------------------------------------------------------
  // FASE 6
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_6',
    phaseNumber: 6,
    title: 'Clima adverso, manejo nocturno y emergencias',
    environment: 'Manejo nocturno, lluvia/clima adverso y práctica controlada de emergencia',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Listo para Examen / Todo Clima',
    milestoneBadgeDescription:
        'Dominó el manejo de luces altas y deslumbramiento, control de hidroplaneo, frenado de emergencia ABS y recuperación desde el acotamiento.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_6_1',
        lessonNumber: '6.1',
        title: 'Manejo nocturno, luces y deslumbramiento',
        shortTitle: 'Noche y luces',
        parentCoachingCue:
            'Si un auto de frente trae luces altas, dirige la mirada hacia la línea blanca del lado derecho de tu carril para no quedar encandilado.',
        tasks: [
          CurriculumTask(
            id: 'task_6_1_1',
            title: 'Control de luces altas y bajas',
            description:
                'Baja las luces altas a menos de 500 pies de autos de frente o a 200 pies cuando sigues a otro vehículo.',
          ),
          CurriculumTask(
            id: 'task_6_1_2',
            title: 'Distancia de visibilidad',
            description:
                'Mantén una velocidad que permita detenerte dentro de la distancia iluminada por las luces bajas (~200–300 pies).',
          ),
          CurriculumTask(
            id: 'task_6_1_3',
            title: 'Manejo del deslumbramiento',
            description:
                'Dirige la mirada hacia la línea blanca derecha cuando te deslumbren luces altas de frente.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Olvida bajar las luces altas; mira directamente a los faros que vienen de frente.',
          level2Description:
              'Cambia luces altas/bajas correctamente; usa la línea derecha ante deslumbramiento.',
          level3Description:
              'Manejo nocturno seguro con excelente control de luces y velocidad.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_6_2',
        lessonNumber: '6.2',
        title: 'Lluvia, charcos e hidroplaneo',
        shortTitle: 'Lluvia y piso mojado',
        parentCoachingCue:
            'Si el auto empieza a patinar sobre agua (hidroplaneo), levanta el pie del acelerador suavemente. ¡No frenes de golpe ni gires bruscamente el volante!',
        tasks: [
          CurriculumTask(
            id: 'task_6_2_1',
            title: 'Seguir las huellas de llantas',
            description:
                'Circula sobre las marcas de llantas del auto de adelante para maximizar la tracción sobre asfalto mojado.',
          ),
          CurriculumTask(
            id: 'task_6_2_2',
            title: 'Recuperación ante hidroplaneo',
            description:
                'Suelta el acelerador suavemente sin frenar; mantén el volante recto hasta recuperar adherencia.',
          ),
          CurriculumTask(
            id: 'task_6_2_3',
            title: 'Ampliar distancia de seguimiento',
            description:
                'Aumenta la distancia de 3 segundos a 5–6 segundos sobre pavimento mojado o resbaloso.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Maneja a velocidad de piso seco bajo lluvia; frena bruscamente en charcos.',
          level2Description:
              'Aumenta la distancia en lluvia; cruza charcos suavemente sin frenar de golpe.',
          level3Description:
              'Ajusta proactivamente velocidad y posición según el agua y la visibilidad.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_6_3',
        lessonNumber: '6.3',
        title: 'Respuesta de emergencia y salida al acotamiento',
        shortTitle: 'Emergencias y ABS',
        parentCoachingCue:
            'Si dos llantas se salen al acotamiento de tierra, ¡no jales el volante de golpe! Suelta el acelerador, mantén el volante recto, baja la velocidad y regresa suavemente al pavimento.',
        tasks: [
          CurriculumTask(
            id: 'task_6_3_1',
            title: 'Frenado de emergencia ABS (Pisa, Mantén, Dirige)',
            description:
                'Aplica presión firme y continua al freno para activar el sistema antibloqueo (ABS) mientras esquivas obstáculos.',
          ),
          CurriculumTask(
            id: 'task_6_3_2',
            title: 'Recuperación desde el acotamiento',
            description:
                'Suelta el acelerador si las llantas derechas salen del asfalto; estabiliza el volante y regresa suavemente a menor velocidad.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Se asusta o da un volantazo al tocar la tierra; bombea frenos ABS en vez de presionar firme.',
          level2Description:
              'Aplica presión firme con ABS; regresa del acotamiento sin sobrecorregir.',
          level3Description:
              'Respuesta serena y controlada durante frenado de emergencia y pérdida de tracción.',
        ),
      ),
    ],
  ),
];
