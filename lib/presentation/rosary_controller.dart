import 'package:flutter/foundation.dart';
import '../domain/rosary_models.dart';

class RosaryController extends ChangeNotifier {
  final List<RosaryNode> nodes = RosaryBuilder.buildNodes();
  final MysteryGroup todayGroup = MysteryGroup.forDate(DateTime.now());

  late MysteryGroup selectedGroup;
  PrayerLanguage language = PrayerLanguage.ptBr;

  int? activeBeadIndex;                 // null = terço em tamanho original
  final Set<int> completedBeads = {};   // contas confirmadas com "Ok"
  int? suggestedNextIndex = 0;          // começa indicando o Crucifixo

  RosaryController() {
    selectedGroup = todayGroup;
  }

  bool get isReading => activeBeadIndex != null;

  RosaryNode? get activeNode =>
      activeBeadIndex != null ? nodes[activeBeadIndex!] : null;

  bool canSelectBead(int index) {
    if (completedBeads.contains(index)) return false;
    if (index > 0 && !completedBeads.contains(index - 1)) return false;
    return true;
  }

  void selectBead(int index) {
    if (!canSelectBead(index)) return;
    activeBeadIndex = index;
    notifyListeners();
  }

  void confirmPrayer() {
    if (activeBeadIndex == null) return;
    final int finished = activeBeadIndex!;
    completedBeads.add(finished);
    activeBeadIndex = null; // devolve o terço ao tamanho original
    suggestedNextIndex = finished < nodes.length - 1 ? finished + 1 : null;
    notifyListeners();
  }

  void closeWithoutCompleting() {
    activeBeadIndex = null;
    notifyListeners();
  }

  void setLanguage(PrayerLanguage newLanguage) {
    if (language == newLanguage) return;
    language = newLanguage;
    notifyListeners();
  }

  void setMysteryGroup(MysteryGroup group) {
    if (selectedGroup == group) return;
    selectedGroup = group;
    notifyListeners();
  }

  void resetRosary() {
    activeBeadIndex = null;
    completedBeads.clear();
    suggestedNextIndex = 0;
    notifyListeners();
  }
}