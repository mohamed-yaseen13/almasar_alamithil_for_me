import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'package:social_media_recorder/screen/social_media_recorder.dart';

import '../../../../core/Theme/app_theme.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/helper_function/convert.dart';
import '../../../../core/helper_function/helper_function.dart';
import '../../../../core/helper_function/image.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../../core/widgets/img_preview_widget.dart';
import '../../../../core/widgets/text_field_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../provider/ticket_message_provider.dart';

class TicketSendMessageWidget extends StatefulWidget {
  const TicketSendMessageWidget({super.key});

  @override
  State<TicketSendMessageWidget> createState() => _TicketSendMessageWidgetState();
}

class _TicketSendMessageWidgetState extends State<TicketSendMessageWidget> {
  bool startVoice = false;
  bool emptyText = false;
  final GlobalKey btnKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    TicketMessageProvider ticketMessageProvider = Provider.of(context, listen: false);
    emptyText = ticketMessageProvider.controller.text.isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    TicketMessageProvider ticketMessageProvider = Provider.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: context.colors.primary.withOpacity(0.8),
        ),
        padding: EdgeInsets.only(top: .008.sh, bottom: .03.sh),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // if (emptyText)
            //   Material(
            //     elevation: 0,
            //     color: Colors.transparent,
            //     child: SocialMediaRecorder(
            //       sendRequestFunction: (soundFile, time) async {
            //         await delay(200);
            //         ticketMessageProvider.addMessage(
            //             file: soundFile, type: 'audio', sec: convertToSeconds(time));
            //       },
            //       startRecording: () {
            //         startVoice = true;
            //         setState(() {});
            //       },
            //       stopRecording: (a) {
            //         startVoice = false;
            //         setState(() {});
            //       },
            //       recordIconWhenLockBackGroundColor: Colors.transparent,
            //       recordIconWhenLockedRecord: Icon(
            //         Icons.send,
            //         textDirection: LanguageProvider.isAr() ? TextDirection.ltr : TextDirection.ltr,
            //         size: Constants.isTablet ? 40 : 18,
            //         color: context.colors.onPrimary,
            //       ),
            //
            //       slideToCancelTextStyle: context.text.bodyMedium!.copyWith(color: context.colors.onPrimary),
            //       cancelTextStyle: context.text.bodyMedium!.copyWith(color: context.colors.onPrimary),
            //       counterTextStyle: context.text.bodyMedium!.copyWith(color: context.colors.onPrimary),
            //       recordIconBackGroundColor: Colors.transparent,
            //       fullRecordPackageHeight: .06.sh,
            //       counterBackGroundColor: Colors.transparent,
            //       cancelText: LanguageProvider.translate('buttons', 'cancel'),
            //       slideToCancelText: LanguageProvider.translate('global', 'slide_to_cancel'),
            //       cancelTextBackGroundColor: Colors.transparent,
            //       recordIcon: Icon(Icons.mic, color: context.colors.onPrimary, size: Constants.isTablet ? 40 : 30),
            //       backGroundColor: Colors.transparent,
            //     ),
            //   ),
            if (!emptyText)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: .02.sw),
                child: InkWell(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    ticketMessageProvider.addMessage(type: 'text');
                    setState(() {
                      emptyText = true;
                    });
                  },
                  child: Padding(
                    padding: EdgeInsets.only(bottom: .015.sh),
                    child: Icon(
                      Icons.send,
                      color: context.colors.onPrimary,
                      size: Constants.isTablet ? 40 : 30,
                      textDirection: LanguageProvider.isAr() ? TextDirection.ltr : TextDirection.ltr,
                    ),
                  ),
                ),
              ),
            if (!startVoice)
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: .02.sw,),
                    InkWell(
                      key: btnKey,
                      onTap: () async {
                        final XFile? image = await chooseMedia<XFile?>();
                        if (image != null) {
                          navP(ImagePreviewWidget(img: image, showSendButton: true, isTicket: true));
                        }
                      },
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 1.5.h),
                        child: Icon(Icons.image, color: context.colors.onPrimary, size: Constants.isTablet ? 40 : 30),
                      ),
                    ),
                    SizedBox(width: .02.sw),
                    Expanded(
                      child: TextFieldWidget(
                        controller: ticketMessageProvider.controller,
                        maxLines: 3,
                        minLines: 1,
                        counter: "",
                        onChange: (val) {
                          ticketMessageProvider.rebuild();
                          if (val.isEmpty && !emptyText) {
                            setState(() => emptyText = true);
                          }
                          if (val.isNotEmpty && emptyText) {
                            setState(() => emptyText = false);
                          }
                        },
                        style: context.text.bodyMedium!.copyWith(color: context.colors.onSurface),
                        contentPadding: EdgeInsets.symmetric(vertical: .007.sh, horizontal: .03.sw),
                        color: context.colors.surface,
                        borderRadius: 15,
                        borderColor: Colors.transparent,
                      ),
                    ),
                    SizedBox(width: .02.sw),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}