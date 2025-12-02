import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';


// This is a minimal example demonstrating a play/pause button and a seek bar.
// More advanced examples demonstrating other features can be found in the same
// directory as this example in the GitHub repository.


class HardwareManager
{
  late TakePhotoOrVideo takePhotoOrVideo;
  late AudioPlayerSet audioPlayerSet;
  HardwareManager()
  {
    takePhotoOrVideo = TakePhotoOrVideo();
    audioPlayerSet = AudioPlayerSet();
  }
}


/// ///////////////////// ///
/// Take Photo and Video  ///
/// ////////////////////  ///
/*
Take Photo From Camera And Gallery Start
  Step 1: add this framework in pub.dev image_picker: ^1.0.7
* */

class TakePhotoOrVideo
{
  Future<XFile?> openGalleryForPhoto(BuildContext context) async
  {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    return image;
  }

  Future<XFile?> openGalleryForVideo(BuildContext context) async
  {
    final XFile? video = await ImagePicker().pickVideo(source: ImageSource.gallery);
    return video;
  }

  Future<XFile?> openCameraForPhoto(BuildContext context) async
  {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
    return image;
  }



  Future<XFile?> openCameraForVideo(BuildContext context) async
  {
    final XFile? video = await ImagePicker().pickVideo(source: ImageSource.camera);
    return video;
  }

  alertDialogForGetSinglePhoto(BuildContext context)
  {
    return showDialog(context: context,builder: (BuildContext context){
      return AlertDialog(
        title: const Text("Choose photo from ",style: TextStyle(color: Colors.blue),),
        content: SingleChildScrollView(
          child: ListBody(
            children: [
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: (){
                  Navigator.pop(context);
                  openGalleryForPhoto(context);
                },
                title: const Text("Gallery"),
                leading: const Icon(Icons.account_box,color: Colors.blue,),
              ),
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: (){
                  Navigator.pop(context);
                  openCameraForPhoto(context);
                },
                title: const Text("Camera"),
                leading: const Icon(Icons.camera,color: Colors.blue,),
              ),
            ],
          ),
        ),
      );
    });
  }

  alertDialogForGetSingleVideo(BuildContext context)
  {
    return showDialog(context: context,builder: (BuildContext context){
      return AlertDialog(
        title: const Text("Choose photo from ",style: TextStyle(color: Colors.blue),),
        content: SingleChildScrollView(
          child: ListBody(
            children: [
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: (){
                  Navigator.pop(context);
                  openGalleryForPhoto(context);
                },
                title: const Text("Gallery"),
                leading: const Icon(Icons.account_box,color: Colors.blue,),
              ),
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: (){
                  Navigator.pop(context);
                  openCameraForPhoto(context);
                },
                title: const Text("Camera"),
                leading: const Icon(Icons.camera,color: Colors.blue,),
              ),
            ],
          ),
        ),
      );
    });
  }
}

/*
Play Audio file
 */



class AudioPlayerSet
{
  late AudioPlayer audioPlayerPourBeer;
  late AudioPlayer audioPlayerBeerFinish;

  AudioPlayerSet()
  {
    initAudioSetup();
    beerPourAudioInit();
    beerFinishAudioInit();
  }

  initAudioSetup()
  {
    audioPlayerPourBeer = AudioPlayer();
    audioPlayerBeerFinish = AudioPlayer();

  }

  Future<void> beerPourAudioInit() async
  {
    try {
     // String url= "assets/audio/pour_beer.mp3";
      //await audioPlayerPourBeer.setUrl(url);
      await audioPlayerPourBeer.setAsset('assets/audio/pour_beer.mp3');
      if (kDebugMode) {
        print("Audio successfully set");
      }
    }
    catch (e)
    {
      if (kDebugMode) {
        print("Error loading audio source: $e");
      }
    }
  }

  Future<void> beerFinishAudioInit() async
  {
    try {
   //   String url= "assets/audio/beer_finish.mp3";
     // await audioPlayerBeerFinish.setUrl(url);
      await audioPlayerBeerFinish.setAsset('assets/audio/beer_finish.mp3');
      if (kDebugMode) {
        print("Audio successfully set");
      }
    }
    catch (e)
    {
      if (kDebugMode) {
        print("Error loading audio source: $e");
      }
    }
  }

}


