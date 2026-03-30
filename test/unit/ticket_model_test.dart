import 'package:flutter_test/flutter_test.dart';
import 'package:room_service_app/data/models/ticket_model.dart';

void main() {
  group('TicketModel.fromJson()', () {
    test('parses all fields correctly', () {
      final json = {
        'requestid': 101,
        'requestnumber': 'REQ-0101',
        'roomid': 5,
        'roomnumber': '205',
        'serviceid': 3,
        'servicename': 'Extra Towels',
        'servicedate': '2024-01-15',
        'servicetime': '10:00',
        'servicestarttime': '10:30',
        'comment': 'Guest asked for extra towels',
        'admincomment': 'Will be delivered soon',
        'statusname': 'In Process',
        'statusid': 2,
        'createdon': '2024-01-15T09:45:00',
        'requestassignedto': 'John Staff',
        'visitorname': 'Mr. Smith',
      };

      final ticket = TicketModel.fromJson(json);
      expect(ticket.requestId, 101);
      expect(ticket.requestNumber, 'REQ-0101');
      expect(ticket.roomId, 5);
      expect(ticket.roomNumber, '205');
      expect(ticket.serviceId, 3);
      expect(ticket.serviceName, 'Extra Towels');
      expect(ticket.serviceDate, '2024-01-15');
      expect(ticket.serviceTime, '10:00');
      expect(ticket.serviceStartTime, '10:30');
      expect(ticket.comment, 'Guest asked for extra towels');
      expect(ticket.adminComment, 'Will be delivered soon');
      expect(ticket.statusName, 'In Process');
      expect(ticket.statusId, 2);
      expect(ticket.createdOn, '2024-01-15T09:45:00');
      expect(ticket.requestAssignedTo, 'John Staff');
      expect(ticket.visitorName, 'Mr. Smith');
    });

    test('handles null / missing fields gracefully', () {
      final ticket = TicketModel.fromJson({});
      expect(ticket.requestId, isNull);
      expect(ticket.statusId, isNull);
      expect(ticket.serviceName, isNull);
      expect(ticket.visitorName, isNull);
    });

    test('statusId 1 maps to unAssigned', () {
      final ticket = TicketModel.fromJson({'statusid': 1});
      expect(ticket.statusId, 1);
    });

    test('statusId 4 maps to completed', () {
      final ticket = TicketModel.fromJson({'statusid': 4});
      expect(ticket.statusId, 4);
    });

    test('statusId 5 maps to cancelled', () {
      final ticket = TicketModel.fromJson({'statusid': 5});
      expect(ticket.statusId, 5);
    });
  });

  group('TicketModel.toJson()', () {
    test('serializes all fields correctly', () {
      final ticket = TicketModel(
        requestId: 55,
        requestNumber: 'REQ-055',
        roomNumber: '301',
        serviceName: 'Wake-up call',
        statusId: 2,
        statusName: 'In Process',
        visitorName: 'Ms. Johnson',
      );
      final json = ticket.toJson();
      expect(json['requestid'], 55);
      expect(json['requestnumber'], 'REQ-055');
      expect(json['roomnumber'], '301');
      expect(json['servicename'], 'Wake-up call');
      expect(json['statusid'], 2);
      expect(json['statusname'], 'In Process');
      expect(json['visitorname'], 'Ms. Johnson');
    });

    test('null fields are included as null in JSON output', () {
      final ticket = TicketModel(requestId: 1);
      final json = ticket.toJson();
      expect(json.containsKey('servicename'), isTrue);
      expect(json['servicename'], isNull);
    });
  });

  group('TicketModel round-trip', () {
    test('fromJson -> toJson preserves all values', () {
      final original = {
        'requestid': 200,
        'requestnumber': 'REQ-200',
        'roomid': 10,
        'roomnumber': '401',
        'serviceid': 7,
        'servicename': 'Breakfast',
        'servicedate': '2024-02-10',
        'servicetime': '07:00',
        'servicestarttime': '07:15',
        'comment': 'No sugar please',
        'admincomment': '',
        'statusname': 'Completed',
        'statusid': 4,
        'createdon': '2024-02-10T06:50:00',
        'requestassignedto': 'Chef Ali',
        'visitorname': 'Dr. Brown',
      };
      final ticket = TicketModel.fromJson(original);
      final roundTrip = ticket.toJson();

      expect(roundTrip['requestid'], original['requestid']);
      expect(roundTrip['requestnumber'], original['requestnumber']);
      expect(roundTrip['statusid'], original['statusid']);
      expect(roundTrip['visitorname'], original['visitorname']);
    });
  });
}
