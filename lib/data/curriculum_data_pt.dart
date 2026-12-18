import '../models/curriculum.dart';
import 'curriculum_data.dart';

/// Brazilian Portuguese translations for the 6-phase driving curriculum and attributions.
const List<EducationalAttribution> curriculumAttributionsPt = [
  EducationalAttribution(
    title: "The Parent's Supervised Driving Program (Programa de Direção Supervisionada para Pais)",
    developer:
        'Safe Roads Alliance em colaboração com órgãos estaduais de trânsito (ex.: RMV de Massachusetts, DMV da Califórnia e DOTs participantes).',
    focus:
        '13 habilidades centrais ao volante, progressão de ambientes e orientações estruturadas de acompanhamento para pais.',
  ),
  EducationalAttribution(
    title: 'The 45-Hour Parent/Teen Driving Guide (Guia de 45 Horas para Pais e Jovens)',
    developer:
        'Departamento de Educação da Virgínia (VDOE) e Departamento de Veículos Motorizados da Virgínia.',
    focus:
        'Listas detalhadas por competência ao volante, metas de horas e critérios progressivos de domínio.',
  ),
  EducationalAttribution(
    title: 'Padrões Administrativos Nacionais de Educação no Trânsito para Jovens (NTDETAS)',
    developer:
        'Association of National Stakeholders in Traffic Safety Education (ANSTSE) e American Driver and Traffic Safety Education Association (ADTSEA).',
    focus:
        'Padrões nacionais de educação no trânsito, modelos visuais IPDE e protocolos de reconhecimento de perigos.',
  ),
];

