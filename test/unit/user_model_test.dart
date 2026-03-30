import 'package:flutter_test/flutter_test.dart';
import 'package:room_service_app/data/models/user_model.dart';
import 'package:room_service_app/core/utils/constants/ticket_status.dart';

void main() {
  group('UserModel.fromJson()', () {
    test('parses all basic fields correctly', () {
      final json = {
        'id': 42,
        'userName': 'john.doe',
        'password': 'secret',
        'token': 'jwt_token_here',
        'fcmtoken': 'fcm_abc',
        'name': 'John Doe',
        'roleName': 'Admin',
        'expiresin': 3600,
        'url': 'https://example.com',
        'photo': 'photo.jpg',
        'rList': null,
      };
      final user = UserModel.fromJson(json);
      expect(user.id, 42);
      expect(user.userName, 'john.doe');
      expect(user.token, 'jwt_token_here');
      expect(user.fcmToken, 'fcm_abc');
      expect(user.name, 'John Doe');
      expect(user.roleName, 'Admin');
      expect(user.expiresIn, 3600);
      expect(user.rList, isNull);
    });

    test('parses rList correctly when populated', () {
      final json = {
        'id': 1,
        'userName': 'admin',
        'rList': [
          {'roleName': 'Admin'},
          {'roleName': 'Staff'},
        ],
      };
      final user = UserModel.fromJson(json);
      expect(user.rList, isNotNull);
      expect(user.rList!.length, 2);
      expect(user.rList![0].roleName, 'Admin');
      expect(user.rList![1].roleName, 'Staff');
    });

    test('handles null rList gracefully', () {
      final json = {'id': 1, 'userName': 'test', 'rList': null};
      final user = UserModel.fromJson(json);
      expect(user.rList, isNull);
    });

    test('handles missing optional fields gracefully', () {
      final json = <String, dynamic>{};
      final user = UserModel.fromJson(json);
      expect(user.id, isNull);
      expect(user.token, isNull);
      expect(user.rList, isNull);
    });
  });

  group('UserModel role checks', () {
    UserModel makeUser(List<String> roles) {
      return UserModel.fromJson({
        'id': 1,
        'userName': 'test',
        'rList': roles.map((r) => {'roleName': r}).toList(),
      });
    }

    test('isAdminMember() returns true for Admin role', () {
      expect(makeUser(['Admin']).isAdminMember(), isTrue);
    });

    test('isAdminMember() returns false for Staff role', () {
      expect(makeUser(['Staff']).isAdminMember(), isFalse);
    });

    test('isStaffMember() returns true for Staff role', () {
      expect(makeUser(['Staff']).isStaffMember(), isTrue);
    });

    test('isStaffMember() returns false for Admin role', () {
      expect(makeUser(['Admin']).isStaffMember(), isFalse);
    });

    test('user with both Admin and Staff roles passes both checks', () {
      final user = makeUser(['Admin', 'Staff']);
      expect(user.isAdminMember(), isTrue);
      expect(user.isStaffMember(), isTrue);
    });

    test('user with no roles fails both checks', () {
      final user = makeUser([]);
      expect(user.isAdminMember(), isFalse);
      expect(user.isStaffMember(), isFalse);
    });

    test('user with null rList fails both checks', () {
      final user = UserModel(id: 1, userName: 'test');
      expect(user.isAdminMember(), isFalse);
      expect(user.isStaffMember(), isFalse);
    });
  });

  group('UserModel.isUserPermittedAction()', () {
    UserModel makeUser(List<String> roles) {
      return UserModel.fromJson({
        'id': 1,
        'userName': 'test',
        'rList': roles.map((r) => {'roleName': r}).toList(),
      });
    }

    test('Admin can perform cancel action', () {
      expect(
          makeUser(['Admin'])
              .isUserPermittedAction(TicketStatus.cancelled),
          isTrue);
    });

    test('Admin can perform assign action', () {
      expect(
          makeUser(['Admin'])
              .isUserPermittedAction(TicketStatus.assigned),
          isTrue);
    });

    test('Admin can perform complete action', () {
      expect(
          makeUser(['Admin'])
              .isUserPermittedAction(TicketStatus.completed),
          isTrue);
    });

    test('Staff can perform complete action', () {
      expect(
          makeUser(['Staff'])
              .isUserPermittedAction(TicketStatus.completed),
          isTrue);
    });

    test('Staff CANNOT perform cancel action', () {
      expect(
          makeUser(['Staff'])
              .isUserPermittedAction(TicketStatus.cancelled),
          isFalse);
    });

    test('Staff CANNOT perform assign action', () {
      expect(
          makeUser(['Staff'])
              .isUserPermittedAction(TicketStatus.assigned),
          isFalse);
    });

    test('user with no roles cannot perform any action', () {
      final user = makeUser([]);
      expect(user.isUserPermittedAction(TicketStatus.completed), isFalse);
      expect(user.isUserPermittedAction(TicketStatus.assigned), isFalse);
      expect(user.isUserPermittedAction(TicketStatus.cancelled), isFalse);
    });
  });

  group('UserModel.toJson()', () {
    test('serializes and round-trips correctly', () {
      final original = UserModel(
        id: 7,
        userName: 'jane',
        token: 'tok123',
        name: 'Jane Smith',
        roleName: 'Staff',
      );
      final json = original.toJson();
      expect(json['id'], 7);
      expect(json['userName'], 'jane');
      expect(json['token'], 'tok123');
      expect(json['name'], 'Jane Smith');
      expect(json['roleName'], 'Staff');
    });
  });
}
