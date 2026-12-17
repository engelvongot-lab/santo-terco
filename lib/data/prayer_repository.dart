import '../domain/rosary_models.dart';

class PrayerSection {
  final String title;
  final String? notePt; // Orientação sempre em PT-BR
  final String body;

  const PrayerSection({
    required this.title,
    this.notePt,
    required this.body,
  });
}

class PrayerDisplay {
  final String headerPt; // Navegação/contexto sempre em PT-BR
  final List<PrayerSection> sections;
  final PrayerSection? optionalSection;
  final String? optionalButtonLabelPt;

  const PrayerDisplay({
    required this.headerPt,
    required this.sections,
    this.optionalSection,
    this.optionalButtonLabelPt,
  });
}

class PrayerRepository {
  static const Map<MysteryGroup, List<MysteryItem>> mysteries = {
    MysteryGroup.joyful: [
      MysteryItem(
        number: 1,
        titlePt: 'A Anunciação do Anjo a Maria',
        titleLa: 'Annuntiatio Beatae Mariae Virginis',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Visitação de Maria a Santa Isabel',
        titleLa: 'Visitatio Beatae Mariae Virginis',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'O Nascimento de Jesus em Belém',
        titleLa: 'Nativitas Domini Nostri Iesu Christi',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'A Apresentação do Menino Jesus no Templo',
        titleLa: 'Praesentatio Iesu in Templo',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Perda e o Encontro de Jesus no Templo',
        titleLa: 'Inventio Iesu in Templo',
      ),
    ],
    MysteryGroup.sorrowful: [
      MysteryItem(
        number: 1,
        titlePt: 'A Agonia de Jesus no Horto das Oliveiras',
        titleLa: 'Agonia Iesu in Horto Gethsemani',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Flagelação de Jesus',
        titleLa: 'Flagellatio Iesu',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'A Coroação de Espinhos',
        titleLa: 'Coronatio Spinis',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'Jesus carrega a Cruz até o Calvário',
        titleLa: 'Baiulatio Crucis',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Crucificação e Morte de Jesus',
        titleLa: 'Crucifixio et Mors Iesu',
      ),
    ],
    MysteryGroup.glorious: [
      MysteryItem(
        number: 1,
        titlePt: 'A Ressurreição de Jesus',
        titleLa: 'Resurrectio Domini',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Ascensão de Jesus ao Céu',
        titleLa: 'Ascensio Domini in Caelum',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'A Vinda do Espírito Santo em Pentecostes',
        titleLa: 'Descensus Spiritus Sancti',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'A Assunção de Nossa Senhora ao Céu',
        titleLa: 'Assumptio Beatae Mariae Virginis',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Coroação de Nossa Senhora como Rainha do Céu e da Terra',
        titleLa: 'Coronatio Beatae Mariae Virginis',
      ),
    ],
    MysteryGroup.luminous: [
      MysteryItem(
        number: 1,
        titlePt: 'O Batismo de Jesus no Rio Jordão',
        titleLa: 'Baptisma Iesu in Iordane',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Autorrevelação de Jesus nas Bodas de Caná',
        titleLa: 'Autorevelatio Iesu in Nuptiis Canensibus',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'O Anúncio do Reino de Deus e o Convite à Conversão',
        titleLa: 'Proclamatio Regni Dei',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'A Transfiguração de Jesus no Monte Tabor',
        titleLa: 'Transfiguratio Domini',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Instituição da Eucaristia',
        titleLa: 'Institutio Eucharistiae',
      ),
    ],
  };

