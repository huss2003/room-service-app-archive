import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:yaml/yaml.dart';

class VersionWidget extends StatelessWidget {
  const VersionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      key: UniqueKey(),
      future: rootBundle.loadString('./version.yaml'),
      builder: (context, snapshot) {
        bool isLoading = false;
        if (snapshot.connectionState == ConnectionState.waiting) {
          isLoading = true;
        }
        String version = "-";
        if (!isLoading && snapshot.data.isValid()) {
          final mapData = loadYaml(snapshot.data as String);
          version = mapData["version"];
        }
        return Text(
          'Version: $version',
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.midGrey,
          ),
          textAlign: TextAlign.center,
        );
      },
    );
  }
}
