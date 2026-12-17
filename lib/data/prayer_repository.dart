import '../domain/rosary_models.dart';

class PrayerSection {
  final String title;
  final String? notePt; // Orientação sempre em PT-BR
  final String body;

  /// Texto de orientação (meditação, intenções), sempre em PT-BR.
  /// Não é uma oração a ser lida em voz alta como parte do terço e,
  /// no modo bilíngue, aparece uma única vez.
  final bool isGuide;

  const PrayerSection({
    required this.title,
    this.notePt,
    required this.body,
    this.isGuide = false,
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
        citation: 'Lc 1,26-38',
        meditationPt:
            'O Anjo Gabriel anuncia a Maria que ela será a Mãe do Salvador. '
            'Maria acolhe com fé a vontade de Deus e responde: '
            '"Faça-se em mim segundo a vossa palavra."',
        fruitPt: 'Humildade',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Visitação de Maria a Santa Isabel',
        titleLa: 'Visitatio Beatae Mariae Virginis',
        citation: 'Lc 1,39-56',
        meditationPt:
            'Maria vai às pressas servir sua prima Isabel. Ao ouvir sua '
            'saudação, o menino João salta de alegria, e Isabel exclama: '
            '"Bendita és tu entre as mulheres!"',
        fruitPt: 'Caridade para com o próximo',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'O Nascimento de Jesus em Belém',
        titleLa: 'Nativitas Domini Nostri Iesu Christi',
        citation: 'Lc 2,1-20',
        meditationPt:
            'O Filho de Deus nasce pobre, numa gruta, e é deitado numa '
            'manjedoura. Os anjos anunciam a boa-nova aos pastores, que vêm '
            'adorá-lo.',
        fruitPt: 'Desapego e amor à pobreza',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'A Apresentação do Menino Jesus no Templo',
        titleLa: 'Praesentatio Iesu in Templo',
        citation: 'Lc 2,22-40',
        meditationPt:
            'Maria e José, obedientes à Lei, apresentam Jesus no Templo. '
            'O velho Simeão o toma nos braços e reconhece nele a luz que '
            'ilumina as nações.',
        fruitPt: 'Obediência e pureza',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Perda e o Encontro de Jesus no Templo',
        titleLa: 'Inventio Iesu in Templo',
        citation: 'Lc 2,41-52',
        meditationPt:
            'Depois de três dias de procura, Maria e José encontram Jesus '
            'no Templo, entre os doutores. Ele lhes diz: "Não sabíeis que '
            'devo estar na casa de meu Pai?"',
        fruitPt: 'Buscar Jesus em todas as coisas',
      ),
    ],
    MysteryGroup.sorrowful: [
      MysteryItem(
        number: 1,
        titlePt: 'A Agonia de Jesus no Horto das Oliveiras',
        titleLa: 'Agonia Iesu in Horto Gethsemani',
        citation: 'Mt 26,36-46',
        meditationPt:
            'No Getsêmani, Jesus sofre profunda angústia e chega a suar '
            'sangue. Mesmo assim reza ao Pai: "Não se faça a minha vontade, '
            'mas a tua."',
        fruitPt: 'Arrependimento dos pecados',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Flagelação de Jesus',
        titleLa: 'Flagellatio Iesu',
        citation: 'Jo 19,1',
        meditationPt:
            'Por ordem de Pilatos, Jesus é amarrado e açoitado. Ele suporta '
            'em silêncio as chagas que nos curam.',
        fruitPt: 'Mortificação dos sentidos',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'A Coroação de Espinhos',
        titleLa: 'Coronatio Spinis',
        citation: 'Mt 27,27-31',
        meditationPt:
            'Os soldados vestem Jesus com um manto, colocam-lhe uma coroa '
            'de espinhos e zombam dele como "rei". O Rei do universo aceita '
            'a humilhação por amor a nós.',
        fruitPt: 'Combate ao orgulho',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'Jesus carrega a Cruz até o Calvário',
        titleLa: 'Baiulatio Crucis',
        citation: 'Jo 19,17; Lc 23,26-32',
        meditationPt:
            'Jesus carrega a cruz pesada pelas ruas de Jerusalém. Simão de '
            'Cirene o ajuda, e as mulheres choram por ele no caminho.',
        fruitPt: 'Paciência nas provações',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Crucificação e Morte de Jesus',
        titleLa: 'Crucifixio et Mors Iesu',
        citation: 'Lc 23,33-46; Jo 19,25-30',
        meditationPt:
            'Pregado na cruz, Jesus perdoa seus algozes, entrega-nos Maria '
            'como Mãe e morre dizendo: "Pai, em tuas mãos entrego o meu '
            'espírito."',
        fruitPt: 'Perseverança e amor a Deus',
      ),
    ],
    MysteryGroup.glorious: [
      MysteryItem(
        number: 1,
        titlePt: 'A Ressurreição de Jesus',
        titleLa: 'Resurrectio Domini',
        citation: 'Mt 28,1-10',
        meditationPt:
            'No terceiro dia, as mulheres encontram o túmulo vazio. O anjo '
            'anuncia: "Ele não está aqui, ressuscitou!" A morte foi vencida.',
        fruitPt: 'Fé',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Ascensão de Jesus ao Céu',
        titleLa: 'Ascensio Domini in Caelum',
        citation: 'At 1,6-11',
        meditationPt:
            'Quarenta dias depois da Páscoa, Jesus sobe ao céu diante dos '
            'apóstolos e promete enviar o Espírito Santo.',
        fruitPt: 'Esperança e desejo do céu',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'A Vinda do Espírito Santo em Pentecostes',
        titleLa: 'Descensus Spiritus Sancti',
        citation: 'At 2,1-13',
        meditationPt:
            'Reunidos em oração com Maria, os apóstolos recebem o Espírito '
            'Santo em forma de línguas de fogo e começam a anunciar Jesus '
            'sem medo.',
        fruitPt: 'Dons do Espírito Santo',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'A Assunção de Nossa Senhora ao Céu',
        titleLa: 'Assumptio Beatae Mariae Virginis',
        citation: 'Lc 1,48-49',
        meditationPt:
            'Terminada sua vida terrena, Maria é elevada em corpo e alma à '
            'glória do céu. Ela nos precede onde esperamos chegar.',
        fruitPt: 'A graça de uma boa morte',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Coroação de Nossa Senhora como Rainha do Céu e da Terra',
        titleLa: 'Coronatio Beatae Mariae Virginis',
        citation: 'Ap 12,1',
        meditationPt:
            'Maria é coroada Rainha do céu e da terra. Como Mãe e Rainha, '
            'ela intercede por todos os seus filhos.',
        fruitPt: 'Confiança e devoção a Maria',
      ),
    ],
    MysteryGroup.luminous: [
      MysteryItem(
        number: 1,
        titlePt: 'O Batismo de Jesus no Rio Jordão',
        titleLa: 'Baptisma Iesu in Iordane',
        citation: 'Mt 3,13-17',
        meditationPt:
            'Jesus é batizado por João. Os céus se abrem, o Espírito desce '
            'como pomba e o Pai declara: "Este é o meu Filho amado."',
        fruitPt: 'Fidelidade ao próprio Batismo',
      ),
      MysteryItem(
        number: 2,
        titlePt: 'A Autorrevelação de Jesus nas Bodas de Caná',
        titleLa: 'Autorevelatio Iesu in Nuptiis Canensibus',
        citation: 'Jo 2,1-12',
        meditationPt:
            'A pedido de Maria, Jesus transforma água em vinho. Ela nos '
            'ensina: "Fazei tudo o que ele vos disser."',
        fruitPt: 'Ir a Jesus por meio de Maria',
      ),
      MysteryItem(
        number: 3,
        titlePt: 'O Anúncio do Reino de Deus e o Convite à Conversão',
        titleLa: 'Proclamatio Regni Dei',
        citation: 'Mc 1,14-15',
        meditationPt:
            'Jesus percorre a Galileia anunciando: "O Reino de Deus está '
            'próximo. Convertei-vos e crede no Evangelho."',
        fruitPt: 'Conversão do coração',
      ),
      MysteryItem(
        number: 4,
        titlePt: 'A Transfiguração de Jesus no Monte Tabor',
        titleLa: 'Transfiguratio Domini',
        citation: 'Mt 17,1-8',
        meditationPt:
            'Diante de Pedro, Tiago e João, o rosto de Jesus brilha como o '
            'sol. O Pai diz: "Este é o meu Filho amado; ouvi-o."',
        fruitPt: 'Desejo de santidade',
      ),
      MysteryItem(
        number: 5,
        titlePt: 'A Instituição da Eucaristia',
        titleLa: 'Institutio Eucharistiae',
        citation: 'Lc 22,14-20',
        meditationPt:
            'Na Última Ceia, Jesus toma o pão e o vinho e diz: "Isto é o '
            'meu corpo... Isto é o meu sangue." Ele permanece conosco na '
            'Eucaristia.',
        fruitPt: 'Amor à Eucaristia',
      ),
    ],
  };

  /// Edite aqui o texto integral de cada oração conforme a tradução
  /// litúrgica de sua preferência (PT-BR e Latim).
  static const Map<String, Map<PrayerLanguage, PrayerSection>> _prayers = {
    'sign_of_cross': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Sinal da Cruz',
        body:
            'Pelo sinal (✝) da Santa Cruz, \n'
            'livrai-nos, Deus (✝) Nosso Senhor, \n'
            'dos nossos (✝) inimigos. \n'
            'Em nome do Pai, \n'
            'e do Filho, \n'
            'e do Espírito Santo. \n'
            'Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Signum Crucis',
        notePt: 'Sinal da Cruz',
        body:
            'Per signum Crucis, \n'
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
        body:
            'Divino Jesus, eu Vos ofereço este terço que vou rezar, meditando nos mistérios da minha redenção. Concedei-me, pela intercessão da Virgem Maria, Mãe de Deus e nossa Mãe, as virtudes que nos são necessárias para bem rezá-lo e a graça de ganhar as indulgências anexas a esta devoção. \n'
            'Ofereço-o particularmente em desagravo dos pecados cometidos contra o Santíssimo Coração de Jesus e o Imaculado Coração de Maria, pela paz do mundo, pela conversão dos pecadores, pelas almas do Purgatório, pelas intenções do Santo Padre, pelo aumento e santificação do Clero, pelo nosso vigário, pela santificação das famílias, pelas missões, pelos doentes, pelos agonizantes, por todos aqueles que pediram nossas orações, pelo nosso país e por todas as nossas intenções particulares.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Versus Initiales',
        notePt:
            'Abertura tradicional do terço rezado em latim '
            '(não há versão latina oficial do Oferecimento)',
        body:
            'Dómine, lábia mea apéries. \n'
            'Et os meum annuntiábit laudem tuam. \n'
            'Deus, in adiutórium meum inténde. \n'
            'Dómine, ad adiuvándum me festína. \n'
            'Glória Patri, et Fílio, et Spirítui Sancto. \n'
            'Sicut erat in princípio, et nunc et semper, \n'
            'et in sǽcula sæculórum. Amen.',
      ),
    },
    'creed': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Creio (Símbolo dos Apóstolos)',
        body:
            'Creio em Deus, \n'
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
        body:
            'Credo in Deum \n'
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
        body:
            'Pai nosso que estais nos céus, \n'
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
        body:
            'Pater noster, qui es in caelis, \n'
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
            'Ángelus Dómini nuntiávit Maríæ, \n'
            'et concépit de Spíritu Sancto.',
      ),
    },
    'intro_hail_mary_2': {
      PrayerLanguage.ptBr: PrayerSection(
        title: '2ª Intenção — Pela Esperança',
        body:
            'Eis aqui a serva do Senhor! \n'
            'Faça-se em mim segundo a Vossa Palavra.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Secunda Intentio — Pro Spe',
        notePt: '2ª Intenção — Pela Esperança',
        body:
            'Ecce ancílla Dómini, \n'
            'fiat mihi secúndum verbum tuum.',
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
            'Et Verbum caro factum est, \n'
            'et habitávit in nobis.',
      ),
    },
    'hail_mary': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Ave-Maria',
        body:
            'Ave Maria, cheia de graça! \n'
            'O Senhor é convosco; \n'
            'bendita sois vós entre as mulheres \n'
            'e bendito é o fruto do vosso ventre, Jesus. \n'
            'Santa Maria, Mãe de Deus, \n'
            'rogai por nós, pecadores, \n'
            'agora e na hora de nossa morte. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Ave Maria',
        notePt: 'Ave-Maria',
        body:
            'Ave Maria, gratia plena, \n'
            'Dominus tecum. \n'
            'benedícta tu in muliéribus, \n'
            'et benedíctus fructus ventris tui, Iesus. \n'
            'Sancta Maria, Mater Dei, \n'
            'Ora pro nobis, peccatoribus, \n'
            'Nunc et in hora mortis nostræ. Amen.',
      ),
    },
    'glory_be': {
      PrayerLanguage.ptBr: PrayerSection(
        title: 'Glória ao Pai',
        body:
            'Glória ao Pai, \n'
            'ao Filho \n'
            'e ao Espírito Santo! \n'
            'Como era no princípio, \n'
            'agora e sempre. Amém.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Gloria Patri',
        notePt: 'Glória ao Pai',
        body:
            'Glória Patri, \n'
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
        body:
            'Ó meu Jesus, perdoai-nos, \n'
            'livrai-nos do fogo do inferno, \n'
            'levai as almas todas para o céu \n'
            'e socorrei principalmente \n'
            'as que mais precisarem \n'
            'da Vossa misericórdia.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Oratio Fatimae',
        notePt: 'Jaculatória de Fátima',
        body:
            'O mi Iesu, \n'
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
        body:
            'Infinitas graças vos damos, \n'
            'Soberana Rainha, \n'
            'pelos benefícios que todos os dias \n'
            'recebemos de vossas mãos liberais. \n'
            'Dignai-vos, agora e para sempre, \n'
            'tomar-nos debaixo de vosso poderoso amparo e, \n'
            'para mais vos agradecer, \n'
            'vos saudamos com uma Salve Rainha.',
      ),
      PrayerLanguage.la: PrayerSection(
        title: 'Gratiarum Actio',
        notePt: 'Agradecimento',
        body:
            'Infinitas gratias tibi agimus, \n'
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
        body:
            'Salve, Rainha, \n'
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
        body:
            'Salve, Regina, \n'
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
        body:
            'Senhor, tende piedade de nós. \n'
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
            'Mãe da Igreja, rogai por nós. \n'
            'Mãe de misericórdia, rogai por nós. \n'
            'Mãe da divina graça, rogai por nós. \n'
            'Mãe da esperança, rogai por nós. \n'
            'Mãe puríssima, rogai por nós. \n'
            'Mãe castíssima, rogai por nós. \n'
            'Mãe imaculada, rogai por nós. \n'
            'Mãe intacta, rogai por nós. \n'
            'Mãe amável, rogai por nós. \n'
            'Mãe admirável, rogai por nós. \n'
            'Mãe do bom conselho, rogai por nós. \n'
            'Mãe do Criador, rogai por nós. \n'
            'Mãe do Salvador, rogai por nós. \n'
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
            'Conforto dos migrantes, rogai por nós. \n'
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
        body:
            'Kyrie, eleison. Kyrie, eleison. \n'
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
            'Fóederis arca. Ora pro nobis. \n'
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

  static PrayerSection _get(String key, PrayerLanguage lang) {
    assert(lang != PrayerLanguage.both, 'Use ptBr ou la em cada camada.');
    return _prayers[key]![lang]!;
  }

  /// Monta as orações de uma conta em um idioma ([PrayerLanguage.ptBr] ou
  /// [PrayerLanguage.la]). Para o modo bilíngue, chame uma vez para cada
  /// idioma: as duas listas de seções têm sempre o mesmo tamanho e ordem.
  static PrayerDisplay getPrayerForNode({
    required RosaryNode node,
    required MysteryGroup group,
    required PrayerLanguage lang,
    String intentions = '',
  }) {
    switch (node.type) {
      case BeadType.crucifix:
        final personal = intentions.trim();
        return PrayerDisplay(
          headerPt: 'Crucifixo • Orações Iniciais',
          sections: [
            _get('sign_of_cross', lang),
            _get('offering', lang),
            if (personal.isNotEmpty)
              PrayerSection(
                title: 'Minhas intenções',
                body: personal,
                isGuide: true,
              ),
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
          _get(
            'intro_hail_mary_$beadNumber',
            lang,
          ), // Comentário antes da Ave-Maria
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
                  ? 'Neste mistério, contemplamos: ${mystery.titlePt}.'
                  : 'In hoc mystério contemplámur: ${mystery.titleLa}.',
            ),
            PrayerSection(
              title: 'Meditação (${mystery.citation})',
              body:
                  '${mystery.meditationPt}\n\n'
                  'Fruto do mistério: ${mystery.fruitPt}.',
              isGuide: true,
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
          sections: [_get('thanksgiving', lang), _get('salve_regina', lang)],
          optionalButtonLabelPt: 'Ladainha de Nossa Senhora',
          optionalSection: _get('litany', lang),
        );
    }
  }
}
