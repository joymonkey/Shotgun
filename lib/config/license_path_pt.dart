import 'license_path.dart';

/// Brazilian Portuguese translations for state permit-to-license roadmaps.
const LicensePath massachusettsPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 16 anos com autorização dos pais. Passe no exame escrito.',
      details: [
        'Leve comprovante de idade, assinatura e residência em Massachusetts.',
        'Passe no exame de vista e na prova de 25 perguntas.',
        'Um pai ou responsável deve assistir a uma aula de 2 horas para pais.',
        'Conclua um programa certificado de educação no trânsito.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '40 horas supervisionadas e espera de 6 meses com a permissão.',
      details: [
        'Pelo menos 6 dessas horas devem ser à noite.',
        'Seu supervisor deve ter 21+ anos e pelo menos 1 ano de carteira.',
        'Proibido dirigir das 0h às 5h sem um pai ou responsável.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame prático do RMV ao cumprir horas e prazo.',
      details: [
        'O aprendiz deve ter pelo menos 16 anos e meio.',
        'Leve o diário de direção assinado e a certificação do responsável.',
      ],
    ),
    LicenseStep(
      title: 'Carteira de Operador Juvenil (JOL)',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Proibido dirigir das 0h30 às 5h sem um pai ou responsável.',
        'Primeiros 6 meses: sem passageiros menores de 18 (exceto família imediata) sem um motorista habilitado de 21+ anos.',
        'Penalidades mais rígidas por excesso de velocidade e outras infrações.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'Converte automaticamente ao completar 18 anos.',
    ),
  ],
);

const LicensePath californiaPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 15½+ com curso de direção e autorização dos pais.',
      details: [
        'Conclua ou matricule-se em curso de direção aprovado pelo DMV.',
        'Passe nos exames teórico e de vista no DMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (10 à noite) e espera de 6 meses.',
      details: [
        'Conclua 6 horas de treinamento profissional ao volante.',
        'O supervisor deve ser pai/responsável ou motorista da CA com 25+ anos.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame prático do DMV a partir dos 16 anos.',
      details: [
        'Leve comprovante de 50 horas supervisionadas, 6 meses e aulas práticas.',
      ],
    ),
    LicenseStep(
      title: 'Carteira provisória',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Primeiros 12 meses: proibido dirigir das 23h às 5h.',
        'Primeiros 12 meses: sem passageiros menores de 20 sem adulto habilitado de 25+.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam automaticamente aos 18 anos.',
    ),
  ],
);

const LicensePath texasPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Licença de aprendiz',
      summary: 'Solicite aos 15+ após concluir as aulas teóricas de direção.',
      details: [
        'Passe nos exames teórico e de vista do DPS.',
        'Leve autorização dos pais/responsáveis e comprovantes de residência no Texas.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '30 horas supervisionadas (10 à noite) e espera de 6 meses.',
      details: [
        'Inclui 14 horas de instrução prática ao volante.',
        'O supervisor deve ter 21+ anos e 1+ ano de carteira válida.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Conclua o programa ITTD e passe no exame prático aos 16+.',
      details: [
        'Assista ao vídeo Impact Texas Teen Drivers (ITTD) até 90 dias antes do exame.',
        'Leve seu diário completo de 30 horas de prática.',
      ],
    ),
    LicenseStep(
      title: 'Carteira provisória',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Proibido dirigir das 0h às 5h (exceto trabalho, escola ou emergência).',
        'Máximo de 1 passageiro menor de 21 anos fora da família.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'Converte ao completar 18 anos.',
    ),
  ],
);

const LicensePath floridaPathPt = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: 'Licença de aprendiz',
      summary: 'Solicite aos 15+ após concluir o curso TLSAE.',
      details: [
        'Conclua o curso de 4 horas sobre Leis de Trânsito e Abuso de Substâncias.',
        'Passe nos exames teórico Classe E e de vista.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (10 à noite) e espera de 12 meses.',
      details: [
        'Primeiros 3 meses: somente durante o dia; depois até as 22h.',
        'O supervisor deve ser um motorista habilitado de 21+ anos no banco da frente.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Faça o exame prático aos 16+ quando estiver apto.',
      details: [
        'Leve a certificação dos pais/responsáveis das 50 horas supervisionadas.',
      ],
    ),
    LicenseStep(
      title: 'Carteira intermediária',
      summary: 'Restrições de horário se aplicam aos 16 e 17 anos.',
      details: [
        '16 anos: proibido dirigir das 23h às 6h sem adulto habilitado de 21+ (ou trabalho).',
        '17 anos: proibido dirigir da 1h às 5h sem adulto habilitado de 21+ (ou trabalho).',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam automaticamente aos 18 anos.',
    ),
  ],
);

