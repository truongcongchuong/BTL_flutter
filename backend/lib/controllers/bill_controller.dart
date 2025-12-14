import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../services/bill_service.dart';

class BillController {
  final BillService billService = BillService();

  Router get router {
    final router = Router();

    // GET /bills/<id>
    router.get('/bills/<id>', (Request req, String id) async {
      final billId = int.tryParse(id);
      if (billId == null) {
        return Response(400, body: jsonEncode({'error': 'Invalid bill ID'}));
      }

      final bill = await billService.getBillWithDetails(billId);

      if (bill == null) {
        return Response(404, body: jsonEncode({'error': 'Bill not found'}));
      }

      return Response.ok(
        jsonEncode({'success': true, 'data': bill}),
        headers: {'Content-Type': 'application/json'},
      );
    });

    return router;
  }
}
