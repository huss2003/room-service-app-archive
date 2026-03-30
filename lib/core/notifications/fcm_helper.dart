import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

Future<void> _firebaseMessagingBackgroundHandler(
    RemoteMessage message,
    ) async {
  await Firebase.initializeApp();
  if (kDebugMode) {
    print("Handling a background message: ${message.messageId}");
  }
}

class FCMHelper {
  static final FCMHelper _singleton = FCMHelper._internal();

  /// Create a [AndroidNotificationChannel] for heads up notifications
  late AndroidNotificationChannel channel;

  /// Initialize the [FlutterLocalNotificationsPlugin] package.
  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

  factory FCMHelper.instance() {
    return _singleton;
  }

  FCMHelper._internal();

  Future<void> initMessaging() async {
    try {
      // FirebaseMessaging fm = FirebaseMessaging.instance;
      // NotificationSettings settings = await fm.requestPermission(
      //   alert: true,
      //   announcement: false,
      //   badge: true,
      //   carPlay: false,
      //   criticalAlert: true,
      //   provisional: false,
      //   sound: true,
      // );

      await initNotificationChannel();

      /// Foreground Notification
      FirebaseMessaging.onMessage.listen((message) {
        if (kDebugMode) {
          print('Got a message whilst in the foreground!');
          print('Message data: ${message.data}');
        }

        if (message.notification != null) {
          if (kDebugMode) {
            print(
              'Message also contained a notification: ${message.notification}',
            );
          }

          _tryLocalNotificationForAndroid(message);
        }
      });

      /// Background Notification
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        if (kDebugMode) {
          print("MsgOpened: ${message.notification?.title}");
        }
      });


    } catch (error) {
      if (kDebugMode) {
        print(error);
      }
    }
  }

  Future<void> initNotificationChannel() async {
    if (kIsWeb) {
      return;
    }
    channel = const AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // title
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
      showBadge: true,
    );

    AndroidInitializationSettings androidSettings =
    const AndroidInitializationSettings('mipmap/ic_launcher');
    var iOSSettings = const DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    var initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );

    flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (payload) {
        if (kDebugMode) {
          print(payload);
        }
      },
    );

    /// Create an Android Notification Channel.
    ///
    /// We use this channel in the `AndroidManifest.xml` file to override the
    /// default FCM channel to enable heads up notifications.
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    
    flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.requestPermission();

    // registerForBroadcastTopic("testing");

    /// Update the iOS foreground notification presentation options to allow
    /// heads up notifications.
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<String?> getFCMToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    if (kDebugMode) {
      print("FCM: $token");
    }
    return token;
  }

  Future<void> registerForBroadcastTopic(String topic) async {
    return await FirebaseMessaging.instance.subscribeToTopic(topic);
  }

  Future<void> unRegisterForBroadcastTopic(String topic) async {
    return await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
  }

  void _tryLocalNotificationForAndroid(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    // If `onMessage` is triggered with a notification, construct our own
    // local notification to show to users using the created channel.
    if (notification != null && android != null) {
      flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description ?? "",
            ),
          ));
    }
  }
}