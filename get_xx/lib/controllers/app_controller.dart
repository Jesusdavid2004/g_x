import 'package:get/get.dart';
import '../models/profile.dart';
import '../models/message.dart';

class AppController extends GetxController {

  var profiles = <Profile>[
    Profile(
      id: "1",
      name: "Brad Pitt",
      age: 40,
      bio: "Actor y productor.",
      imageUrl: "assets/images/brad.jpg",
    ),
    Profile(
      id: "2",
      name: "Dakota Johnson",
      age: 34,
      bio: "Actriz y modelo.",
      imageUrl: "assets/images/dakota.jpg",
    ),
    Profile(
      id: "3",
      name: "Emma",
      age: 28,
      bio: "Fotógrafa viajera.",
      imageUrl: "assets/images/girl1.jpg",
    ),
    Profile(
      id: "4",
      name: "Sophia",
      age: 26,
      bio: "Artista digital.",
      imageUrl: "assets/images/girl2.jpg",
    ),
  ].obs;

  var matches = <Profile>[].obs;

  var messages = <Message>[].obs;

  void likeProfile(Profile profile) {
    matches.add(profile);
    profiles.remove(profile);
  }

  void dislikeProfile(Profile profile) {
    profiles.remove(profile);
  }

  void sendMessage(String profileId, String text) {
    messages.add(
      Message(
        profileId: profileId,
        text: text,
        isMe: true,
      ),
    );
  }

  List<Message> getMessagesForProfile(String profileId) {
    return messages
        .where((m) => m.profileId == profileId)
        .toList();
  }
}