const List<CurriculumPhase> curriculumPhasesPt = [
  // -------------------------------------------------------------
  // FASE 1
  // -------------------------------------------------------------
  CurriculumPhase(
    id: 'phase_1',
    phaseNumber: 1,
    title: 'Cabine e fundamentos em baixa velocidade',
    environment: 'Estacionamento vazio ou pátio escolar amplo (0–15 mph)',
    targetHoursMin: 3,
    targetHoursMax: 5,
    milestoneBadgeName: 'Mestre da Cabine',
    milestoneBadgeDescription:
        'Dominou ergonomia da cabine, controle de pedais, direção e estacionamento em vaga em baixa velocidade.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_1_1',
        lessonNumber: '1.1',
        title: 'Ergonomia da cabine e ajuste dos espelhos',
        shortTitle: 'Cabine e espelhos',
        parentCoachingCue:
            'Deixe o aprendiz ajustar tudo sem sua ajuda. Confira se consegue pisar o freio até o fundo sem esticar completamente a perna.',
        tasks: [
          CurriculumTask(
            id: 'task_1_1_1',
            title: 'Posição do banco e encosto de cabeça',
            description:
                'Quadril bem apoiado no banco, leve flexão no joelho ao frear a fundo e 25–30 cm (10–12 pol.) entre o peito e o airbag do volante.',
          ),
          CurriculumTask(
            id: 'task_1_1_2',
            title: 'Ajuste dos espelhos para ponto cego',
            description:
                'Ajuste os espelhos laterais para fora até a carroceria quase sumir de vista, reduzindo os pontos cegos.',
          ),
          CurriculumTask(
            id: 'task_1_1_3',
            title: 'Painel e controles secundários',
            description:
                'Localize de forma independente limpadores, desembaçadores, pisca-alerta, farol alto e freio de mão sem tirar os olhos da pista por mais de 1 segundo.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Precisa de ajuda do supervisor ou ajuste manual de banco e espelhos.',
          level2Description:
              'Ajusta banco e espelhos sozinho; encontra controles básicos quando solicitado.',
          level3Description:
              'Faz toda a preparação da cabine com fluidez antes de ligar o motor.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_2',
        lessonNumber: '1.2',
        title: 'Controle de pedais e frenagem de precisão',
        shortTitle: 'Pedais e frenagem',
        parentCoachingCue:
            'Observe o pé direito. O calcanhar deve ficar apoiado no assoalho entre o acelerador e o freio, girando de um pedal para o outro.',
        tasks: [
          CurriculumTask(
            id: 'task_1_2_1',
            title: 'Apoio do calcanhar como pivô',
            description:
                'Calcanhar apoiado no piso em frente ao freio, girando até o acelerador sem tirar o calcanhar do chão.',
          ),
          CurriculumTask(
            id: 'task_1_2_2',
            title: 'Frenagem progressiva',
            description:
                'Aplique ~70% de pressão inicialmente e alivie levemente antes da parada total para eliminar o tranco final.',
          ),
          CurriculumTask(
            id: 'task_1_2_3',
            title: 'Parada no ponto alvo',
            description:
                'Pare suavemente alinhando o para-choque dianteiro sobre uma faixa pintada ou cone de referência.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Levanta a perna inteira para frear; paradas bruscas e com trancos.',
          level2Description:
              'Gira o pé no calcanhar; para suavemente perto da linha alvo.',
          level3Description:
              'Executa constantemente paradas suaves, sem tranco e exatamente na marca.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_3',
        lessonNumber: '1.3',
        title: 'Geometria de direção e trajetória lenta',
        shortTitle: 'Direção e controle',
        parentCoachingCue:
            'Lembre-o de manter a cabeça erguida. Deve olhar para onde quer que o carro vá, não para o capô ou para-choque.',
        tasks: [
          CurriculumTask(
            id: 'task_1_3_1',
            title: 'Posição das mãos e técnica de volante',
            description:
                'Mantenha pegada em 9 e 3 ou 8 e 4; pratique direção empurra-puxa e mão sobre mão controlada sem cruzar as mãos em retas.',
          ),
          CurriculumTask(
            id: 'task_1_3_2',
            title: 'Acompanhamento visual do alvo',
            description:
                'Mantenha o olhar alto 15+ metros à frente nas curvas em vez de olhar para o asfalto logo à frente do carro.',
          ),
          CurriculumTask(
            id: 'task_1_3_3',
            title: 'Marcha à ré em linha reta e giros',
            description:
                'Dê ré em linha reta por 30 metros com a mão esquerda às 12 horas olhando sobre o ombro direito; faça curvas de 90° de ré para vagas vazias.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Cruza os braços sem jeito; olha para o capô; ziguezagueia na ré.',
          level2Description:
              'Transições suaves de mãos; mantém o olhar à frente; dá ré reto com poucas correções.',
          level3Description:
              'Colocação impecável das mãos e olhar; controle seguro em baixa velocidade.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_1_4',
        lessonNumber: '1.4',
        title: 'Estacionamento em vaga e orientação do carro',
        shortTitle: 'Estacionamento',
        parentCoachingCue:
            'Ensine a usar os espelhos laterais para checar a distância das faixas assim que o carro entra na vaga.',
        tasks: [
          CurriculumTask(
            id: 'task_1_4_1',
            title: 'Entrada perpendicular (90°)',
            description:
                'Prepare a aproximação, use pontos de referência (espelho alinhado com a primeira linha antes de virar) e centralize entre as faixas.',
          ),
          CurriculumTask(
            id: 'task_1_4_2',
            title: 'Estacionamento em 45°',
            description:
                'Aproxime-se a 45° e centralize o veículo dentro das marcas na primeira tentativa sem pisar nas faixas.',
          ),
          CurriculumTask(
            id: 'task_1_4_3',
            title: 'Procedimento de desligamento seguro',
            description:
                'Colocar em Park -> Acionar freio de estacionamento -> Desligar motor -> Soltar cinto.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Estacionado torto ou sobre as linhas; esquece o freio de estacionamento.',
          level2Description:
              'Centralizado na vaga com pequenos ajustes; completa o desligamento corretamente.',
          level3Description:
              'Entra limpo e centralizado de primeira; assegura o veículo automaticamente.',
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
    title: 'Ruas residenciais e vias tranquilas',
    environment: 'Bairros residenciais de 20–25 mph com pouco trânsito transversal',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Navegador de Bairro',
    milestoneBadgeDescription:
        'Demonstrou centralização na faixa, varredura visual de 12–15 s, preferência em PARE de 4 vias, retornos e estacionamento em ladeira.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_2_1',
        lessonNumber: '2.1',
        title: 'Posicionamento na faixa e antecipação visual',
        shortTitle: 'Faixa e visão',
        parentCoachingCue:
            'Pergunte qual a cor do terceiro carro lá na frente. Isso incentiva olhar 12–15 segundos adiante em vez de focar logo à frente do carro.',
        tasks: [
          CurriculumTask(
            id: 'task_2_1_1',
            title: 'Centralização na faixa (LP1)',
            description:
                'Alinhe o centro do veículo usando referências visuais, evitando encostar no meio-fio ou derivar para a faixa central.',
          ),
          CurriculumTask(
            id: 'task_2_1_2',
            title: 'Varredura visual de 12–15 segundos',
            description:
                'Olhe 1 a 2 quarteirões à frente observando bolas, portas abrindo, carros saindo de ré, pedestres e vans de entrega.',
          ),
          CurriculumTask(
            id: 'task_2_1_3',
            title: 'Controle constante de velocidade',
            description:
                'Mantenha 20–25 mph estáveis sem olhar o tempo todo para o velocímetro nem acelerar aos trancos.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Cola no meio-fio ou na linha central; velocidade oscila >5 mph; olha apenas 2 s à frente.',
          level2Description:
              'Mantém posição centralizada e velocidade estável; identifica riscos com antecedência.',
          level3Description:
              'Direção suave e centralizada com excelente antecipação visual contínua.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_2',
        lessonNumber: '2.2',
        title: 'Cruzamentos e direito de preferência',
        shortTitle: 'Cruzamentos',
        parentCoachingCue:
            "Lembre o motorista: 'Olhe esquerda, centro, direita e esquerda de novo antes de atravessar qualquer cruzamento, mesmo com sinal verde.'",
        tasks: [
          CurriculumTask(
            id: 'task_2_2_1',
            title: 'Varredura Esquerda-Centro-Direita-Esquerda',
            description:
                'Demonstre movimento ativo de cabeça em cada cruzamento antes de entrar na interseção.',
          ),
          CurriculumTask(
            id: 'task_2_2_2',
            title: 'Preferência em PARE de 4 vias',
            description:
                'Identifique corretamente a ordem de chegada e dê preferência a quem está à direita em chegadas simultâneas.',
          ),
          CurriculumTask(
            id: 'task_2_2_3',
            title: 'Cruzamentos em T sem sinalização',
            description:
                'Reconheça a preferência ao entrar de uma rua que termina para uma via contínua.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Hesita em PARE de 4 vias; esquece de olhar para os lados; precisa de ajuda sobre quem vai primeiro.',
          level2Description:
              'Observa cruzamentos com constância; identifica corretamente a ordem de preferência.',
          level3Description:
              'Antecipa riscos nos cruzamentos e toma decisões rápidas e corretas de preferência.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_3',
        lessonNumber: '2.3',
        title: 'Manobras de retorno em espaços apertados',
        shortTitle: 'Retorno em 3 pontos',
        parentCoachingCue:
            'No retorno em 3 pontos, reforce checar os 360 graus ao redor do carro antes de engatar a ré.',
        tasks: [
          CurriculumTask(
            id: 'task_2_3_1',
            title: 'Retorno em 3 pontos (em K)',
            description:
                'Checagem 360° -> seta esquerda -> cruzar -> checagem 360° -> ré virando tudo à direita -> seguir adiante com segurança.',
          ),
          CurriculumTask(
            id: 'task_2_3_2',
            title: 'Retorno em 2 pontos usando entrada',
            description:
                'Entrar de ré em uma garagem à direita ou de frente em uma à esquerda para retornar com segurança.',
          ),
          CurriculumTask(
            id: 'task_2_3_3',
            title: 'Retornos em ruas sem saída (cul-de-sac)',
            description:
                'Faça o retorno circular respeitando carros estacionados e espaços estreitos.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Esquece a checagem 360° antes da ré; encosta no meio-fio durante a manobra.',
          level2Description:
              'Conclui o retorno com segurança; evita meio-fio; observa o trânsito entre marchas.',
          level3Description:
              'Manobra fluida, bem calculada e com total noção espacial.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_2_4',
        lessonNumber: '2.4',
        title: 'Estacionamento junto ao meio-fio e ladeiras',
        shortTitle: 'Ladeiras e meio-fio',
        parentCoachingCue:
            'Regra prática: Subida com meio-fio = rodas para a esquerda. Em qualquer outro caso em ladeira (descida ou subida sem meio-fio), vire as rodas para a direita.',
        tasks: [
          CurriculumTask(
            id: 'task_2_4_1',
            title: 'Estacionar em subida com meio-fio',
            description:
                'Vire o volante todo à esquerda (para fora do meio-fio), deixe encostar suavemente no meio-fio e puxe o freio de mão.',
          ),
          CurriculumTask(
            id: 'task_2_4_2',
            title: 'Descida ou subida sem meio-fio',
            description:
                'Vire o volante todo à direita (para o acostamento/meio-fio) para o carro sair da pista se os freios falharem; puxe o freio de mão.',
          ),
          CurriculumTask(
            id: 'task_2_4_3',
            title: 'Sequência segura em ladeira',
            description:
                'Colocar em Neutro -> Puxar freio de mão para segurar o peso -> Colocar em Park.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Confunde a direção das rodas; deixa o peso todo apoiado no câmbio em Park.',
          level2Description:
              'Vira as rodas na direção correta; usa corretamente o freio de mão em ladeiras.',
          level3Description:
              'Executa automaticamente o protocolo de ladeira conforme inclinação e meio-fio.',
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
    title: 'Avenidas de múltiplas faixas e zonas comerciais',
    environment: 'Avenidas de 30–45 mph com várias faixas, comércio e semáforos',
    targetHoursMin: 8,
    targetHoursMax: 10,
    milestoneBadgeName: 'Confiante no Trânsito',
    milestoneBadgeDescription:
        'Executou com fluidez mudanças de faixa SMOG, semáforos complexos, faixas centrais de conversão e baliza paralela.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_3_1',
        lessonNumber: '3.1',
        title: 'Mudança de faixa e protocolo SMOG',
        shortTitle: 'Mudança de faixa',
        parentCoachingCue:
            'Primeiro dê seta, depois olhe os espelhos e então olhe por cima do ombro. Não gire o volante enquanto vira a cabeça!',
        tasks: [
          CurriculumTask(
            id: 'task_3_1_1',
            title: 'Execução do protocolo SMOG',
            description:
                'Seta -> Retrovisor interno -> Espelho lateral -> Olhada por cima do ombro (ponto cego).',
          ),
          CurriculumTask(
            id: 'task_3_1_2',
            title: 'Manter velocidade na mudança',
            description:
                'Mantenha velocidade constante sem frear ou desacelerar durante o deslocamento lateral.',
          ),
          CurriculumTask(
            id: 'task_3_1_3',
            title: 'Desligar a seta',
            description:
                'Desligue a seta até 3 segundos após entrar completamente na nova faixa.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Freia ao mudar de faixa; desvia o carro ao checar o ponto cego; esquece de olhar o ombro.',
          level2Description:
              'Segue a sequência SMOG com regularidade; mantém a velocidade durante a troca.',
          level3Description:
              'Mudanças de faixa suaves e seguras com total consciência situacional.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_2',
        lessonNumber: '3.2',
        title: 'Semáforos complexos e regras de conversão',
        shortTitle: 'Semáforos e curvas',
        parentCoachingCue:
            'Em uma conversão à esquerda sem seta verde, mantenha as rodas retas enquanto espera no cruzamento. Se baterem atrás, você não é empurrado contra o trânsito oposto.',
        tasks: [
          CurriculumTask(
            id: 'task_3_2_1',
            title: 'Conversão à esquerda protegida vs. não protegida',
            description:
                'Diferencie seta verde de luz verde cheia; dê preferência ao trânsito contrário e a pedestres na faixa.',
          ),
          CurriculumTask(
            id: 'task_3_2_2',
            title: 'Seta amarela piscante e espera segura',
            description:
                'Avance com cautela no cruzamento com rodas retas; faça a curva quando o espaço estiver livre.',
          ),
          CurriculumTask(
            id: 'task_3_2_3',
            title: 'Protocolo de direita no sinal vermelho',
            description:
                'Parada total antes da faixa -> cheque pedestres -> avance para visão -> dê preferência ao trânsito e retornos.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Vira as rodas enquanto espera no cruzamento; vira no vermelho sem parar antes.',
          level2Description:
              'Mantém rodas retas ao aguardar; confirma via livre nas conversões.',
          level3Description:
              'Antecipa tempos de semáforo e calcula espaços no trânsito com precisão.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_3',
        lessonNumber: '3.3',
        title: 'Faixas centrais de conversão à esquerda (TWLTL)',
        shortTitle: 'Faixa central',
        parentCoachingCue:
            'A faixa central é uma zona de transição, não uma faixa de circulação. Não rode nela por mais de 30–45 metros (100–150 pés).',
        tasks: [
          CurriculumTask(
            id: 'task_3_3_1',
            title: 'Entrar na faixa central compartilhada',
            description:
                'Dê seta e entre 30–45 m antes da conversão; ajuste a velocidade suavemente.',
          ),
          CurriculumTask(
            id: 'task_3_3_2',
            title: 'Gerenciar conflitos na faixa',
            description:
                'Observe se carros no sentido contrário estão entrando na mesma faixa central.',
          ),
          CurriculumTask(
            id: 'task_3_3_3',
            title: 'Saída de ruas laterais e entradas',
            description:
                'Use a faixa central como zona de espera segura ao sair à esquerda de comércios ou garagens.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Entra cedo demais (>60 m); dirige na faixa central como faixa comum.',
          level2Description:
              'Usa corretamente a faixa central para conversões e observa trânsito contrário.',
          level3Description:
              'Entra e sai com fluidez da faixa central mesmo em trânsito intenso.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_3_4',
        lessonNumber: '3.4',
        title: 'Domínio da baliza (estacionamento paralelo)',
        shortTitle: 'Baliza paralela',
        parentCoachingCue:
            'Alinhe o para-choque traseiro com o do carro da frente, a cerca de 60–90 cm de distância lateral, antes de esterçar tudo para a direita.',
        tasks: [
          CurriculumTask(
            id: 'task_3_4_1',
            title: 'Alinhamento inicial',
            description:
                'Pare paralelo a 60–90 cm do carro da frente com para-choques traseiros alinhados; dê seta.',
          ),
          CurriculumTask(
            id: 'task_3_4_2',
            title: 'Entrada em ângulo de 45 graus',
            description:
                'Dê ré em 45° até o para-choque dianteiro livrar o carro da frente, depois alinhe e esterce tudo à esquerda.',
          ),
          CurriculumTask(
            id: 'task_3_4_3',
            title: 'Alinhamento ao meio-fio',
            description:
                'Endireite o volante -> esterce tudo à esquerda -> deixe o carro a 15–30 cm do meio-fio em até 3 manobras.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Bate forte no meio-fio ou fica a >45 cm; precisa de várias tentativas.',
          level2Description:
              'Estaciona a até 30 cm do meio-fio com pequeno ajuste.',
          level3Description:
              'Faz a baliza limpa de primeira, ficando a 15–30 cm do meio-fio.',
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
    title: 'Rotatórias, corredores complexos e área urbana',
    environment: 'Rotatórias modernas de várias faixas e centros urbanos de mão única',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Especialista Urbano',
    milestoneBadgeDescription:
        'Dominou rotatórias de várias faixas, atenção a ciclistas e pedestres, e vias urbanas ou pontes com restrição.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_4_1',
        lessonNumber: '4.1',
        title: 'Rotatórias modernas e de múltiplas faixas',
        shortTitle: 'Rotatórias',
        parentCoachingCue:
            'Escolha sua faixa antes de entrar na rotatória. Nunca mude de faixa lá dentro!',
        tasks: [
          CurriculumTask(
            id: 'task_4_1_1',
            title: 'Preferência ao entrar',
            description:
                'Dê preferência ao trânsito que já circula à esquerda; não pare dentro da rotatória após entrar.',
          ),
          CurriculumTask(
            id: 'task_4_1_2',
            title: 'Escolha de faixa',
            description:
                'Escolha a faixa direita para 1ª ou 2ª saída; faixa esquerda/interna para 3ª saída ou retorno completo.',
          ),
          CurriculumTask(
            id: 'task_4_1_3',
            title: 'Sinalização de saída',
            description:
                'Dê seta à direita logo após passar pela saída anterior à sua.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Para dentro da rotatória; troca de faixa no meio; esquece de dar seta para sair.',
          level2Description:
              'Escolhe a faixa correta de entrada; dá preferência; sinaliza antes de sair.',
          level3Description:
              'Navega rotatórias de várias faixas com fluidez e sem hesitação.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_4_2',
        lessonNumber: '4.2',
        title: 'Riscos urbanos, bicicletas e pedestres',
        shortTitle: 'Urbano e pedestres',
        parentCoachingCue:
            "Atenção à 'zona de portas' ao lado de carros estacionados. Deixe pelo menos 1 metro de espaço caso uma porta abra de repente.",
        tasks: [
          CurriculumTask(
            id: 'task_4_2_1',
            title: 'Checagem de ciclovias',
            description:
                'Verifique o espelho lateral direito e o ponto cego antes de virar à direita cruzando ciclovias.',
          ),
          CurriculumTask(
            id: 'task_4_2_2',
            title: 'Distância na zona de portas',
            description:
                'Mantenha cerca de 1 metro de distância lateral de carros estacionados em ruas estreitas.',
          ),
          CurriculumTask(
            id: 'task_4_2_3',
            title: 'Atenção a pedestres e ônibus',
            description:
                'Observe faixas no meio da quadra, pontos de ônibus e áreas onde a visão de pedestres esteja bloqueada.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Passa muito perto de carros estacionados; vira à direita sobre ciclovias sem checar o ombro.',
          level2Description:
              'Mantém margem de segurança e procura ciclistas e pedestres proativamente.',
          level3Description:
              'Monitora riscos urbanos constantemente e adapta a velocidade com suavidade.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_4_3',
        lessonNumber: '4.3',
        title: 'Vias rápidas urbanas e ruas de mão única',
        shortTitle: 'Mão única e pontes',
        parentCoachingCue:
            'Preste atenção às placas de altura livre em pontes e vias históricas. Conheça sempre a altura do veículo.',
        tasks: [
          CurriculumTask(
            id: 'task_4_3_1',
            title: 'Pontes baixas e faixas estreitas',
            description:
                'Leia avisos de altura livre em pontes baixas e mantenha o carro centralizado em faixas estreitas.',
          ),
          CurriculumTask(
            id: 'task_4_3_2',
            title: 'Ruas de mão única',
            description:
                'Identifique placas de mão única e contramão, virando da faixa correta para a faixa correta.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Ignora placas de altura baixa; entra na faixa errada em ruas de mão única.',
          level2Description:
              'Identifica placas de mão única; mantém o carro centralizado em vias estreitas.',
          level3Description:
              'Dirige com segurança em centros densos e pontes restritas.',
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
    title: 'Rodovias de alta velocidade e acessos',
    environment: 'Rodovias estaduais duplicadas e interestaduais (55–65+ mph)',
    targetHoursMin: 8,
    targetHoursMax: 10,
    milestoneBadgeName: 'Pronto para Rodovia',
    milestoneBadgeDescription:
        'Dominou rampas de aceleração, distância de segurança em alta velocidade, lei Move-Over e saídas bem cronometradas.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_5_1',
        lessonNumber: '5.1',
        title: 'Aceleração na rampa e entrada na rodovia',
        shortTitle: 'Entrada em rodovia',
        parentCoachingCue:
            'A rampa de acesso serve para igualar a velocidade da rodovia. Não espere chegar na pista principal para acelerar!',
        tasks: [
          CurriculumTask(
            id: 'task_5_1_1',
            title: 'Avaliação da rampa',
            description:
                'Respeite a velocidade sugerida na curva e observe o fluxo da rodovia ao sair dela.',
          ),
          CurriculumTask(
            id: 'task_5_1_2',
            title: 'Igualar a velocidade',
            description:
                'Acelere com firmeza na faixa de aceleração para atingir o ritmo do fluxo principal (55–65 mph).',
          ),
          CurriculumTask(
            id: 'task_5_1_3',
            title: 'Escolha de espaço e ingresso',
            description:
                'Encontre um espaço livre sem forçar o trânsito da rodovia a frear.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Entra a 40 mph em fluxo de 65 mph; hesita ou para no fim da rampa.',
          level2Description:
              'Iguala a velocidade do fluxo na rampa e entra suavemente no espaço.',
          level3Description:
              'Calcula espaços com facilidade e ajusta a velocidade da rampa dinamicamente.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_5_2',
        lessonNumber: '5.2',
        title: 'Distância de segurança e ultrapassagem',
        shortTitle: 'Distância na rodovia',
        parentCoachingCue:
            "A 65 mph, escolha uma placa à beira da estrada. Quando o carro da frente passar por ela, conte 'Mil e um, mil e dois, mil e três, mil e quatro'. Você não deve chegar antes de 3–4 segundos.",
        tasks: [
          CurriculumTask(
            id: 'task_5_2_1',
            title: 'Distância de 3 a 4 segundos',
            description:
                'Use um ponto fixo para manter distância segura de seguimento a 65 mph.',
          ),
          CurriculumTask(
            id: 'task_5_2_2',
            title: 'Evitar pontos cegos de caminhões',
            description:
                'Evite rodar lado a lado com carretas ou permanecer no ponto cego de outros carros.',
          ),
          CurriculumTask(
            id: 'task_5_2_3',
            title: 'Disciplina de ultrapassagem',
            description:
                'Seta -> SMOG -> acelere -> veja toda a frente do carro ultrapassado no retrovisor interno antes de voltar à direita.',
          ),
          CurriculumTask(
            id: 'task_5_2_4',
            title: 'Lei Move-Over (veículos parados)',
            description:
                'Mude uma faixa à esquerda ou reduza a velocidade ao passar por veículos de emergência ou serviço no acostamento.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Cola na traseira (<2 s); fica em pontos cegos de caminhões; fecha o carro ultrapassado.',
          level2Description:
              'Mantém margem de 3–4 s; ultrapassa com segurança; respeita a lei Move-Over.',
          level3Description:
              'Excelente ritmo na rodovia, escolha de faixa e gestão proativa de espaço.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_5_3',
        lessonNumber: '5.3',
        title: 'Faixas de desaceleração e saídas rápidas',
        shortTitle: 'Saídas de rodovia',
        parentCoachingCue:
            'Mantenha a velocidade da rodovia até o carro estar totalmente dentro da faixa de saída. Não freie na pista principal!',
        tasks: [
          CurriculumTask(
            id: 'task_5_3_1',
            title: 'Momento certo de desacelerar',
            description:
                'Mantenha velocidade de cruzeiro até entrar completamente na rampa de saída antes de frear.',
          ),
          CurriculumTask(
            id: 'task_5_3_2',
            title: 'Controle de velocidade nas curvas de saída',
            description:
                'Reduza com segurança para curvas fechadas em trevos e alças de saída.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Freia na rodovia antes de entrar na saída; entra rápido demais na curva.',
          level2Description:
              'Freia apenas dentro da faixa de desaceleração; reduz bem para a curva.',
          level3Description:
              'Saída impecável e controle preciso de velocidade na rampa.',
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
    title: 'Clima adverso, noite e emergências',
    environment: 'Direção noturna, chuva/clima adverso e prática controlada de emergência',
    targetHoursMin: 6,
    targetHoursMax: 8,
    milestoneBadgeName: 'Pronto para Exame / Todo Clima',
    milestoneBadgeDescription:
        'Dominou farol alto/baixo e ofuscamento, controle de aquaplanagem, frenagem de emergência ABS e retorno do acostamento.',
    lessons: [
      CurriculumLesson(
        id: 'lesson_6_1',
        lessonNumber: '6.1',
        title: 'Direção noturna, faróis e ofuscamento',
        shortTitle: 'Noite e faróis',
        parentCoachingCue:
            'Se um carro em sentido contrário vier com farol alto, desvie o olhar para a linha branca à direita da sua faixa para não ficar ofuscado.',
        tasks: [
          CurriculumTask(
            id: 'task_6_1_1',
            title: 'Controle de farol alto e baixo',
            description:
                'Abaixe o farol alto a menos de 150 m (500 pés) de carros vindos de frente ou 60 m (200 pés) atrás de outro veículo.',
          ),
          CurriculumTask(
            id: 'task_6_1_2',
            title: 'Distância de visibilidade',
            description:
                'Mantenha velocidade que permita parar dentro da distância iluminada pelo farol baixo.',
          ),
          CurriculumTask(
            id: 'task_6_1_3',
            title: 'Controle de ofuscamento',
            description:
                'Olhe para a faixa branca à direita quando ofuscado por faróis altos contrários.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Esquece de abaixar o farol alto; olha direto para os faróis contrários.',
          level2Description:
              'Alterna farol alto/baixo corretamente; usa a linha direita contra ofuscamento.',
          level3Description:
              'Direção noturna segura com ótimo controle de iluminação e velocidade.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_6_2',
        lessonNumber: '6.2',
        title: 'Chuva, poças e aquaplanagem',
        shortTitle: 'Chuva e pista molhada',
        parentCoachingCue:
            'Se o carro começar a aquaplanar, tire o pé do acelerador suavemente. Não freie bruscamente nem dê tranco no volante!',
        tasks: [
          CurriculumTask(
            id: 'task_6_2_1',
            title: 'Seguir os trilhos de pneus',
            description:
                'Dirija nos trilhos deixados pelos pneus do carro à frente para maximizar a aderência na chuva.',
          ),
          CurriculumTask(
            id: 'task_6_2_2',
            title: 'Recuperação de aquaplanagem',
            description:
                'Alivie suavemente o acelerador sem frear; mantenha o volante reto até os pneus retomarem aderência.',
          ),
          CurriculumTask(
            id: 'task_6_2_3',
            title: 'Ampliar distância de seguimento',
            description:
                'Aumente a distância de 3 segundos para 5–6 segundos em piso molhado ou escorregadio.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Dirige em velocidade de pista seca na chuva; freia forte em poças.',
          level2Description:
              'Aumenta a distância na chuva; passa por poças suavemente sem freadas bruscas.',
          level3Description:
              'Ajusta proativamente velocidade e posição para pista molhada e visibilidade.',
        ),
      ),
      CurriculumLesson(
        id: 'lesson_6_3',
        lessonNumber: '6.3',
        title: 'Resposta de emergência e retorno do acostamento',
        shortTitle: 'Emergência e ABS',
        parentCoachingCue:
            'Se duas rodas caírem no acostamento de terra, não puxe o volante de volta de golpe! Solte o acelerador, mantenha reto, reduza e volte suavemente ao asfalto.',
        tasks: [
          CurriculumTask(
            id: 'task_6_3_1',
            title: 'Frenagem de emergência ABS (Pise, Segure, Desvie)',
            description:
                'Aplique pressão firme e contínua no freio para acionar o ABS enquanto desvia de obstáculos.',
          ),
          CurriculumTask(
            id: 'task_6_3_2',
            title: 'Retorno do acostamento',
            description:
                'Tire o pé do acelerador se as rodas direitas saírem da pista; estabilize e retorne suavemente em velocidade reduzida.',
          ),
        ],
        rubric: CurriculumRubric(
          level1Description:
              'Entra em pânico ou dá tranco no volante na terra; bombeia o freio ABS em vez de pressionar firme.',
          level2Description:
              'Aplica pressão firme no ABS; retorna do acostamento sem corrigir demais.',
          level3Description:
              'Resposta calma e controlada durante frenagem de emergência e perda de tração.',
        ),
      ),
    ],
  ),
];
