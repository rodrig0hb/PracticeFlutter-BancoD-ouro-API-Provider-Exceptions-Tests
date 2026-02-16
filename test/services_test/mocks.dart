// test/services/mocks.dart
import 'package:flutter_banco_douro/services/account_services.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;

@GenerateMocks([AccountServices, http.Client])
void main() {}
