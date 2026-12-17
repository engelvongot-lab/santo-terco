/// Idioma em que as orações são exibidas.
/// [both] mostra o latim com a tradução em português logo abaixo (ou ao lado).
enum PrayerLanguage { ptBr, la, both }

enum BeadType {
  crucifix,
  ourFatherIntro,
  hailMaryIntro,
  mysteryOurFather,
  hailMary,
  centerpiece,
}

enum MysteryGroup {
  joyful(
    labelPt: 'Mistérios Gozosos',
    labelLa: 'Mysteria Gaudiosa',
    daysDescriptionPt: 'Rezados às segundas-feiras e aos sábados',
    weekdays: [DateTime.monday, DateTime.saturday],
  ),
  sorrowful(
    labelPt: 'Mistérios Dolorosos',
    labelLa: 'Mysteria Dolorosa',
    daysDescriptionPt: 'Rezados às terças e sextas-feiras',
    weekdays: [DateTime.tuesday, DateTime.friday],
  ),
  glorious(
    labelPt: 'Mistérios Gloriosos',
    labelLa: 'Mysteria Gloriosa',
    daysDescriptionPt: 'Rezados às quartas-feiras e aos domingos',
    weekdays: [DateTime.wednesday, DateTime.sunday],
  ),
  luminous(
    labelPt: 'Mistérios Luminosos',
    labelLa: 'Mysteria Luminosa',
    daysDescriptionPt: 'Rezados às quintas-feiras',
    weekdays: [DateTime.thursday],
  );

  final String labelPt;
  final String labelLa;
  final String daysDescriptionPt;
  final List<int> weekdays;

  const MysteryGroup({
    required this.labelPt,
    required this.labelLa,
    required this.daysDescriptionPt,
    required this.weekdays,
  });

  static MysteryGroup forDate(DateTime date) {
    return MysteryGroup.values.firstWhere(
      (group) => group.weekdays.contains(date.weekday),
    );
  }
}

class MysteryItem {
  final int number;
  final String titlePt;
  final String titleLa;

  /// Passagem bíblica onde o mistério é narrado.
  final String citation;

  /// Breve meditação para ajudar a contemplar o mistério.
  final String meditationPt;

  /// Virtude tradicionalmente pedida neste mistério ("fruto do mistério").
  final String fruitPt;

  const MysteryItem({
    required this.number,
    required this.titlePt,
    required this.titleLa,
    required this.citation,
    required this.meditationPt,
    required this.fruitPt,
  });

  String titleFor(PrayerLanguage lang) =>
      lang == PrayerLanguage.ptBr ? titlePt : titleLa;
}

class RosaryNode {
  final int index;
  final BeadType type;
  final int? decade; // 1 a 5 nas dezenas
  final int? beadInDecade; // 1 a 3 (haste) ou 1 a 10 (dezenas)

  const RosaryNode({
    required this.index,
    required this.type,
    this.decade,
    this.beadInDecade,
  });

  bool get closesIntroHailMarys =>
      type == BeadType.hailMaryIntro && beadInDecade == 3;

  bool get closesDecade => type == BeadType.hailMary && beadInDecade == 10;
}

class RosaryBuilder {
  /// Gera a sequência real das 61 posições do terço:
  /// 0: Crucifixo
  /// 1: 1ª conta grande (Pai-Nosso inicial)
  /// 2..4: 3 contas pequenas (3 Ave-Marias iniciais)
  /// 5, 16, 27, 38, 49: Contas grandes dos 5 Mistérios
  /// 6..15, 17..26, 28..37, 39..48, 50..59: 5 dezenas de Ave-Marias
  /// 60: Entremeio / Medalha (Encerramento, Salve Rainha e Ladainha)
  static List<RosaryNode> buildNodes() {
    final List<RosaryNode> nodes = [];

    nodes.add(const RosaryNode(index: 0, type: BeadType.crucifix));
    nodes.add(const RosaryNode(index: 1, type: BeadType.ourFatherIntro));

    for (int i = 1; i <= 3; i++) {
      nodes.add(
        RosaryNode(index: 1 + i, type: BeadType.hailMaryIntro, beadInDecade: i),
      );
    }

    int currentIndex = 5;
    for (int decade = 1; decade <= 5; decade++) {
      nodes.add(
        RosaryNode(
          index: currentIndex++,
          type: BeadType.mysteryOurFather,
          decade: decade,
        ),
      );

      for (int bead = 1; bead <= 10; bead++) {
        nodes.add(
          RosaryNode(
            index: currentIndex++,
            type: BeadType.hailMary,
            decade: decade,
            beadInDecade: bead,
          ),
        );
      }
    }

    nodes.add(RosaryNode(index: currentIndex, type: BeadType.centerpiece));
    return nodes;
  }
}