const LicensePath newYorkPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 16+ com autorização dos pais e passe na prova escrita.',
      details: [
        'Passe nos exames escrito e de vista do DMV.',
        'Regras regionais de horário se aplicam em NYC e Long Island.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (15 à noite) e espera de 6 meses.',
      details: [
        'Conclua o curso pré-habilitação de 5 horas (ou autoescola).',
        'O pai/responsável certifica as horas no formulário MV-262.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame prático do NYSDMV após cumprir prazo e horas.',
      details: [
        'Leve sua permissão, certificado do curso de 5 horas e o MV-262 assinado.',
      ],
    ),
    LicenseStep(
      title: 'Carteira juvenil (DJ)',
      summary: 'Carteira restrita para motoristas menores de 18 anos.',
      details: [
        'Máximo de 1 passageiro menor de 21 anos (exceto família imediata).',
        'Limites noturnos regionais valem em Upstate NY, Long Island e NYC.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'Converte para Classe D aos 18 (ou aos 17 com curso aprovado).',
    ),
  ],
);

const LicensePath pennsylvaniaPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 16+ com exame médico (DL-180) e autorização dos pais.',
      details: [
        'Passe nos exames teórico e de vista do PennDOT.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '65 horas supervisionadas (10 noite, 5 clima adverso) em 6 meses.',
      details: [
        'Inclui 5 horas dirigindo em mau tempo.',
        'O supervisor deve ter 21+ anos (ou pai, responsável ou cônjuge de 18+).',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame do PennDOT após 6 meses e 65 horas.',
      details: [
        'Leve a certificação dos pais/responsáveis de todas as 65 horas.',
      ],
    ),
    LicenseStep(
      title: 'Carteira juvenil',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Proibido dirigir das 23h às 5h (exceto trabalho ou serviço voluntário).',
        'Primeiros 6 meses: máx. 1 passageiro menor de 18 fora da família; máx. 3 depois.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'Atualiza aos 18 (ou 17½ com autoescola e histórico limpo).',
    ),
  ],
);

const LicensePath illinoisPathPt = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permissão de instrução',
      summary: 'Solicite aos 15+ matriculado em curso aprovado de direção.',
      details: [
        'Passe nos exames escrito e de vista da Secretaria de Estado.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (10 à noite) e espera de 9 meses.',
      details: [
        'O supervisor deve ter 21+ anos e 1+ ano de carteira.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Faça o exame aos 16+ após o curso e os 9 meses de espera.',
      details: [
        'Leve o diário assinado de 50 horas e o certificado do curso.',
      ],
    ),
    LicenseStep(
      title: 'Fase inicial de habilitação',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Horário restrito: Dom–Qui 22h–6h; Sex–Sáb 23h–6h.',
        'Primeiros 12 meses: máx. 1 passageiro menor de 20 fora da família.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam automaticamente aos 18 anos.',
    ),
  ],
);

const LicensePath ohioPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão temporária (TIPIC)',
      summary: 'Solicite aos 15½+ com autorização dos pais e passe no exame.',
      details: [
        'Passe nos exames teórico e de vista do BMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (10 à noite) e espera de 6 meses.',
      details: [
        'Conclua o curso de direção (24 h teóricas, 8 h práticas).',
        'O responsável deve assinar uma declaração autenticada (notarized) de 50 horas.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Passe nos exames de direção e manobra do BMV aos 16+.',
      details: [
        'Leve o certificado do curso e a declaração autenticada de 50 horas.',
      ],
    ),
    LicenseStep(
      title: 'Carteira probatória',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Primeiros 12 meses: proibido dirigir das 0h às 6h e máx. 1 passageiro fora da família.',
        'Após 12 meses até os 18: proibido dirigir da 1h às 5h sem um pai.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam automaticamente aos 18 anos.',
    ),
  ],
);

const LicensePath newJerseyPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 16+ por uma autoescola (ou aos 17+ no MVC).',
      details: [
        'Passe nos exames teórico e de vista do MVC.',
        'Aos 16, exige 6 horas de aula prática em autoescola.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (10 à noite) e 6+ meses de prática.',
      details: [
        'Deve ter pelo menos 17 anos antes de fazer o exame prático.',
        'O supervisor deve ter 21+ anos e 3+ anos de carteira de NJ.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Passe no exame prático do MVC aos 17+ com certificação de 50 horas.',
      details: [
        'O carro do exame deve ter freio de emergência acessível no centro ou pedal.',
      ],
    ),
    LicenseStep(
      title: 'Carteira probatória',
      summary: 'Restrita por 1 ano; use adesivos vermelhos GDL nas placas.',
      details: [
        'Proibido dirigir das 23h01 às 5h.',
        'Máx. 1 passageiro fora da casa, salvo acompanhado de pai ou responsável.',
      ],
    ),
    LicenseStep(
      title: 'Carteira básica (completa)',
      summary: 'Atualize no MVC após 1 ano de direção probatória (aos 18+).',
    ),
  ],
);

