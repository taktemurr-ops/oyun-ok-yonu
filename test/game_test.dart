import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_ok_yonu/oyun_ok_yonu.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(okYonuConfig.title.length, 33);
    expect(okYonuConfig.tagline.length, 33);
    for (final s in okYonuConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(okYonuConfig.gameId, okYonuId);
    expect(okYonuRules.gameId, okYonuId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(okYonuRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: okYonuId, optionalMechanics: okYonuRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(okYonuRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
