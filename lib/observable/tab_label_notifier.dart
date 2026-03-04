
import 'package:tab_generator/model/tab_label_data.dart';

import 'easy_notifier.dart';

/// Observable to changes to the label definition.
class TabLabelNotifier extends EasyNotifier {

  TabLabelData _labelData;

  TabLabelNotifier({required TabLabelData labelData}):_labelData = labelData;


  set labelData(TabLabelData data) {
    notify(() => _labelData = data);
  }

  TabLabelData get labelData => _labelData;
}