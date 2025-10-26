import 'package:dart_sm/dart_sm.dart';

///SM2加密管理器
class SmCryptoUtils {
  ///公钥
  static const publicKey =
      '040a302b5e4b961afb3908a4ae191266ac5866be100fc52e3b8dba9707c8620e64ae790ceffc3bfbf262dc098d293dd3e303356cb91b54861c767997799d2f0060';

  static String sm2Encrypt(String data) => SM2.encrypt(data, publicKey);
}
