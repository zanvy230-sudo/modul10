import 'dart:convert';

class PostModel {
  int? statusCode;
  int? id;
  String? title;
  String? content;
  String? slug;
  int? status;

  PostModel({
    this.statusCode,
    this.id,
    this.title,
    this.content,
    this.slug,
    this.status,
  });

  factory PostModel.fromJson(Map<String, dynamic> jsonData) {
    return PostModel(
      statusCode: jsonData['status_code'],
      id: jsonData['id'],
      title: jsonData['title'],
      content: jsonData['content'],
      slug: jsonData['slug'],
      status: jsonData['status'],
    );
  }
}

class PostListModel {
  int? status;
  List<PostModel>? items;

  PostListModel({this.status, this.items});

  factory PostListModel.fromJson(Map<String, dynamic> jsonData) {
    var list = jsonData['items'] as List;
    List<PostModel> dataList = list.map((i) => PostModel.fromJson(i)).toList();
    return PostListModel(status: jsonData['status'], items: dataList);
  }
}
