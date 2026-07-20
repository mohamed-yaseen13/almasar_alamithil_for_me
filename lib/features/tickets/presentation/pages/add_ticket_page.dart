import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/button_widget.dart';
import '../../../../core/widgets/list_text_field_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../provider/add_ticket_provider.dart';

class AddTicketPage extends StatelessWidget {
  AddTicketPage({super.key});
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    AddTicketProvider addTicketCubit =Provider.of(context);
    return 
       Scaffold(
         extendBody: true,
         appBar: AppBar(title: Text(LanguageProvider.translate("ticket","add_ticket"))),
         body: SizedBox(
           width: 1.sw,
           height: 1.sh,
           child: Form(
             key:formKey,
             child: Column(
               children: [
                 Expanded(
                   child: SingleChildScrollView(
                     child: Padding(
                       padding:  EdgeInsets.symmetric(horizontal: .06.sw,vertical: .02.sh),
                       child: ListTextFieldWidget(inputs: addTicketCubit.ticketInputs,),
                     ),
                   ),
                 ),
                 Center(child: Padding(
                   padding:  EdgeInsets.symmetric(horizontal: .06.sw,vertical: .02.sh),
                   child: ButtonWidget(onTap: (){
                     if(formKey.currentState!.validate()){
                      addTicketCubit.createTicket();
                     }
                   }, text: "start_chat"),
                 )),
                 SizedBox(height: 50.h,),
               ],
             ),
           ),
         ),
       );
  }
}
