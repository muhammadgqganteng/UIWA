import 'package:get/get.dart';
import 'package:ui_wa/module/chat/chat.dart';
import 'package:ui_wa/module/pembaruan/pembaruan.dart';
import 'package:ui_wa/module/pangilan/panggilan.dart';
import 'package:ui_wa/module/komunitas/komunitas.dart';

part 'app_routes.dart';

class GetPages {
  static const initial = Routes.Chat;

  static final routes = [
    GetPage(name: Routes.Chat, page: () => const Chat()),
    GetPage(name: Routes.Pembaruan, page: () => const Pembaruan()),
    GetPage(name: Routes.Komunitas, page: () => const Komunitas()),
    GetPage(name: Routes.Panggilan, page: () => const Panggilan()),
  ];
}
