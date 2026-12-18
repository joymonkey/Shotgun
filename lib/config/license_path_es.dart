import 'license_path.dart';

/// Neutral US Spanish translations for state permit-to-license roadmaps.
const LicensePath massachusettsPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita a los 16 con consentimiento de padres. Aprueba el examen escrito.',
      details: [
        'Lleva comprobante de edad, firma y residencia en Massachusetts.',
        'Aprueba el examen de la vista y el examen de 25 preguntas.',
        'Un padre o tutor debe asistir a una clase para padres de 2 horas.',
        'Completa un programa certificado de educación vial.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '40 horas supervisadas y un periodo de espera de 6 meses.',
      details: [
        'Al menos 6 de las horas deben ser de noche.',
        'Tu supervisor debe tener 21+ años y al menos 1 año con licencia.',
        'No se permite manejar de 12:00 a. m. a 5:00 a. m. sin un padre o tutor.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Reserva el examen práctico del RMV al cumplir horas y espera.',
      details: [
        'El aprendiz debe tener al menos 16 años y medio.',
        'Lleva la bitácora de manejo firmada y la certificación de tu padre o tutor.',
      ],
    ),
    LicenseStep(
      title: 'Licencia de Operador Juvenil (JOL)',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'No se permite manejar de 12:30 a. m. a 5:00 a. m. sin un padre o tutor.',
        'Primeros 6 meses: sin pasajeros menores de 18 (salvo familia inmediata) a menos que viaje un conductor con licencia de 21+ años.',
        'Sanciones más severas por exceso de velocidad y otras infracciones.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Se convierte automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath californiaPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita desde los 15 años y medio con educación vial y consentimiento.',
      details: [
        'Completa o inscríbete en un curso de educación vial aprobado por el DMV.',
        'Aprueba los exámenes de conocimientos y de la vista en el DMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (10 de noche) y espera de 6 meses.',
      details: [
        'Completa 6 horas de entrenamiento profesional al volante.',
        'El supervisor debe ser padre/tutor o conductor con licencia de CA de 25+ años.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Reserva el examen práctico del DMV a partir de los 16 años.',
      details: [
        'Lleva comprobante de 50 horas supervisadas, espera de 6 meses y entrenamiento.',
      ],
    ),
    LicenseStep(
      title: 'Licencia provisional',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'Primeros 12 meses: no manejar de 11:00 p. m. a 5:00 a. m.',
        'Primeros 12 meses: sin pasajeros menores de 20 años sin un adulto con licencia de 25+.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath texasPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Licencia de aprendiz',
      summary: 'Solicita desde los 15 años tras completar las horas teóricas de educación vial.',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista del DPS.',
        'Lleva consentimiento de padres/tutores y comprobantes de residencia en Texas.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '30 horas supervisadas (10 de noche) y espera de 6 meses.',
      details: [
        'Incluye 14 horas de instrucción práctica de educación vial.',
        'El supervisor debe tener 21+ años y al menos 1 año con licencia vigente.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Completa el programa ITTD y aprueba el examen práctico a los 16+.',
      details: [
        'Mira el video Impact Texas Teen Drivers (ITTD) dentro de los 90 días previos al examen.',
        'Lleva tu bitácora completa de 30 horas de práctica.',
      ],
    ),
    LicenseStep(
      title: 'Licencia provisional',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'No manejar de 12:00 a. m. a 5:00 a. m. (salvo trabajo, escuela o emergencia).',
        'Máximo 1 pasajero menor de 21 años que no sea familiar.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Se convierte al cumplir 18 años.',
    ),
  ],
);

const LicensePath floridaPathEs = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: 'Licencia de aprendiz',
      summary: 'Solicita desde los 15 años tras completar el curso TLSAE.',
      details: [
        'Completa el curso de 4 horas sobre Leyes de Tránsito y Abuso de Sustancias.',
        'Aprueba los exámenes de conocimientos Clase E y de la vista.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (10 de noche) y espera de 12 meses.',
      details: [
        'Primeros 3 meses: solo durante el día; después hasta las 10:00 p. m.',
        'El supervisor debe ser un conductor con licencia de 21+ años en el asiento delantero.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Presenta el examen práctico a partir de los 16 años cuando seas elegible.',
      details: [
        'Lleva la certificación de padres/tutores de las 50 horas supervisadas.',
      ],
    ),
    LicenseStep(
      title: 'Licencia intermedia',
      summary: 'Aplican restricciones de horario para 16 y 17 años.',
      details: [
        '16 años: no manejar de 11:00 p. m. a 6:00 a. m. sin un adulto con licencia de 21+ (o trabajo).',
        '17 años: no manejar de 1:00 a. m. a 5:00 a. m. sin un adulto con licencia de 21+ (o trabajo).',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath newYorkPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita a los 16+ con consentimiento de padres y aprueba el examen escrito.',
      details: [
        'Aprueba los exámenes escrito y de la vista del DMV.',
        'Aplican reglas regionales de horarios y práctica en NYC y Long Island.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (15 de noche) y espera de 6 meses.',
      details: [
        'Completa el curso pre-licencia de 5 horas (o educación vial).',
        'El padre o tutor certifica las horas en el formulario MV-262.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Reserva el examen práctico del NYSDMV al cumplir la espera y horas.',
      details: [
        'Lleva tu permiso, certificado del curso de 5 horas y el MV-262 firmado.',
      ],
    ),
    LicenseStep(
      title: 'Licencia juvenil (DJ)',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'Máximo 1 pasajero menor de 21 años (sin contar familia inmediata).',
        'Aplican límites nocturnos regionales en Upstate NY, Long Island y NYC.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Se convierte en Clase D a los 18 (o a los 17 con educación vial aprobada).',
    ),
  ],
);

const LicensePath pennsylvaniaPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita a los 16+ con examen médico (DL-180) y consentimiento.',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista de PennDOT.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '65 horas supervisadas (10 noche, 5 clima adverso) durante 6 meses.',
      details: [
        'Incluye 5 horas manejando en mal clima.',
        'El supervisor debe tener 21+ años (o padre, tutor o cónyuge de 18+).',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Programa el examen práctico de PennDOT tras 6 meses y 65 horas.',
      details: [
        'Lleva la certificación de padres/tutores por las 65 horas.',
      ],
    ),
    LicenseStep(
      title: 'Licencia juvenil',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'No manejar de 11:00 p. m. a 5:00 a. m. (salvo trabajo o servicio voluntario).',
        'Primeros 6 meses: máx. 1 pasajero menor de 18 no familiar; máx. 3 después.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Se actualiza a los 18 (o a los 17½ con educación vial e historial limpio).',
    ),
  ],
);

const LicensePath illinoisPathEs = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permiso de instrucción',
      summary: 'Solicita desde los 15 años inscrito en un curso aprobado de educación vial.',
      details: [
        'Aprueba los exámenes escrito y de la vista de la Secretaría de Estado.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (10 de noche) y espera de 9 meses.',
      details: [
        'El supervisor debe tener 21+ años y al menos 1 año con licencia.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Presenta el examen a los 16+ tras educación vial y espera de 9 meses.',
      details: [
        'Lleva tu bitácora firmada de 50 horas y el certificado de educación vial.',
      ],
    ),
    LicenseStep(
      title: 'Fase inicial de licencia',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'Horario restringido: Dom–Jue 10:00 p. m.–6:00 a. m.; Vie–Sáb 11:00 p. m.–6:00 a. m.',
        'Primeros 12 meses: máximo 1 pasajero menor de 20 años no familiar.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath ohioPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso temporal (TIPIC)',
      summary: 'Solicita desde los 15½ con consentimiento de padres y aprueba el examen.',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista del BMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (10 de noche) y espera de 6 meses.',
      details: [
        'Completa educación vial (24 h teóricas, 8 h prácticas al volante).',
        'Un padre o tutor debe firmar una declaración notariada de 50 horas.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Aprueba los exámenes de manejo y maniobrabilidad del BMV a los 16+.',
      details: [
        'Lleva el certificado de educación vial y la declaración notariada de 50 horas.',
      ],
    ),
    LicenseStep(
      title: 'Licencia probatoria',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'Primeros 12 meses: no manejar de 12:00 a. m. a 6:00 a. m. y máx. 1 pasajero no familiar.',
        'Después de 12 meses hasta los 18: no manejar de 1:00 a. m. a 5:00 a. m. sin un padre.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath newJerseyPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita a los 16+ en una escuela de manejo (o a los 17+ en el MVC).',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista del MVC.',
        'A los 16, requiere 6 horas de instrucción práctica en escuela de manejo.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (10 de noche) y 6+ meses de práctica.',
      details: [
        'Debe tener al menos 17 años antes de presentar el examen práctico.',
        'El supervisor debe tener 21+ años y 3+ años con licencia de NJ.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Aprueba el examen práctico del MVC a los 17+ con tu certificación de 50 horas.',
      details: [
        'El auto del examen debe tener freno de emergencia accesible desde el centro o pedal.',
      ],
    ),
    LicenseStep(
      title: 'Licencia probatoria',
      summary: 'Restringida por 1 año; coloca calcomanías rojas GDL en las placas.',
      details: [
        'No manejar de 11:01 p. m. a 5:00 a. m.',
        'Máx. 1 pasajero fuera del hogar salvo que viaje con un padre o tutor.',
      ],
    ),
    LicenseStep(
      title: 'Licencia básica (completa)',
      summary: 'Actualiza en el MVC tras 1 año de manejo probatorio (a los 18+).',
    ),
  ],
);

const LicensePath northCarolinaPathEs = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje Nivel 1',
      summary: 'Solicita desde los 15 años tras completar educación vial aprobada.',
      details: [
        'Aprueba los exámenes escrito, de señales y de la vista del DMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '60 horas supervisadas (10 de noche) y espera de 9 meses.',
      details: [
        'Primeros 6 meses: manejar solo entre 5:00 a. m. y 9:00 p. m.',
        'Después de 6 meses: manejar a cualquier hora con un supervisor calificado.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Aprueba el examen práctico del DMV a los 16+ para pasar al Nivel 2.',
      details: [
        'Lleva tu bitácora firmada de 60 horas de manejo.',
      ],
    ),
    LicenseStep(
      title: 'Licencia provisional Nivel 2',
      summary: 'Manejo sin supervisión con límites de horario y pasajeros.',
      details: [
        'No manejar de 9:00 p. m. a 5:00 a. m. (salvo trabajo o servicio voluntario).',
        'Máximo 1 pasajero menor de 21 años (sin contar familia inmediata).',
      ],
    ),
    LicenseStep(
      title: 'Provisional completa Nivel 3',
      summary: 'Elegible tras 6 meses sin infracciones + 12 horas extra (o a los 18).',
    ),
  ],
);

const LicensePath virginiaPathEs = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita desde los 15½ con consentimiento de padres y aprueba el examen.',
      details: [
        'Aprueba el examen de dos partes (señales y conocimientos) y el de la vista.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '45 horas supervisadas (15 de noche) y espera de 9 meses.',
      details: [
        'Completa educación vial (incluyendo 7 periodos de práctica al volante).',
        'El supervisor debe tener 21+ años (o familiar con licencia de 18+).',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Completa el examen práctico a partir de los 16 años y 3 meses.',
      details: [
        'Lleva la certificación de padres de 45 horas y constancia de educación vial.',
      ],
    ),
    LicenseStep(
      title: 'Licencia provisional',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'No manejar de 12:00 a. m. a 4:00 a. m. (con excepciones de trabajo/escuela).',
        'Primer año: máx. 1 pasajero menor de 21 no familiar (máx. 3 después hasta los 18).',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath newHampshirePathEs = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Elegibilidad para practicar',
      summary: 'NH no emite permiso de aprendizaje; la práctica inicia a los 15½.',
      details: [
        'Debe ir acompañado por un adulto con licencia de 25+ años en el asiento delantero.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '40 horas supervisadas (10 de noche) más educación vial aprobada.',
      details: [
        'Educación vial incluye 30 h teóricas, 10 h manejando y 6 h de observación.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Solicita la licencia Youth Operator a los 16+ tras educación vial.',
      details: [
        'Aprueba los exámenes escrito, de vista y práctico del DMV; lleva la bitácora de 40 h.',
      ],
    ),
    LicenseStep(
      title: 'Licencia de Operador Juvenil',
      summary: 'Licencia con restricciones para menores de 21 años.',
      details: [
        'Menores de 18: no manejar de 1:00 a. m. a 4:00 a. m.',
        'Primeros 6 meses: máx. 1 pasajero menor de 25 no familiar sin un adulto de 25+.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Límites de horario/pasajeros terminan a los 18; estatus juvenil termina a los 21.',
    ),
  ],
);

const LicensePath connecticutPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita a los 16+ con consentimiento y aprueba el examen de 25 preguntas.',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista del DMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '40 horas supervisadas (o 30 con escuela comercial) durante 6 meses.',
      details: [
        'La espera es de 4 meses si está inscrito en educación vial escolar o comercial.',
        'Completa el curso de 8 horas de Manejo Seguro (incluye sesión de 2 h para padres).',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Reserva el examen del DMV al cumplir horas, espera y curso de Manejo Seguro.',
      details: [
        'Lleva tu bitácora firmada y el certificado de Manejo Seguro.',
      ],
    ),
    LicenseStep(
      title: 'Licencia restringida',
      summary: 'Reglas estrictas de pasajeros y horario para jóvenes de 16 y 17 años.',
      details: [
        'No manejar de 11:00 p. m. a 5:00 a. m.',
        'Primeros 6 meses: solo padres o instructor; meses 6–12: solo familia inmediata.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan automáticamente al cumplir 18 años.',
    ),
  ],
);

const LicensePath rhodeIslandPathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de instrucción limitado',
      summary: 'Solicita a los 16+ tras completar el curso de 33 horas de educación vial.',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista del DMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '50 horas supervisadas (10 de noche) y espera de 6 meses.',
      details: [
        'El supervisor debe tener 21+ años y al menos 5 años con licencia vigente.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Aprueba el examen del DMV a los 16½+ con bitácora notariada de 50 horas.',
      details: [
        'La declaración de horas debe estar firmada por padre/tutor y notariada.',
      ],
    ),
    LicenseStep(
      title: 'Licencia provisional limitada',
      summary: 'Licencia restringida durante 12 meses (o hasta cumplir 18).',
      details: [
        'No manejar de 1:00 a. m. a 5:00 a. m. (salvo trabajo o bomberos/rescate voluntario).',
        'Máximo 1 pasajero menor de 21 años que no sea familiar.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa de operador',
      summary: 'Elegible tras 12 meses sin infracciones (desde los 17½) o a los 18.',
    ),
  ],
);

const LicensePath mainePathEs = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita desde los 15 años tras completar un curso aprobado de educación vial.',
      details: [
        'Aprueba los exámenes escrito y de la vista del BMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '70 horas supervisadas (10 de noche) y espera de 6 meses.',
      details: [
        'El supervisor debe tener 20+ años y al menos 2 años con licencia vigente.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Reserva el examen del BMV a los 16+ al completar 70 horas y 6 meses.',
      details: [
        'Lleva tu bitácora firmada de 70 horas de manejo.',
      ],
    ),
    LicenseStep(
      title: 'Licencia intermedia',
      summary: 'Restringida durante los primeros 270 días (o hasta cumplir 18).',
      details: [
        'No manejar de 12:00 a. m. a 5:00 a. m.',
        'Sin pasajeros menores de 20 no familiares salvo que viaje un adulto de 20+.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan después de 270 días (o a los 18).',
    ),
  ],
);

const LicensePath vermontPathEs = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicita desde los 15 años con consentimiento y aprueba el examen escrito.',
      details: [
        'Aprueba los exámenes de conocimientos y de la vista del DMV.',
      ],
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: '40 horas supervisadas (10 de noche) y espera de 12 meses.',
      details: [
        'Completa un curso aprobado de educación vial.',
        'El supervisor debe ser padre/tutor, instructor o adulto con licencia de 25+ años.',
      ],
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Aprueba el examen del DMV a los 16+ tras el año de espera.',
      details: [
        'Lleva el certificado de educación vial y la bitácora firmada de 40 horas.',
      ],
    ),
    LicenseStep(
      title: 'Licencia de Operador Juvenil',
      summary: 'Licencia con restricciones para conductores menores de 18 años.',
      details: [
        'Primeros 3 meses: manejar solo o únicamente con padre/instructor.',
        'Meses 3–6: solo familia inmediata; privilegios completos de pasajeros tras 6 meses.',
      ],
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Se convierte a los 18 años (cumpliendo requisitos de historial limpio).',
    ),
  ],
);

