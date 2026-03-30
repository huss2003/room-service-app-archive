class TicketModel {
  int? requestId;
  String? requestNumber;
  int? roomId;
  String? roomNumber;
  int? serviceId;
  String? serviceName;
  String? serviceDate;
  String? serviceTime;
  String? serviceStartTime;
  String? comment;
  String? adminComment;
  String? statusName;
  int? statusId;
  String? createdOn;
  String? requestAssignedTo;
  String? visitorName;

  TicketModel({
    this.requestId,
    this.requestNumber,
    this.roomId,
    this.roomNumber,
    this.serviceId,
    this.serviceName,
    this.serviceDate,
    this.serviceTime,
    this.serviceStartTime,
    this.comment,
    this.adminComment,
    this.statusName,
    this.statusId,
    this.createdOn,
    this.requestAssignedTo,
    this.visitorName,
  });

  TicketModel.fromJson(Map<String, dynamic> json) {
    requestId = json['requestid'];
    requestNumber = json['requestnumber'];
    roomId = json['roomid'];
    roomNumber = json['roomnumber'];
    serviceId = json['serviceid'];
    serviceName = json['servicename'];
    serviceDate = json['servicedate'];
    serviceTime = json['servicetime'];
    serviceStartTime = json['servicestarttime'];
    comment = json['comment'];
    adminComment = json['admincomment'];
    statusName = json['statusname'];
    statusId = json['statusid'];
    createdOn = json['createdon'];
    requestAssignedTo = json['requestassignedto'];
    visitorName = json['visitorname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['requestid'] = requestId;
    data['requestnumber'] = requestNumber;
    data['roomid'] = roomId;
    data['roomnumber'] = roomNumber;
    data['serviceid'] = serviceId;
    data['servicename'] = serviceName;
    data['servicedate'] = serviceDate;
    data['servicetime'] = serviceTime;
    data['servicestarttime'] = serviceStartTime;
    data['comment'] = comment;
    data['admincomment'] = adminComment;
    data['statusname'] = statusName;
    data['statusid'] = statusId;
    data['createdon'] = createdOn;
    data['requestassignedto'] = requestAssignedTo;
    data['visitorname'] = visitorName;
    return data;
  }
}
