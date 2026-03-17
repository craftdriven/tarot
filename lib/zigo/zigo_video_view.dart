import 'package:flutter/material.dart';
import 'package:tarrot/config/configs.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class ZigoVideoCallView extends StatelessWidget {
  final String callID;
  final String userID;

  const ZigoVideoCallView({
    super.key,
    required this.callID,
    required this.userID,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tarot"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Container with red color
            Container(
              color: Colors.blue,
              width: double.infinity,
              height: 200,
              child: ListView.builder(
                itemCount: 4,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    width: 150,
                    height: 100,
                    color: Colors.red,
                    margin: const EdgeInsets.all(8.0),
                    child: Image.network(
                      "https://images.anothermanmag.com/448/azure/anotherman-prod/370/6/376016.jpg",
                      fit: BoxFit.fill,
                    ),
                  );
                },
              ),
            ),
            // Expanded to take remaining space and show ZegoUIKitPrebuiltCall widget
            Expanded(
              child: ZegoUIKitPrebuiltCall(
                appID: appIDConstant,
                appSign: appSignConstant,
                callID: callID,
                userID: userID,
                // events: ZegoUIKitPrebuiltCallEvents(),
                userName: 'user $userID',
                config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
                  ..video.height,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
