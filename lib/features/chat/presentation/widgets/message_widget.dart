import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:voice_message_package/voice_message_package.dart';
import '../../../../core/Theme/app_color.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../../core/widgets/img_preview_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../../domain/entities/message_entity.dart';

class MessageWidget extends StatefulWidget {
  const MessageWidget({super.key, required this.messageEntity});
  final MessageEntity messageEntity;
  @override
  State<MessageWidget> createState() => _MessageWidgetState();
}

class _MessageWidgetState extends State<MessageWidget> {
  @override
  Widget build(BuildContext context) {
    bool fromMe = widget.messageEntity.fromMe();
    return Row(
      mainAxisAlignment: fromMe
          ? MainAxisAlignment.start
          : MainAxisAlignment.end,
      children: [
        if (fromMe)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 0.02.sw),
            child: CircleAvatar(
              radius: 15,
              child: Icon(Icons.person, color: context.colors.onPrimary),
            ),
          ),
        if (widget.messageEntity.type == 'text')
          Center(
            child: Column(
              crossAxisAlignment: fromMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxWidth: 0.65.sw,
                    minWidth: 0.20.sw,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: (!fromMe)
                        ? context.colors.onSurface.withOpacity(0.05)
                        : context.colors.primary,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.02.sh,
                      horizontal: 0.02.sw,
                    ),
                    child: Text(
                      widget.messageEntity.message,
                      style: context.text.titleLarge!.copyWith(
                        color: (!widget.messageEntity.fromMe())
                            ? context.colors.onSurface
                            : context.colors.onPrimary,
                      ),
                      textAlign: Provider.of<LanguageProvider>(
                        context,
                        listen: false,
                      ).appLocal.languageCode ==
                          'en'
                          ? TextAlign.end
                          : TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (widget.messageEntity.type == 'audio')
          SizedBox(
            width: Constants.isTablet ? .50.sw : null,
            child: VoiceMessageView(
              backgroundColor: !(widget.messageEntity.fromMe())
                  ? context.colors.onSurface.withOpacity(0.08)
                  : context.colors.primary,
              controller: widget.messageEntity.voiceController!,
              innerPadding: 12,
              cornerRadius: 20,
              activeSliderColor: !(widget.messageEntity.fromMe())
                  ? context.colors.primary
                  : context.colors.onPrimary,
              playIcon: Icon(
                Icons.play_arrow,
                color: (widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              pauseIcon: Icon(
                Icons.pause,
                color: (widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              refreshIcon: Icon(
                Icons.refresh,
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              stopDownloadingIcon: Icon(
                Icons.stop,
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              circlesColor: !(widget.messageEntity.fromMe())
                  ? context.colors.primary
                  : context.colors.onPrimary,
              size: (Constants.isTablet ? .10.sw : 30),
              circlesTextStyle: context.text.bodySmall!.copyWith(
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.onPrimary
                    : context.colors.primary,
              ),
              counterTextStyle: context.text.bodySmall!.copyWith(
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
              ),
            ),
          ),
        if (widget.messageEntity.type == 'image')
          Row(
            mainAxisAlignment: fromMe
                ? MainAxisAlignment.start
                : MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  navP(
                    ImagePreviewWidget(
                      imgPath: widget.messageEntity.isFile
                          ? null
                          : widget.messageEntity.message,
                      img: !widget.messageEntity.isFile
                          ? null
                          : XFile(widget.messageEntity.message),
                      showSendButton: false,
                      isTicket: false,
                    ),
                  );
                },
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: 0.40.sw,
                    maxHeight: 0.22.sh,
                  ),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: widget.messageEntity.imageProvider(),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}