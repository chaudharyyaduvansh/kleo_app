import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_sound/flutter_sound.dart';
//import 'package:flutter_webrtc/flutter_webrtc.dart' as rtc;

import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:permission_handler/permission_handler.dart';

/*class LiveAudioStream extends StatefulWidget {
  const LiveAudioStream({super.key});

  @override
  LiveAudioStreamState createState() => LiveAudioStreamState();
}

class LiveAudioStreamState extends State<LiveAudioStream> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _initRecorder();
  }

  Future<void> _initRecorder() async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
  }

  void _startStreaming() async {
    /*if (!_isRecording)
    {
      await _recorder.startRecorder(
        codec: Codec.pcm16,
          sampleRate:16000,
          numChannels:1,
          bitRate:16000,
          bufferSize:8192,
          enableVoiceProcessing:false,
          toStream:(response){

          });

      setState(() => _isRecording = true);
    }*/
  }

  void _stopStreaming() async {
    await _recorder.stopRecorder();
    setState(() => _isRecording = false);
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live Audio Streaming")),
      body: Center(
        child: ElevatedButton(
          onPressed: _isRecording ? _stopStreaming : _startStreaming,
          child: Text(_isRecording ? "Stop Streaming" : "Start Streaming"),
        ),
      ),
    );
  }
}*/

