import 'package:chat_app/constants.dart';

class MessageModel {
  final String message;
  final String id;
  MessageModel(this.message, this.id);

  //   factory MessageModel.fromJson(Map<String, dynamic> jsonData) {
  //   return MessageModel(jsonData[kMessage]);
  // }

  factory MessageModel.fromJson(jsonData) {
    return MessageModel(jsonData[kMessage], jsonData[kId]);
  }
}
