import 'database.dart';

Future<String> setupDatabase() async {
  final conn = await DatabaseConfig.connect();

  try {
    await conn.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id SERIAL PRIMARY KEY,
        username VARCHAR(50) UNIQUE NOT NULL,
        email VARCHAR(100) UNIQUE NOT NULL,
        phonenumber VARCHAR(15) UNIQUE NOT NULL,
        password_hash TEXT NOT NULL,
        role VARCHAR(20) DEFAULT 'user',
        default_address TEXT
      );
    ''');

    await conn.execute('''
      CREATE TABLE IF NOT EXISTS foods (
        id SERIAL PRIMARY KEY,
        name VARCHAR(100) UNIQUE NOT NULL,
        description TEXT,
        price DECIMAL(10, 2) NOT NULL,
        image_url TEXT,
        CONSTRAINT price_positive CHECK (price >= 0)
      );
    ''');

    await conn.execute('''
      CREATE TABLE IF NOT EXISTS bills (
        id SERIAL PRIMARY KEY,
        user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
        order_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
        status VARCHAR(20) DEFAULT 'pending',
        address TEXT NOT NULL,
        phone_number VARCHAR(15) NOT NULL
      );
    ''');

    await conn.execute('''
      CREATE TABLE IF NOT EXISTS detail_bill (
        bill_id INTEGER REFERENCES bills(id) ON DELETE CASCADE,
        food_id INTEGER REFERENCES foods(id) ON DELETE CASCADE,
        quantity INTEGER NOT NULL default 1,
        PRIMARY KEY (bill_id, food_id),
        CONSTRAINT quantity_positive CHECK (quantity > 0)
      );
    ''');

    await conn.execute('''
      INSERT INTO users (username, email, phonenumber, password_hash, role, default_address)
      VALUES ('admin', 'admin@gmail.com', '92348232342', 'admin', 'admin', 'admin')
      ON CONFLICT (username) DO NOTHING;
    ''');

    return "Database setup completed."; 

  } catch (e) {
    return "Error setting up database: $e";

    } finally {
    await conn.close();
  }
}
