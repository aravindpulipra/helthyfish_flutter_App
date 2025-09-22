class datas {
  String? _status;
  String? _notificationCount;
  List<Data>? _data;

  datas({String? status, String? notificationCount, List<Data>? data}) {
    if (status != null) {
      this._status = status;
    }
    if (notificationCount != null) {
      this._notificationCount = notificationCount;
    }
    if (data != null) {
      this._data = data;
    }
  }

  String? get status => _status;
  set status(String? status) => _status = status;
  String? get notificationCount => _notificationCount;
  set notificationCount(String? notificationCount) =>
      _notificationCount = notificationCount;
  List<Data>? get data => _data;
  set data(List<Data>? data) => _data = data;

  datas.fromJson(Map<String, dynamic> json) {
    _status = json['status'];
    _notificationCount = json['notification_count'];
    if (json['data'] != null) {
      _data = <Data>[];
      json['data'].forEach((v) {
        _data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this._status;
    data['notification_count'] = this._notificationCount;
    if (this._data != null) {
      data['data'] = this._data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? _id;
  String? _name;
  String? _minDescription;
  String? _description;
  String? _ingredients;
  String? _image;
  String? _time;
  String? _cals;
  String? _dateAdded;

  Data(
      {String? id,
      String? name,
      String? minDescription,
      String? description,
      String? ingredients,
      String? image,
      String? time,
      String? cals,
      String? dateAdded}) {
    if (id != null) {
      this._id = id;
    }
    if (name != null) {
      this._name = name;
    }
    if (minDescription != null) {
      this._minDescription = minDescription;
    }
    if (description != null) {
      this._description = description;
    }
    if (ingredients != null) {
      this._ingredients = ingredients;
    }
    if (image != null) {
      this._image = image;
    }
    if (time != null) {
      this._time = time;
    }
    if (cals != null) {
      this._cals = cals;
    }
    if (dateAdded != null) {
      this._dateAdded = dateAdded;
    }
  }

  String? get id => _id;
  set id(String? id) => _id = id;
  String? get name => _name;
  set name(String? name) => _name = name;
  String? get minDescription => _minDescription;
  set minDescription(String? minDescription) =>
      _minDescription = minDescription;
  String? get description => _description;
  set description(String? description) => _description = description;
  String? get ingredients => _ingredients;
  set ingredients(String? ingredients) => _ingredients = ingredients;
  String? get image => _image;
  set image(String? image) => _image = image;
  String? get time => _time;
  set time(String? time) => _time = time;
  String? get cals => _cals;
  set cals(String? cals) => _cals = cals;
  String? get dateAdded => _dateAdded;
  set dateAdded(String? dateAdded) => _dateAdded = dateAdded;

  Data.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _name = json['name'];
    _minDescription = json['min_description'];
    _description = json['description'];
    _ingredients = json['ingredients'];
    _image = json['image'];
    _time = json['time'];
    _cals = json['cals'];
    _dateAdded = json['date_added'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this._id;
    data['name'] = this._name;
    data['min_description'] = this._minDescription;
    data['description'] = this._description;
    data['ingredients'] = this._ingredients;
    data['image'] = this._image;
    data['time'] = this._time;
    data['cals'] = this._cals;
    data['date_added'] = this._dateAdded;
    return data;
  }
}
