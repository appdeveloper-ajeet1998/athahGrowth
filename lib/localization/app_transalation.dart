import 'package:get/get.dart';

import 'bn.dart';
import 'en.dart';
import 'gu.dart';
import 'hi.dart';
import 'kn.dart';
import 'ml.dart';
import 'mr.dart';
import 'or.dart';
import 'pa.dart';
import 'te.dart';
import 'ta.dart';
import 'ur.dart';

class AppTranslation extends Translations {

  @override
  Map<String, Map<String, String>> get keys => {

    'en_US': en,

    'hi_IN': hi,

    'mr_IN': mr,
    'pa_IN': pa,
    'bn_IN': bn,
    'gu_IN': gu,
    'kn_IN': kn,
    'ml_IN': ml,
    'or_IN': or,
    'ta_IN': ta,
    'te_IN': te,
    'ur_IN': ur,

  };
}