const LicensePath northCarolinaPathPt = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz Nível 1',
      summary: 'Solicite aos 15+ após concluir um curso aprovado de direção.',
      details: [
        'Passe nos exames escrito, de placas e de vista do DMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '60 horas supervisionadas (10 à noite) e espera de 9 meses.',
      details: [
        'Primeiros 6 meses: dirigir apenas entre 5h e 21h.',
        'Após 6 meses: dirigir a qualquer hora com supervisor qualificado.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Passe no exame do DMV aos 16+ para alcançar o Nível 2.',
      details: [
        'Leve seu diário assinado de 60 horas de direção.',
      ],
    ),
    LicenseStep(
      title: 'Provisória Nível 2',
      summary: 'Direção sem supervisão com limites de horário e passageiros.',
      details: [
        'Proibido dirigir das 21h às 5h (salvo trabalho ou serviço voluntário).',
        'Máximo de 1 passageiro menor de 21 anos (fora família imediata).',
      ],
    ),
    LicenseStep(
      title: 'Provisória completa Nível 3',
      summary: 'Apto após 6 meses sem infrações + 12 horas extras (ou aos 18).',
    ),
  ],
);

const LicensePath virginiaPathPt = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 15½+ com autorização dos pais e passe no exame.',
      details: [
        'Passe na prova em duas partes (placas e conhecimentos) e no exame de vista.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '45 horas supervisionadas (15 à noite) e espera de 9 meses.',
      details: [
        'Conclua a educação no trânsito (incluindo 7 períodos práticos).',
        'O supervisor deve ter 21+ anos (ou familiar habilitado de 18+).',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Conclua o exame prático a partir de 16 anos e 3 meses.',
      details: [
        'Leve a certificação dos pais de 45 horas e certificado do curso.',
      ],
    ),
    LicenseStep(
      title: 'Carteira provisória',
      summary: 'Carteira com restrições para motoristas menores de 18 anos.',
      details: [
        'Proibido dirigir das 0h às 4h (com exceções de trabalho/escola).',
        'Primeiro ano: máx. 1 passageiro menor de 21 fora da família (máx. 3 depois até 18).',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam automaticamente aos 18 anos.',
    ),
  ],
);

const LicensePath newHampshirePathPt = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Elegibilidade para praticar',
      summary: 'NH não emite permissão de aprendiz; a prática começa aos 15½.',
      details: [
        'Deve estar acompanhado de adulto habilitado de 25+ anos no banco da frente.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '40 horas supervisionadas (10 à noite) mais curso aprovado.',
      details: [
        'O curso inclui 30 h teóricas, 10 h dirigindo e 6 h de observação.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Solicite a carteira Youth Operator aos 16+ após o curso.',
      details: [
        'Passe nos exames escrito, de vista e prático do DMV; leve o diário de 40 h.',
      ],
    ),
    LicenseStep(
      title: 'Carteira de Operador Juvenil',
      summary: 'Carteira restrita para motoristas menores de 21 anos.',
      details: [
        'Menores de 18: proibido dirigir da 1h às 4h.',
        'Primeiros 6 meses: máx. 1 passageiro menor de 25 fora da família sem adulto de 25+.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'Limites de horário/passageiros acabam aos 18; status juvenil acaba aos 21.',
    ),
  ],
);

const LicensePath connecticutPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 16+ com autorização e passe na prova de 25 perguntas.',
      details: [
        'Passe nos exames teórico e de vista do DMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '40 horas supervisionadas (ou 30 com autoescola) durante 6 meses.',
      details: [
        'O prazo é de 4 meses se matriculado em curso escolar ou comercial.',
        'Conclua o curso de 8 horas de Direção Segura (inclui 2 h para pais).',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame do DMV após cumprir horas, prazo e Direção Segura.',
      details: [
        'Leve o diário assinado e o certificado de Direção Segura.',
      ],
    ),
    LicenseStep(
      title: 'Carteira restrita',
      summary: 'Regras rígidas de passageiros e horário para 16 e 17 anos.',
      details: [
        'Proibido dirigir das 23h às 5h.',
        'Primeiros 6 meses: apenas pais/instrutor; meses 6–12: apenas família imediata.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam automaticamente aos 18 anos.',
    ),
  ],
);