  /// Edite aqui o texto integral de cada oração conforme a tradução
  /// litúrgica de sua preferência (PT-BR e Latim).
  static const Map<String, Map<PrayerLanguage, PrayerSection>> _prayers = {
    'sign_of_cross': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Sinal da Cruz',
        body: 'Pelo sinal (✝) da Santa Cruz, \n'
        'livrai-nos, Deus (✝) Nosso Senhor. \n'
        'dos nossos (✝) inimigos. \n'
        'Em nome do Pai, \n'
        'e do Filho, \n'
        'e do Espírito Santo. \n'
        'Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Signum Crucis',
        notePt: 'Sinal da Cruz',
        body: 'Per signum Crucis, \n'
        'de inimícis nostris, \n'
        'líbera nos, Deus noster. \n'
        'In nómine Patris, \n'
        'et Fílii, \n'
        'et Spíritus Sancti. \n'
        'Amen.',
      ),
    },
    'offering': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Oferecimento do Terço',
        body: 'Divino Jesus, eu Vos ofereço este terço que vou rezar, meditando nos mistérios da minha redenção. Concedei-me, pela intercessão da Virgem Maria, Mãe de Deus e nossa Mãe, as virtudes que nos são necessárias para bem rezá-lo e a graça de ganhar as indulgências anexas a esta devoção. \n'
        'Ofereço particularmente. em desagravo dos pecados cometidos contra o Santíssimo Coração de Jesus e o Imaculado Coração de Maria, pela paz do mundo, pela conversão dos pecadores, pelas almas do Purgatório, pelas intenções do Santo Padre, pelo aumento e santificação do Clero, pelo nosso vigário, pela santificação das familias, pelas missões, pelos doentes, pelos agonizantes, por todos aqueles que pediram nossas orações, pelo nosso país e por todos as nossas intenções particulares.',

      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Oblatio Rosarii',
        notePt: 'Oferecimento do Terço',
        body: 'Dómine, lábia mea apéries. Et os meum annuntiabit laudem tuam. Deum, in audiuntórium meum inténde. Dómine, ad adiuvandum me festina. \n'
        'Glória Patri, et Fílio, et Spíritui Sancto. Sicut erat in pricípio, et nunc et in semper, et in saecula saeculorum. Amen.',
      ),
    },
    'creed': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Creio (Símbolo dos Apóstolos)',
        body: 'Creio em Deus, \n'
        'Pai Todo-Poderoso, \n'
        'criador do céu e da terra. \n'
        'E em Jesus Cristo, \n'
        'seu único Filho, \n'
        'Nosso Senhor, \n'
        'Que foi concebido \n'
        'pelo poder do Espírito Santo: \n'
        'nasceu da Virgem Maria; \n'
        'padeceu sob Pôncio Pilatos; \n'
        'foi crucificado, morto e sepultado; \n'
        'desceu à mansão dos mortos; \n'
        'ressuscitou ao terceiro dia; \n'
        'subiu aos céus; \n'
        'está sentado à direita de Deus, \n'
        'Pai Todo-Poderoso, \n'
        'donde há de vir a julgar \n'
        'os vivos e os mortos. \n'
        'Creio no Espírito Santo; \n'
        'na Santa Igreja Católica; \n'
        'na comunhão dos Santos; \n'
        'na remissão dos pecados; \n'
        'na ressurreição da carne; \n'
        'na vida eterna. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Symbolum Apostolorum (Credo)',
        notePt: 'Creio',
        body: 'Credo in Deum \n'
        'Patrem omnipotentem, \n'
        'Creatorem caeli et terrae. \n'
        'Et in Iesum Christum, \n'
        'Filium eius unicum, Dominum nostrum, \n'
        'qui conceptus est de Spiritu Sancto, \n'
        'natus ex Maria Virgine, \n'
        'passus sub Pontio Pilato, \n'
        'crucifixus, mortuus, et sepultus, \n'
        'descendit ad inferos, \n'
        'tertia die resurrexit a mortuis, \n'
        'ascendit ad caelos, \n'
        'sedet ad dexteram Dei Patris omnipotentis, \n'
        'inde venturus est iudicare vivos et mortuos. \n'
        'Credo in Spiritum Sanctum, \n'
        'sanctam Ecclesiam catholicam, \n'
        'sanctorum communionem, \n'
        'remissionem peccatorum, \n'
        'carnis resurrectionem, \n'
        'vitam aeternam. Amen.',
      ),
    },
    'our_father': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Pai-Nosso',
        body: 'Pai nosso que estais nos céus, \n'
        'santificado seja o Vosso nome; \n'
        'venha a nós o Vosso Reino; \n'
        'seja feita a Vossa vontade, \n'
        'assim na terra como no céu. \n'
        'O pão nosso de cada dia nos dai hoje; \n'
        'perdoai-nos as nossas ofensas, \n'
        'assim como nós perdoamos \n'
        'a quem nos tem ofendido; \n'
        'e não nos deixeis cair em tentação, \n'
        'mas livrai-nos do mal. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Pater Noster',
        notePt: 'Pai-Nosso',
        body: 'Pater noster, qui es in caelis, \n'
        'Sanctificétur nomen tuum; \n'
        'Advéniat regnum tuum; \n'
        'Fiat volúntas tua, \n'
        'sicut in caelo et in terra. \n'
        'Panem nostrum \n'
        'quotidiánum da nobis hódie, \n'
        'Et dimítte nobis débita nostra, \n'
        'Sicut et nos dimíttimus debitóribus nostris; \n'
        'Et ne nos inducas in tentatiónem; \n'
        'Sed libera nos a malo. Amen.',
      ),
    },
    'intro_hail_mary_1': {
      PrayerLanguage.ptBr: PrayerSection(
        title: '1ª Intenção — Pela Fé',
        body:
            'O Anjo do Senhor anunciou a Maria, \n'
            'e Ela concebeu pelo Espírito Santo.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Prima Intentio — Pro Fide',
        notePt: '1ª Intenção — Pela Fé',
        body:
            'O Anjo do Senhor anunciou a Maria, \n'
            'e Ela concebeu do Espírito Santo.',
      ),
    },
    'intro_hail_mary_2': {
      PrayerLanguage.ptBr: PrayerSection(
        title: '2ª Intenção — Pela Esperança',
        body:
            'Eis aqui a serva do Senhor! \n'
            'faça-se em mim, segundo a Vossa Palavra.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Secunda Intentio — Pro Spe',
        notePt: '2ª Intenção — Pela Esperança',
        body:
            'Eis aqui a serva do Senhor! \n'
            'faça-se em mim, segundo a Vossa Palavra.',
      ),
    },
    'intro_hail_mary_3': {
      PrayerLanguage.ptBr: PrayerSection(
        title: '3ª Intenção — Pela Caridade',
        body:
            'E o Verbo se fez carne, \n'
            'e habitou entre nós!',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Tertia Intentio — Pro Caritate',
        notePt: '3ª Intenção — Pela Caridade',
        body:
            'E o Verbo se fez carne, \n'
            'e habitou entre nós!',
      ),
    },
    'hail_mary': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Ave-Maria',
        body: 'Ave Maria, cheia de graça! \n'
        'O Senhor é convosco. \n'
        'bendita sois vós entre as mulheres \n'
        'e bendito é o fruto do vosso ventre, Jesus. \n'
        'Santa Maria, Mãe de Deus, \n'
        'rogai por nós, pecadores, \n'
        'agora e na hora de nossa morte. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Ave Maria',
        notePt: 'Ave-Maria',
        body: 'Ave Maria, gratia plena, \n'
        'Dominus tecum. \n'
        'Bendicta tu in mulieribus \n'
        'Et benedictus ventris tui, Iesus. \n'
        'Sancta Maria, Mater Dei, \n'
        'Ora pro nobis, peccatoribus, \n'
        'Nunc et in hora mortis nostræ. Amen.',
      ),
    },
    'glory_be': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Glória ao Pai',
        body: 'Glória ao Pai, \n'
        'ao Filho \n'
        'e ao Espírito Santo! \n'
        'Como era no princípio, \n'
        'agora e sempre. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Gloria Patri',
        notePt: 'Glória ao Pai',
        body: 'Glória Patri, \n'
        'et Fílio, \n'
        'et Spirítui Sancto. \n'
        'Sicut erat in princípio, \n'
        'et nunc, et semper, \n'
        'et in sǽcula sæculórum. Amen.',
      ),
    },
    'fatima_prayer': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Jaculatória de Fátima',
        body: 'Ó meu Jesus, perdoai-nos, \n'
        'livrai-nos do fogo do inferno, \n'
        'levai as almas todas para o céu \n'
        'e socorrei principalmente \n'
        'as que mais precisarem \n'
        'da Vossa misericórdia.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Oratio Fatimae',
        notePt: 'Jaculatória de Fátima',
        body: 'O mi Iesu, \n'
        'dimitte nobis debita nostra, \n'
        'libera nos ab igne inferni, \n'
        'perduc in caelum omnes animas, \n'
        'praesertim illas \n'
        'quae maxime indigent misericordia tua.',
      ),
    },
    'thanksgiving': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Agradecimento',
        body: '"Infinitas graças vos damos, \n'
        'Soberana Rainha, \n'
        'pelos benefícios que todos os dias \n'
        'recebemos de vossas mãos liberais. \n'
        'Dignai-vos, agora e para sempre, \n'
        'tomar-nos debaixo de vosso poderoso amparo e, \n'
        'para mais vos agradecer, \n'
        'vos saudamos com uma Salve Rainha."',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Gratiarum Actio',
        notePt: 'Agradecimento',
        body: 'Infinitas gratias tibi agimus, \n'
        'Domina Regina, \n'
        'pro beneficiis quae quotidie \n'
        'e liberalibus manibus tuis accipimus. \n'
        'Dignare nunc et in perpetuum \n'
        'nos sub potenti praesidio tuo suscipere, \n'
        'et ut tibi magis gratias agamus, \n'
        'te Salve Regina salutamus.',
      ),
    },
    'salve_regina': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Salve Rainha',
        body: 'Salve, Rainha, \n'
        'Mãe de misericórdia! \n'
        'Vida, doçura e esperança nossa, salve! \n'
        'A vós bradamos, \n'
        'os degredados filhos de Eva. \n'
        'A vós suspiramos, \n'
        'gemendo e chorando, \n'
        'neste vale de lágrimas. \n'
        'Eia, pois, Advogada nossa! \n'
        'Esses vossos olhos misericordiosos \n'
        'a nós volvei. \n'
        'E, depois deste desterro, \n'
        'mostrai-nos Jesus, \n'
        'bendito fruto do vosso ventre, \n'
        'ó clemente, ó piedosa, \n'
        'ó doce e sempre virgem Maria. \n'
        'Rogai por nós, Santa Mãe de Deus, \n'
        'para que sejamos dignos \n'
        'das promessas de Cristo. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Salve Regina',
        notePt: 'Salve Rainha',
        body: 'Salve, Regina, \n'
        'Mater misericordiae, \n'
        'vita, dulcedo, \n'
        'et spes nostra, salve. \n'
        'Ad te clamamus, \n'
        'exsules filii Evae. \n'
        'Ad te suspiramus, \n'
        'gementes et flentes \n'
        'in hac lacrimarum valle. \n'
        'Eia ergo, advocata nostra, \n'
        'illos tuos misericordes \n'
        'oculos ad nos converte. \n'
        'Et Iesum, \n'
        'benedictum fructum ventris tui, \n'
        'nobis, post hoc exsilium, ostende. \n'
        'O clemens, O pia, \n'
        'O dulcis Virgo Maria. \n'
        'Ora pro nobis, Sancta Dei Genetrix. \n'
        'Ut digni efficiamur \n'
        'promissionibus Christi. Amen.',
      ),
    },
    'litany': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Ladainha de Nossa Senhora (Lauretana)',
        body: 'Senhor, tende piedade de nós. \n'
        'Jesus Cristo, tende piedade de nós. \n'
        'Senhor, tende piedade de nós. \n'
        'Jesus Cristo, ouvi-nos. \n'
        'Jesus Cristo, atendei-nos. \n'
        'Deus Pai do céu, \n'
        'tende piedade de nós. \n'
        'Deus Filho, Redentor do mundo, \n'
        'tende piedade de nós. \n'
        'Deus Espírito Santo, \n'
        'tende piedade de nós. \n'
        'Santíssima Trindade, \n'
        'que sois um só Deus, \n'
        'tende piedade de nós. \n \n'
        'Santa Maria, rogai por nós. \n'
        'Santa Mãe de Deus, rogai por nós. \n'
        'Santa Virgem das virgens, \n'
        'rogai por nós. \n'
        'Mãe de Jesus Cristo, rogai por nós. \n'
        'Mãe da divina graça, rogai por nós. \n'
        'Mãe puríssima, rogai por nós. \n'
        'Mãe castíssima, rogai por nós. \n'
        'Mãe imaculada, rogai por nós. \n'
        'Mãe intacta, rogai por nós. \n'
        'Mãe amável, rogai por nós. \n'
        'Mãe admirável, rogai por nós. \n'
        'Mãe do bom conselho, rogai por nós. \n'
        'Mãe do Criador, rogai por nós. \n'
        'Mãe do Salvador, rogai por nós. \n'
        'Mãe da Igreja, rogai por nós. \n'
        'Virgem prudentíssima, rogai por nós. \n'
        'Virgem venerável, rogai por nós. \n'
        'Virgem louvável, rogai por nós. \n'
        'Virgem poderosa, rogai por nós. \n'
        'Virgem benigna, rogai por nós. \n'
        'Virgem fiel, rogai por nós. \n'
        'Espelho de justiça, rogai por nós. \n'
        'Sede da sabedoria, rogai por nós. \n'
        'Causa da nossa alegria, rogai por nós. \n'
        'Vaso espiritual, rogai por nós. \n'
        'Vaso honorífico, rogai por nós. \n'
        'Vaso insigne de devoção, rogai por nós. \n'
        'Rosa mística, rogai por nós. \n'
        'Torre de Davi, rogai por nós. \n'
        'Torre de marfim, rogai por nós. \n'
        'Casa de ouro, rogai por nós. \n'
        'Arca da Aliança, rogai por nós. \n'
        'Porta do céu, rogai por nós. \n'
        'Estrela da manhã, rogai por nós. \n'
        'Saúde dos enfermos, rogai por nós. \n'
        'Refúgio dos pecadores, rogai por nós. \n'
        'Consoladora dos aflitos, rogai por nós. \n'
        'Auxílio dos cristãos, rogai por nós. \n'
        'Rainha dos anjos, rogai por nós. \n'
        'Rainha dos patriarcas, rogai por nós. \n'
        'Rainha dos profetas, rogai por nós. \n'
        'Rainha dos Apóstolos, rogai por nós. \n'
        'Rainha dos Mártires, rogai por nós. \n'
        'Rainha dos confessores, rogai por nós. \n'
        'Rainha das virgens, rogai por nós. \n'
        'Rainha de todos os santos, rogai por nós. \n'
        'Rainha concebida sem pecado original, \n'
        'rogai por nós. \n'
        'Rainha Assunta ao Céu, rogai por nós. \n'
        'Rainha do Santo Rosário, rogai por nós. \n'
        'Rainha da Família, rogai por nós. \n'
        'Rainha da Paz, rogai por nós. \n \n'
        'Cordeiro de Deus, \n'
        'que tirais os pecados do mundo, \n'
        'perdoai-nos, Senhor. \n'
        'Cordeiro de Deus, \n'
        'que tirais os pecados do mundo, \n'
        'ouvi-nos, Senhor. \n'
        'Cordeiro de Deus, \n'
        'que tirais os pecados do mundo, \n'
        'tende piedade de nós. \n'
        'Rogai por nós, Santa Mãe de Deus, \n'
        'para que sejamos dignos \n'
        'das promessas de Cristo. Amém. \n \n'
        'Oremos: concedei aos vossos servos, \n'
        'nós vô-lo pedimos, \n'
        'gozar sempre de saúde da alma e do corpo e, \n'
        'pela gloriosa intercessão \n'
        'da bem aventurada Virgem Maria, \n'
        'sejamos livres da presente tristeza \n'
        'e alcancemos a eterna alegria. \n'
        'Por Cristo, Nosso Senhor. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Litaniae Lauretanae',
        notePt: 'Ladainha de Nossa Senhora',
        body: 'Kyrie, eleison. Kyrie, eleison. \n'
        'Christe, eléison. Christe, eléison. \n'
        'Kyrie, eleison. Kyrie, eleison. \n'
        'Christe, audi nos. Christe, audi nos. \n'
        'Christe, exaudi nos. Christe, exaudi nos. \n'
        'Pater de caelis, Deus, miserere nobis. \n'
        'Fili, Redemptor mundi, Deus, miserere nobis. \n'
        'Spiritus Sancte, Deus, miserere nobis. \n'
        'Sancta Trinitas, unus Deus, miserere nobis. \n'
        'Sancta Maria, ora pro nobis, \n'
        'Sancta Dei Génitrix. Ora pro nobis. \n'
        'Sancta Virgo vírginum. Ora pro nobis. \n'
        'Mater Christi. Ora pro nobis. \n'
        'Mater Ecclésiae. Ora pro nobis. \n'
        'Mater misericórdiae. Ora pro nobis. \n'
        'Mater divínae grátiae. Ora pro nobis. \n'
        'Mater spei. Ora pro nobis. \n'
        'Mater puríssima. Ora pro nobis. \n'
        'Mater castíssima. Ora pro nobis. \n'
        'Mater invioláta. Ora pro nobis. \n'
        'Mater intemerata. Ora pro nobis. \n'
        'Mater amábilis. Ora pro nobis. \n'
        'Mater admirábilis. Ora pro nobis. \n'
        'Mater boni consílii. Ora pro nobis. \n'
        'Mater Creatóris. Ora pro nobis. \n'
        'Mater Salvatóris. Ora pro nobis. \n'
        'Virgo prudentíssima. Ora pro nobis. \n'
        'Virgo veneranda. Ora pro nobis. \n'
        'Virgo praedicánda. Ora pro nobis. \n'
        'Virgo potens. Ora pro nobis. \n'
        'Virgo clemens. Ora pro nobis. \n'
        'Virgo fidélis. Ora pro nobis. \n'
        'Spéculum iustítiae. Ora pro nobis. \n'
        'Sedes sapiéntiae. Ora pro nobis. \n'
        'Causa nostrae laetítiae. Ora pro nobis. \n'
        'Vas spirituále. Ora pro nobis. \n'
        'Vas honorábile. Ora pro nobis. \n'
        'Vas insígne devotiónis. Ora pro nobis. \n'
        'Rosa mystica. Ora pro nobis. \n'
        'Turris davídica. Ora pro nobis. \n'
        'Turris ebúrnea. Ora pro nobis. \n'
        'Domus áurea. Ora pro nobis. \n'
        'Féderis arca. Ora pro nobis. \n'
        'Iánua caeli. Ora pro nobis. \n'
        'Stella matutina. Ora pro nobis. \n'
        'Salus infirmórum. Ora pro nobis. \n'
        'Refúgium peccatórum. Ora pro nobis. \n'
        'Solácium Migrántium. Ora pro nobis. \n'
        'Consolátrix afflictórum. Ora pro nobis. \n'
        'Auxílium christianórum. Ora pro nobis. \n'
        'Regína angelórum. Ora pro nobis. \n'
        'Regína patriarchárum. Ora pro nobis. \n'
        'Regína prophetárum. Ora pro nobis. \n'
        'Regína apostolórum. Ora pro nobis. \n'
        'Regína mártyrum. Ora pro nobis. \n'
        'Regína confessórum. Ora pro nobis. \n'
        'Regína vírginum. Ora pro nobis. \n'
        'Regína sanctórum ómnium. Ora pro nobis. \n'
        'Regína sine labe origináli concepta. Ora pro nobis. \n'
        'Regína in caelum assumpta. Ora pro nobis. \n'
        'Regína sacratíssimi rosárii. Ora pro nobis. \n'
        'Regína famíliae. Ora pro nobis. \n'
        'Regína pacis. Ora pro nobis. \n'
        'Agnus Dei, qui tollis peccata mundi. Parce nobis Domine. \n'
        'Agnus Dei, qui tollis peccata mundi. Exaudi nos Domine. \n'
        'Agnus Dei, qui tollis peccata mundi. Miserere nobis. \n'
        'Ora pro nobis, sancta Dei Génitrix. \n'
        'Ut digni efficiámur promissiónibus Christi. \n'
        'Oremus: Concéde nos fámulos tuos, \n'
        'quaesumus, Dómine Deus, \n'
        'perpétua mentis et córporis sanitáte gaudére: \n'
        'et, gloriósa beátae Maríae semper Vírginis intercessióne, \n'
        'a praesénti liberári tristítia, \n'
        'et aetérna pérfrui laetítia. \n'
        'Per Christum Dóminum nostrum. Amen.',
      ),
    },
  };

  static PrayerSection _get(String key, PrayerLanguage lang) =>
      _prayers[key]![lang]!;

  static PrayerDisplay getPrayerForNode({
    required RosaryNode node,
    required MysteryGroup group,
    required PrayerLanguage lang,
  }) {
    switch (node.type) {
      case BeadType.crucifix:
        return PrayerDisplay(
          headerPt: 'Crucifixo • Orações Iniciais',
          sections: [
            _get('sign_of_cross', lang),
            _get('offering', lang),
            _get('creed', lang),
          ],
        );

      case BeadType.ourFatherIntro:
        return PrayerDisplay(
          headerPt: 'Haste Inicial • Pai-Nosso',
          sections: [_get('our_father', lang)],
        );

      case BeadType.hailMaryIntro:
        const intentions = [
          '1ª Ave-Maria (pela Fé)',
          '2ª Ave-Maria (pela Esperança)',
          '3ª Ave-Maria (pela Caridade)',
        ];
        final beadNumber = (node.beadInDecade ?? 1).clamp(1, 3);
        final intention = intentions[beadNumber - 1];

        final sections = <PrayerSection>[
          _get('intro_hail_mary_$beadNumber', lang), // Comentário antes da Ave-Maria
          _get('hail_mary', lang),
        ];

        if (node.closesIntroHailMarys) {
          sections.add(_get('glory_be', lang));
        }

        return PrayerDisplay(
          headerPt: 'Haste Inicial • $intention',
          sections: sections,
        );

      case BeadType.mysteryOurFather:
        final decade = node.decade ?? 1;
        final mystery = mysteries[group]![decade - 1];
        return PrayerDisplay(
          headerPt: '${group.labelPt} • $decadeº Mistério',
          sections: [
            PrayerSection(
              title: lang == PrayerLanguage.ptBr
                  ? '$decadeº Mistério — ${mystery.titlePt}'
                  : '$decadeº Mysterium — ${mystery.titleLa}',
              notePt: lang == PrayerLanguage.la
                  ? '$decadeº Mistério: ${mystery.titlePt}'
                  : null,
              body: lang == PrayerLanguage.ptBr
                  ? 'Contemple este mistério antes de iniciar a dezena.'
                  : 'Contemplare hoc mysterium ante decadem.',
            ),
            _get('our_father', lang),
          ],
        );

      case BeadType.hailMary:
        final decade = node.decade ?? 1;
        final bead = node.beadInDecade ?? 1;
        final sections = <PrayerSection>[_get('hail_mary', lang)];
        if (node.closesDecade) {
          sections.add(_get('glory_be', lang));
          sections.add(_get('fatima_prayer', lang));
        }
        return PrayerDisplay(
          headerPt: '$decadeº Mistério • $beadª Ave-Maria',
          sections: sections,
        );

      case BeadType.centerpiece:
        return PrayerDisplay(
          headerPt: 'Entremeio • Encerramento',
          sections: [
            _get('thanksgiving', lang),
            _get('salve_regina', lang),
          ],
          optionalButtonLabelPt: 'Ladainha de Nossa Senhora',
          optionalSection: _get('litany', lang),
        );
    }
  }
}