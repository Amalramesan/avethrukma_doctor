import 'package:doctor_avetarukma/data/repository/appointment_repository.dart';
import 'package:flutter/widgets.dart';

class DashboardViewController with ChangeNotifier{
  final AppointmentRepository _repository =AppointmentRepository();
  Map<String,dynamic>? carddata;
  bool isLoading=false;
  String error="";
  //fetch card details
  Future<void>fetchCardDetails()async{
    try{
      isLoading =true;
      error='';
      notifyListeners();
      final data=await _repository.fetchCardDetails();
      carddata=data;

    }catch(e){
      error=e.toString();
      carddata=null;
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }
}