const LicensePath rhodeIslandPathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de instrução limitada',
      summary: 'Solicite aos 16+ após concluir o curso de 33 horas.',
      details: [
        'Passe nos exames teórico e de vista do DMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '50 horas supervisionadas (10 à noite) e espera de 6 meses.',
      details: [
        'O supervisor deve ter 21+ anos e 5+ anos de carteira válida.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Passe no exame do DMV aos 16½+ com diário autenticado de 50 horas.',
      details: [
        'A declaração de horas deve ser assinada pelo responsável e autenticada (notarized).',
      ],
    ),
    LicenseStep(
      title: 'Carteira provisória limitada',
      summary: 'Carteira restrita por 12 meses (ou até os 18 anos).',
      details: [
        'Proibido dirigir da 1h às 5h (exceto trabalho ou bombeiros/resgate voluntário).',
        'Máximo de 1 passageiro menor de 21 anos fora da família.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa de operador',
      summary: 'Apto após 12 meses sem infrações (aos 17½+) ou aos 18.',
    ),
  ],
);

const LicensePath mainePathPt = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 15+ após concluir um curso aprovado de direção.',
      details: [
        'Passe nos exames escrito e de vista do BMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '70 horas supervisionadas (10 à noite) e espera de 6 meses.',
      details: [
        'O supervisor deve ter 20+ anos e 2+ anos de carteira válida.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame do BMV aos 16+ ao cumprir 70 horas e 6 meses.',
      details: [
        'Leve seu diário assinado de 70 horas de direção.',
      ],
    ),
    LicenseStep(
      title: 'Carteira intermediária',
      summary: 'Restrita pelos primeiros 270 dias (ou até os 18 anos).',
      details: [
        'Proibido dirigir das 0h às 5h.',
        'Sem passageiros menores de 20 fora da família sem adulto de 20+ anos.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam após 270 dias (ou aos 18).',
    ),
  ],
);

const LicensePath vermontPathPt = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite aos 15+ com autorização dos pais e passe no exame escrito.',
      details: [
        'Passe nos exames teórico e de vista do DMV.',
      ],
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: '40 horas supervisionadas (10 à noite) e espera de 12 meses.',
      details: [
        'Conclua um curso aprovado de educação no trânsito.',
        'O supervisor deve ser pai/responsável, instrutor ou adulto habilitado de 25+.',
      ],
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Passe no exame do DMV aos 16+ após o prazo de 1 ano.',
      details: [
        'Leve o certificado do curso e o diário assinado de 40 horas.',
      ],
    ),
    LicenseStep(
      title: 'Carteira de Operador Juvenil',
      summary: 'Carteira restrita para motoristas menores de 18 anos.',
      details: [
        'Primeiros 3 meses: dirigir sozinho ou apenas com pai/instrutor.',
        'Meses 3–6: apenas família imediata; privilégios completos após 6 meses.',
      ],
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'Converte aos 18 anos (cumprindo requisitos de histórico limpo).',
    ),
  ],
);

const LicensePath genericPathPt = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Permissão de aprendiz',
      summary: 'Solicite no DMV do seu estado e passe no exame teórico.',
    ),
    LicenseStep(
      title: 'Prática supervisionada',
      summary: 'Registre as horas obrigatórias com um supervisor habilitado.',
    ),
    LicenseStep(
      title: 'Exame prático',
      summary: 'Agende o exame prático estadual quando estiver apto.',
    ),
    LicenseStep(
      title: 'Carteira provisória',
      summary: 'A maioria dos estados emite carteira restrita para menores de 18.',
    ),
    LicenseStep(
      title: 'Carteira completa',
      summary: 'As restrições terminam com a idade ou tempo. Verifique seu estado.',
    ),
  ],
);

const Map<String, LicensePath> licensePathsPt = {
  'CA': californiaPathPt,
  'CT': connecticutPathPt,
  'FL': floridaPathPt,
  'IL': illinoisPathPt,
  'MA': massachusettsPathPt,
  'ME': mainePathPt,
  'NC': northCarolinaPathPt,
  'NH': newHampshirePathPt,
  'NJ': newJerseyPathPt,
  'NY': newYorkPathPt,
  'OH': ohioPathPt,
  'PA': pennsylvaniaPathPt,
  'RI': rhodeIslandPathPt,
  'TX': texasPathPt,
  'VT': vermontPathPt,
  'VA': virginiaPathPt,
};
