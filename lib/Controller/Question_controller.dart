
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';

class QuestionControlle extends GetxController {
  var isindx = 0.obs;
  RxInt bb = 0.obs;
  RxInt tv = 0.obs;
  int cc = 0;
  var bottomindex = 0.obs;
  RxBool isgemed = false.obs;
  RxString getdata = ''.obs;
  RxBool isfinisd = false.obs;
  RxBool bro = false.obs;
  nextquiz() {
    isindx.value++;
    update();
    if (isindx.value == 3) {
      isfinisd.value = true;
      update();
    } else {
      isfinisd.value = false;
    }
    isgemed.value = false;
    update();
  }
}
