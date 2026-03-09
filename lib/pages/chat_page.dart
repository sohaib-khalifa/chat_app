import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message_model.dart';
import 'package:chat_app/widgets/chat_buble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});
  static final String id = 'ChatPage';
  // FirebaseFirestore firestore = FirebaseFirestore.instance;
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );
  final ScrollController _controller = ScrollController();
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    String email = ModalRoute.of(context)!.settings.arguments as String;
    // return FutureBuilder<DocumentSnapshot>(
    // future: messages.doc('LS13ewlI7Sihp6zRw0Fs').get(),
    //===================================================
    // return FutureBuilder<QuerySnapshot>(
    //   future: messages.get(),
    return StreamBuilder<QuerySnapshot>(
      // stream: messages.snapshots(),
      stream: messages.orderBy(kCreatedAt, descending: true).snapshots(),

      builder: (context, snapshot) {
        // print(snapshot.data);
        // print(snapshot.data!['message']);

        if (snapshot.hasData) {
          // print(snapshot.data!.docs[0]['message']); // result  ===> Hello, I am a new user
          List<MessageModel> messageList = [];
          for (var i = 0; i < snapshot.data!.docs.length; i++) {
            messageList.add(
              MessageModel.fromJson(snapshot.data!.docs[i]),
            ); // List<QueryDocumentSnapshot<Object?>
          }

          return Scaffold(
            appBar: AppBar(
              backgroundColor: kPrimaryColor,
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kLogo, height: 50),
                  Text('Chat', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: _controller,
                    itemCount: messageList.length,
                    itemBuilder: (context, index) {
                      return messageList[index].id == email
                          ? ChatBuble(message: messageList[index])
                          : ChatBubleForFriend(message: messageList[index]);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: controller,
                    onSubmitted: (data) {
                      messages.add({
                        kMessage: data,
                        kCreatedAt: DateTime.now(),
                        kId: email,
                      });
                      controller.clear();
                      // _controller.jumpTo(_controller.position.maxScrollExtent);
                      _controller.animateTo(
                        // _controller.position.maxScrollExtent,
                        0,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeIn,
                      );
                    },
                    decoration: InputDecoration(
                      hintText: 'Send Message',
                      suffixIcon: Icon(Icons.send, color: kPrimaryColor),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: kPrimaryColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          // return Text('Loading...');
          return const Center(
            child: CircularProgressIndicator(color: kPrimaryColor),
          );
        }
      },
    );
  }
}
