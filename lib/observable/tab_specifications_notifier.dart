
import 'package:tab_generator/observable/easy_notifier.dart';

import '../model/tab_specification.dart';

class TabSpecificationsNotifier extends EasyNotifier {

  TabSpecification _tabSpecification;

  TabSpecificationsNotifier({required TabSpecification tabSpecs}): _tabSpecification = tabSpecs;

  set tabSpecs (TabSpecification tabSpecs) {
    notify(()=> _tabSpecification = tabSpecs);
  }

  TabSpecification get tabSpecs => _tabSpecification;
}