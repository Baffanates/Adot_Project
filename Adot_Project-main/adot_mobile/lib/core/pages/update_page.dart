import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/theme/app_theme_data.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdatePage extends StatefulWidget {
  UpdatePage({Key? key}) : super(key: key);

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      debugShowCheckedModeBanner: false,
      theme: appThemeData(context),
      home: Scaffold(
        backgroundColor: ThemeColors.backgroundColor,
        appBar: AppBar(
          title: Text("updateAvailable".tr()),
          centerTitle: true,
          leading: Container(),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      "update_to_continue".tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                CustomButtonWidget(
                    buttonText: "update_now".tr(),
                    onPressed: () => _launchURL(playStoreURL))
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }
}
