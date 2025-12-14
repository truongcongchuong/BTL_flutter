import 'package:postgres/postgres.dart';
import 'package:backend/config/app_conf.dart';

class DatabaseConfig {
  static Future<Connection> connect() async {
    final conn = await Connection.open(
      Endpoint(
        host: dbHost,
        port: dbPort,
        database: dbName,
        username: dbUsername,
        password: dbPassword,
      ),
      settings: const ConnectionSettings(sslMode: SslMode.disable),
    );

    return conn;
  }
}
