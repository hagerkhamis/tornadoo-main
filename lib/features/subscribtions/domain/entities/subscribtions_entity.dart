import 'package:equatable/equatable.dart';

class SubscribtionsEntity extends Equatable {
  final dynamic typeId;
  final dynamic title;
  final dynamic numDays;
  final dynamic stopped;
  final dynamic stoppedDaysNum;
  final dynamic price;
  final dynamic approved;
  final dynamic student;
  final dynamic specialOffer;
  final dynamic relatedToHesas;
  final dynamic hesasNumsDaysNum;
  final dynamic branchIdFk;
  final dynamic active;
  final dynamic details;
  final dynamic specialToStd;
  final dynamic subsImage;
  final dynamic image;
  final dynamic haletEshtrak;
  final dynamic imagePath;
  final dynamic spa;
  final dynamic spaDaysNum;
  final dynamic target;
  final dynamic invitationsCount;
  final dynamic inbodyCount;
  final dynamic appDisplay;
  final dynamic appNotify;
  final dynamic endNotify;
  final dynamic points;
  final dynamic expireNumDays;
  final dynamic priceBar;
  final dynamic priceTanta;

  const SubscribtionsEntity(
      {this.typeId,
      this.title,
      this.numDays,
      this.stopped,
      this.stoppedDaysNum,
      this.price,
      this.approved,
      this.student,
      this.specialOffer,
      this.relatedToHesas,
      this.hesasNumsDaysNum,
      this.branchIdFk,
      this.active,
      this.details,
      this.specialToStd,
      this.subsImage,
      this.image,
      this.haletEshtrak,
      this.imagePath,
      this.spa,
      this.spaDaysNum,
      this.target,
      this.invitationsCount,
      this.inbodyCount,
      this.appDisplay,
      this.appNotify,
      this.endNotify,
      this.points,
      this.expireNumDays,
      this.priceBar,
      this.priceTanta});

  @override
  List<Object?> get props => [
        typeId,
        title,
        numDays,
        stopped,
        stoppedDaysNum,
        price,
        approved,
        student,
        specialOffer,
        relatedToHesas,
        hesasNumsDaysNum,
        branchIdFk,
        active,
        details,
        specialToStd,
        subsImage,
        image,
        haletEshtrak,
        imagePath,
        spa,
        spaDaysNum,
        target,
        invitationsCount,
        inbodyCount,
        appDisplay,
        appNotify,
        endNotify,
        points,
        expireNumDays,
        priceBar,
        priceTanta
      ];
}
