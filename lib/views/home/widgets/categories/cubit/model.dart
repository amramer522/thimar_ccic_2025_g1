part of 'cubit.dart';

class CategoryModel {
  late final String title, image,description;
  late final int id;
  late final Color color;

  final _colors =[
    0xffE9FAFF,
    0xffFCDFD7,
    0xffFFF1CE
  ];

  CategoryModel(Map<String, dynamic> map)
  {
    title = map['name']??"";
    image = map['media']??"";
    id = map['id']??"";
    description = map['description']??"";
    color = Color(_colors[Random().nextInt(2)]);

  }
  // CategoryModel({required this.title, required this.image, required this.color});
}

class CategoriesData {
  late final List<CategoryModel> list;
  late final List<Link> links;
  late final Meta meta;
  late final String status, msg;

  CategoriesData(Map<String, dynamic> map) {


    list = List.from((map['data']??[]).map(
          (e) => CategoryModel(e),
    ));

    msg = map['msg']??"";
    status = map['status']??"";
    links = List.from(map['data']).map((e)=>Link(e)).toList();
    meta = Meta(map['meta']??{});
  }
}

class Link {
  late final String first, last, prev, next;

  Link(Map<String, dynamic> map) {
    first = map['first'] ?? "";
    last = map['last'] ?? "";
    prev = map['prev'] ?? "";
    next = map['next'] ?? "";
  }
}

class Meta {
  late final int currentPage, from, lastPage, perPage, to, total;
  late final String path;
  late final List<PageLink> links;

  Meta(Map<String, dynamic> map) {
    currentPage = map['current_page'] ?? 0;
    from = map['from'] ?? 0;
    lastPage = map['last_page'] ?? 0;
    perPage = map['per_page'] ?? 0;
    to = map['to'] ?? 0;
    total = map['total'] ?? 0;
    path = map['path'] ?? "";
    links = List.from(map['links']).map((e)=>PageLink(e)).toList();
  }
}

class PageLink {
  late final String url, label;
  late final bool isActive;

  PageLink(Map<String, dynamic> map) {
    url = map['url'] ?? "";
    label = map['label'] ?? "";
    isActive = map['active'] ?? false;
  }
}
