import 'package:flutter_test/flutter_test.dart';
import 'package:room_service_app/core/utils/constants/ticket_status.dart';

void main() {
  group('TicketStatus constants', () {
    test('allTickets is 0', () => expect(TicketStatus.allTickets, 0));
    test('unAssigned is 1', () => expect(TicketStatus.unAssigned, 1));
    test('assigned is 2', () => expect(TicketStatus.assigned, 2));
    test('completed is 4', () => expect(TicketStatus.completed, 4));
    test('cancelled is 5', () => expect(TicketStatus.cancelled, 5));

    test('all list contains unAssigned, assigned, completed', () {
      expect(TicketStatus.all, containsAll([1, 2, 4]));
      expect(TicketStatus.all, isNot(contains(0)));
      expect(TicketStatus.all, isNot(contains(5)));
    });
  });

  group('TicketStatus.getLabel()', () {
    test('returns "All" for allTickets (0)', () {
      expect(TicketStatus.getLabel(0), 'All');
    });
    test('returns "New / Unassigned" for unAssigned (1)', () {
      expect(TicketStatus.getLabel(1), 'New / Unassigned');
    });
    test('returns "In Process" for assigned (2)', () {
      expect(TicketStatus.getLabel(2), 'In Process');
    });
    test('returns "Completed" for completed (4)', () {
      expect(TicketStatus.getLabel(4), 'Completed');
    });
    test('returns "Cancelled" for cancelled (5)', () {
      expect(TicketStatus.getLabel(5), 'Cancelled');
    });
    test('returns empty string for unknown status', () {
      expect(TicketStatus.getLabel(99), '');
    });
  });

  group('TicketStatus.getNextAction()', () {
    test('from unAssigned returns assigned', () {
      expect(TicketStatus.getNextAction(TicketStatus.unAssigned),
          TicketStatus.assigned);
    });
    test('from assigned returns completed', () {
      expect(TicketStatus.getNextAction(TicketStatus.assigned),
          TicketStatus.completed);
    });
    test('from completed returns -1 (no next action)', () {
      expect(TicketStatus.getNextAction(TicketStatus.completed), -1);
    });
    test('from cancelled returns -1 (no next action)', () {
      expect(TicketStatus.getNextAction(TicketStatus.cancelled), -1);
    });
    test('from allTickets (0) returns -1', () {
      expect(TicketStatus.getNextAction(TicketStatus.allTickets), -1);
    });
  });

  group('TicketStatus.getActionName()', () {
    test('returns "Assign" for assigned status', () {
      expect(TicketStatus.getActionName(TicketStatus.assigned), 'Assign');
    });
    test('returns "Complete" for completed status', () {
      expect(TicketStatus.getActionName(TicketStatus.completed), 'Complete');
    });
    test('returns empty string for unAssigned', () {
      expect(TicketStatus.getActionName(TicketStatus.unAssigned), '');
    });
    test('returns empty string for cancelled', () {
      expect(TicketStatus.getActionName(TicketStatus.cancelled), '');
    });
  });

  group('TicketStatus.canCancelTicket()', () {
    test('can cancel unAssigned ticket', () {
      expect(TicketStatus.canCancelTicket(TicketStatus.unAssigned), isTrue);
    });
    test('can cancel assigned ticket', () {
      expect(TicketStatus.canCancelTicket(TicketStatus.assigned), isTrue);
    });
    test('cannot cancel completed ticket', () {
      expect(TicketStatus.canCancelTicket(TicketStatus.completed), isFalse);
    });
    test('cannot cancel already-cancelled ticket', () {
      expect(TicketStatus.canCancelTicket(TicketStatus.cancelled), isFalse);
    });
    test('cannot cancel allTickets filter (0)', () {
      expect(TicketStatus.canCancelTicket(TicketStatus.allTickets), isFalse);
    });
  });

  group('TicketStatus.allowedActionsForRole', () {
    test('Admin can cancel tickets', () {
      expect(
          TicketStatus.allowedActionsForRole['Admin'],
          containsAll([TicketStatus.cancelled]));
    });
    test('Admin can assign and complete tickets', () {
      expect(
          TicketStatus.allowedActionsForRole['Admin'],
          containsAll([TicketStatus.assigned, TicketStatus.completed]));
    });
    test('Staff can only complete tickets', () {
      expect(
          TicketStatus.allowedActionsForRole['Staff'],
          contains(TicketStatus.completed));
      expect(
          TicketStatus.allowedActionsForRole['Staff'],
          isNot(contains(TicketStatus.assigned)));
      expect(
          TicketStatus.allowedActionsForRole['Staff'],
          isNot(contains(TicketStatus.cancelled)));
    });
    test('Unknown role has no entry or empty list', () {
      final actions =
          TicketStatus.allowedActionsForRole['SuperAdmin'] ?? [];
      expect(actions, isEmpty);
    });
  });
}