/*

class VoIPCallWebRTCManager
{
  RxString callerID = "".obs;
  RxString calleeID = "".obs;
  RxBool isAudioOn = true.obs;
  RxBool isVideoOn = false.obs;
  RxBool isFrontCameraSelected = true.obs;
  RxBool isRemoteStreamAvailable = false.obs;
  //final currentCallStatus = CallStatusString.callConnecting.obs;
  String callSessionID = "";

  RxString callStatus = "Connecting...".obs;

  late rtc.RTCVideoRenderer localRTCVideoRenderer;
  late rtc.RTCVideoRenderer remoteRTCVideoRenderer;

  late rtc.MediaStream localStream;
  rtc.RTCPeerConnection? rtcPeerConnection;
  List<rtc.RTCIceCandidate> rtcIceCandidatesBuffer = [];
  final List<rtc.RTCIceCandidate> remoteCandidateBuffer = [];
  bool remoteDescriptionSet = false;


  VoIPCallWebRTCManager({required this.callSessionID,required iAmCaller}) {
    localRTCVideoRenderer = rtc.RTCVideoRenderer();
    remoteRTCVideoRenderer = rtc.RTCVideoRenderer();
    initializeCall(iAmCaller: iAmCaller);
  }

  dynamic incomingOffer;

  Future<void> initializeCall({required bool iAmCaller}) async
  {
    try {
      rtcPeerConnection = await rtc.createPeerConnection({
        'iceServers': [
          {
            'urls': 'stun:${AppSession.appDomain}:5014'
          },
          {
            'urls': ['turn:${AppSession.appDomain}:5014', 'turns:${AppSession.appDomain}:5015'],
            'username': 'webrtcuser',
            'credential': 'webRtc@2025f'
          }
        ]
      });

      /// on answer  and track
      rtcPeerConnection!.onTrack = (event) async {
        if (kDebugMode) {
          print('Track received: ${event.track.kind}');
        }
        if(event.streams.isNotEmpty){
          remoteRTCVideoRenderer.srcObject = event.streams[0];
          await remoteRTCVideoRenderer.initialize();
          isRemoteStreamAvailable.value = true;
          callStatus.value = "Connected";
        }
      };

      rtcPeerConnection!.onIceConnectionState = (state) {
        if (kDebugMode) {
          print("🧊 ICE Connection State: $state");
        }
        if (state == rtc.RTCIceConnectionState.RTCIceConnectionStateConnected) {
          if (kDebugMode) {
            print("✅ ICE connection established successfully!");
          }
        }
      };

      rtcPeerConnection!.onIceGatheringState = (state) {
        if (kDebugMode) {
          print("🧊 ICE Gathering State: $state");
        }
      };

      localStream = await rtc.navigator.mediaDevices.getUserMedia({
        'audio': isAudioOn.value,
        'video': isVideoOn.value
            ? {
          'facingMode':
          isFrontCameraSelected.value ? 'user' : 'environment'
        }
            : false,
      });

      localStream.getTracks().forEach((track) {
        rtcPeerConnection!.addTrack(track, localStream);
      });

      rtcPeerConnection!.onIceCandidate = (rtc.RTCIceCandidate candidate) {
        if (candidate.candidate != null) {
          rtcIceCandidatesBuffer.add(candidate);
          var messageReq = createDTOWebRTC(messageType: "candidate",
              iceCandidate: candidate.candidate,
              sdpMid: candidate.sdpMid,
              sdpMidLineIndex: candidate.sdpMLineIndex);
          //MyApp.appEngine.sendRequestOnVoipCallWebSocket(
             // messageReq, CommandsForVoipCall.voipSessionWebRTCMode);
        }
      };

      iAmCaller ? await handleOutgoingCall() : null;
      // if (incomingOffer != null) {
      //   await handleIncomingCall();
      // } else {
      //   // localRTCVideoRenderer.srcObject = localStream;
      //   await handleOutgoingCall();
      //
      // }
    }
    catch (e) {
      callStatus.value = "Error: Unable to initialize call.";
      if (kDebugMode) {
        print("❌ Error initializing call: $e");
      }
    }
  }

  Future<void> handleIncomingCall() async
  {
    try {
      Map<String, dynamic> offerJson = jsonDecode(incomingOffer.toString());

      await rtcPeerConnection!.setRemoteDescription(
        rtc.RTCSessionDescription(
          offerJson['sdpOffer']["sdp"],
          offerJson['sdpOffer']["type"],
        ),
      );
      remoteDescriptionSet = true;

      for (var candidate in remoteCandidateBuffer) {
        await rtcPeerConnection!.addCandidate(candidate);
      }
      remoteCandidateBuffer.clear();

      rtc.RTCSessionDescription answer =
      await rtcPeerConnection!.createAnswer();
      await rtcPeerConnection!.setLocalDescription(answer);

      var messageReq = createDTOWebRTC(
          messageType: "answer",
          answer: jsonEncode({
            'sdpAnswer': {'sdp': answer.sdp, 'type': answer.type}
          }));
      //MyApp.appEngine.sendRequestOnVoipCallWebSocket(
         // messageReq, CommandsForVoipCall.voipSessionWebRTCMode);
    }
    catch (e) {
      callStatus.value = "Error handling incoming call.";
      if (kDebugMode) {
        print("❌ Error handling incoming call: $e");
      }
    }
  }

  Future<void> handleOutgoingCall() async {
    try {
      rtc.RTCSessionDescription offer = await rtcPeerConnection!.createOffer();
      await rtcPeerConnection!.setLocalDescription(offer);
      var messageReq =
      createDTOWebRTC(messageType: "offer",offer: jsonEncode({'sdpOffer': offer.toMap()}));
      ///MyApp.appEngine.sendRequestOnVoipCallWebSocket(
         // messageReq, CommandsForVoipCall.voipSessionWebRTCMode);
    } catch (e) {
      callStatus.value = "Error handling outgoing call.";
      if (kDebugMode) {
        print("❌ Error handling outgoing call: $e");
      }
    }
  }

  @override
  Future<void> responseFromWebSocketVoipData(responseDict) async {
    int command = int.parse(responseDict['command'].toString());

    //if (command == CommandsForVoipCall.voipSessionWebRTCModeResponse)
    {
      try {
        if (responseDict['data']['ResponseType'] == "ReceiveOffer") {
          Map<String, dynamic> offerJson = jsonDecode(responseDict['data']['offer']);
          rtc.RTCSessionDescription offer = rtc.RTCSessionDescription(
            offerJson['sdpOffer']['sdp'],
            offerJson['sdpOffer']['type'],
          );

          incomingOffer = offer;

          await rtcPeerConnection!.setRemoteDescription(offer);
          remoteDescriptionSet = true;

          for (var candidate in remoteCandidateBuffer) {
            await rtcPeerConnection?.addCandidate(candidate);
          }
          remoteCandidateBuffer.clear();

          rtc.RTCSessionDescription answer =
          await rtcPeerConnection!.createAnswer();

          var messageReq = createDTOWebRTC(
              messageType: "answer",
              answer: jsonEncode({
                'sdpAnswer': {'sdp': answer.sdp, 'type': answer.type}
              }));
          //MyApp.appEngine.sendRequestOnVoipCallWebSocket(
             // messageReq, CommandsForVoipCall.voipSessionWebRTCMode);
          await rtcPeerConnection!.setLocalDescription(answer);
        } else if (responseDict['data']['ResponseType'] == "ReceiveAnswer") {
          Map<String, dynamic> decodedMap = jsonDecode(responseDict['data']['answer']);
          rtc.RTCSessionDescription answer = rtc.RTCSessionDescription(
            decodedMap['sdpAnswer']['sdp'],
            'answer',
          );

          await rtcPeerConnection?.setRemoteDescription(answer);
          remoteDescriptionSet = true;

          for (var candidate in remoteCandidateBuffer) {
            await rtcPeerConnection?.addCandidate(candidate);
          }
          remoteCandidateBuffer.clear();
        } else if (responseDict['ResponseType'] == "ReceiveIceCandidate") {
          final List<dynamic> iceCandidateData =
          jsonDecode(responseDict['ice_candidate']);
          String candidateString = iceCandidateData[0];
          String sdpMid = iceCandidateData[1];
          int sdpMLineIndex = iceCandidateData[2];

          rtc.RTCIceCandidate rtcIceCandidate =
          rtc.RTCIceCandidate(candidateString, sdpMid, sdpMLineIndex);

          if (remoteDescriptionSet) {
            if (kDebugMode) {
              print("✅ Adding ICE Candidate directly");
            }
            await rtcPeerConnection?.addCandidate(rtcIceCandidate);
          } else {
            if (kDebugMode) {
              print("⏳ Buffering ICE Candidate");
            }
            remoteCandidateBuffer.add(rtcIceCandidate);
          }
        } else if (responseDict['data']['ResponseType'] == "EndCall") {}
      }
      catch(e){
        if (kDebugMode) {
          print("Voip Data received error: $e");
        }
      }

    }
  }

  /// Create a DTOMap for WEbSocket VoIp call communication
  Map<String, dynamic> createDTOWebRTC({
    String? offer,
    String? mediaType,
    String? answer,
    String? iceCandidate,
    String? sdpMid,
    int? sdpMidLineIndex,
    String? reason,
    required String messageType,
  }) {
    Map<String, dynamic> webRTCDTOMap = <String, dynamic>{};

    //webRTCDTOMap['command'] = CommandsForVoipCall.voipSessionWebRTCMode;
    webRTCDTOMap['offer'] = offer;
    webRTCDTOMap['media_type'] = mediaType;
    webRTCDTOMap['answer'] = answer;
    webRTCDTOMap['ice_candidate'] = iceCandidate;
    webRTCDTOMap['sdp_mid'] = sdpMid;
    webRTCDTOMap['sdp_mline_index'] = sdpMidLineIndex;
    webRTCDTOMap['reason'] = reason;
    webRTCDTOMap['call_session_id'] = callSessionID;
    webRTCDTOMap['webrtc_message_type'] = messageType;

    return webRTCDTOMap;
  }

  dispose(){
    remoteRTCVideoRenderer.dispose();
    localRTCVideoRenderer.dispose();
  }
}
*/