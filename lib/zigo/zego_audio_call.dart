// import 'package:flutter/material.dart';
// import 'package:tarrot/config/configs.dart';
// import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

// class ZigoAudioCallView extends StatefulWidget {
//   final String callID;
//   final String userID;
//   const ZigoAudioCallView(
//       {super.key, required this.callID, required this.userID});

//   @override
//   State<ZigoAudioCallView> createState() => _ZigoAudioCallViewState();
// }

// class _ZigoAudioCallViewState extends State<ZigoAudioCallView> {
//   @override
//   Widget build(BuildContext context) {
//     return ZegoUIKitPrebuiltCall(
//       appID: appIDConstant,
//       appSign: appSignConstant,
//       callID: widget.callID,
//       userID: widget.userID,
//       userName: 'user ${widget.userID}',
//       config: ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall(),
//     );
//   }
// }