const LicensePath genericPathEs = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Permiso de aprendizaje',
      summary: 'Solicítalo en el DMV de tu estado y aprueba el examen de conocimientos.',
    ),
    LicenseStep(
      title: 'Práctica supervisada',
      summary: 'Registra las horas requeridas junto a un supervisor con licencia.',
    ),
    LicenseStep(
      title: 'Examen práctico',
      summary: 'Reserva el examen práctico estatal cuando cumplas los requisitos.',
    ),
    LicenseStep(
      title: 'Licencia provisional',
      summary: 'La mayoría de los estados emiten una licencia restringida para menores de 18.',
    ),
    LicenseStep(
      title: 'Licencia completa',
      summary: 'Las restricciones se levantan con la edad o el tiempo. Verifica las reglas estatales.',
    ),
  ],
);

const Map<String, LicensePath> licensePathsEs = {
  'CA': californiaPathEs,
  'CT': connecticutPathEs,
  'FL': floridaPathEs,
  'IL': illinoisPathEs,
  'MA': massachusettsPathEs,
  'ME': mainePathEs,
  'NC': northCarolinaPathEs,
  'NH': newHampshirePathEs,
  'NJ': newJerseyPathEs,
  'NY': newYorkPathEs,
  'OH': ohioPathEs,
  'PA': pennsylvaniaPathEs,
  'RI': rhodeIslandPathEs,
  'TX': texasPathEs,
  'VT': vermontPathEs,
  'VA': virginiaPathEs,
};
