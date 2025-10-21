class CurrentCustomerModel {
  CurrentCustomerModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.roles,
    required this.profilePicture,
    required this.primaryContact,
    required this.gender,
    required this.creationTime,
    required this.token,
    required this.version,
    required this.skillrat,
    required this.yardly,
    required this.eato,
    required this.sancharalakshmi,
    required this.b2BUnit,
    required this.media,
    required this.userVerificationStatus,
    required this.studentStartYear,
    required this.studentEndYear,
    required this.currentYear,
    required this.registered,
  });

  final int? id;
  final String? fullName;
  final String? email;
  final List<Role> roles;
  final String? profilePicture;
  final String? primaryContact;
  final String? gender;
  final DateTime? creationTime;
  final String? token;
  final int? version;
  final bool? skillrat;
  final bool? yardly;
  final bool? eato;
  final bool? sancharalakshmi;
  final B2BUnit? b2BUnit;
  final List<Media> media;
  final String? userVerificationStatus;
  final int? studentStartYear;
  final int? studentEndYear;
  final int? currentYear;
  final bool? registered;

  factory CurrentCustomerModel.fromJson(Map<String, dynamic> json) {
    return CurrentCustomerModel(
      id: json["id"],
      fullName: json["fullName"],
      email: json["email"],
      roles: json["roles"] == null
          ? []
          : List<Role>.from(json["roles"]!.map((x) => Role.fromJson(x))),
      profilePicture: json["profilePicture"],
      primaryContact: json["primaryContact"],
      gender: json["gender"],
      creationTime: DateTime.tryParse(json["creationTime"] ?? ""),
      token: json["token"],
      version: json["version"],
      skillrat: json["skillrat"],
      yardly: json["yardly"],
      eato: json["eato"],
      sancharalakshmi: json["sancharalakshmi"],
      b2BUnit:
          json["b2bUnit"] == null ? null : B2BUnit.fromJson(json["b2bUnit"]),
      media: json["media"] == null
          ? []
          : List<Media>.from(json["media"]!.map((x) => Media.fromJson(x))),
      userVerificationStatus: json["userVerificationStatus"],
      studentStartYear: json["studentStartYear"],
      studentEndYear: json["studentEndYear"],
      currentYear: json["currentYear"],
      registered: json["registered"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "fullName": fullName,
        "email": email,
        "roles": roles.map((x) => x.toJson()).toList(),
        "profilePicture": profilePicture,
        "primaryContact": primaryContact,
        "gender": gender,
        "creationTime": creationTime?.toIso8601String(),
        "token": token,
        "version": version,
        "skillrat": skillrat,
        "yardly": yardly,
        "eato": eato,
        "sancharalakshmi": sancharalakshmi,
        "b2bUnit": b2BUnit?.toJson(),
        "media": media.map((x) => x.toJson()).toList(),
        "userVerificationStatus": userVerificationStatus,
        "studentStartYear": studentStartYear,
        "studentEndYear": studentEndYear,
        "currentYear": currentYear,
        "registered": registered,
      };
}

class B2BUnit {
  B2BUnit({
    required this.id,
    required this.businessName,
    required this.approved,
    required this.enabled,
  });

  final int? id;
  final String? businessName;
  final bool? approved;
  final bool? enabled;

  factory B2BUnit.fromJson(Map<String, dynamic> json) {
    return B2BUnit(
      id: json["id"],
      businessName: json["businessName"],
      approved: json["approved"],
      enabled: json["enabled"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "businessName": businessName,
        "approved": approved,
        "enabled": enabled,
      };
}

class Media {
  Media({
    required this.id,
    required this.url,
    required this.name,
    required this.creationTime,
    required this.mediaType,
  });

  final int? id;
  final String? url;
  final String? name;
  final DateTime? creationTime;
  final String? mediaType;

  factory Media.fromJson(Map<String, dynamic> json) {
    return Media(
      id: json["id"],
      url: json["url"],
      name: json["name"],
      creationTime: DateTime.tryParse(json["creationTime"] ?? ""),
      mediaType: json["mediaType"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "url": url,
        "name": name,
        "creationTime": creationTime?.toIso8601String(),
        "mediaType": mediaType,
      };
}

class Role {
  Role({
    required this.name,
    required this.id,
  });

  final String? name;
  final int? id;

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      name: json["name"],
      id: json["id"],
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
      };
}
