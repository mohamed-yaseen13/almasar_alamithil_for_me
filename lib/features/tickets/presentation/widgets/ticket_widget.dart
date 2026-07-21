import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../../core/helper_function/convert.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../../domain/entities/ticket_entity.dart';
import '../provider/ticket_message_provider.dart';

class TicketWidget extends StatelessWidget {
  const TicketWidget({super.key, required this.ticket});
  final TicketEntity ticket;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Provider.of<TicketMessageProvider>(
          context,
          listen: false,
        ).goToMessagePage(id: ticket.id);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: .015.sh, horizontal: .04.sw),
        margin: EdgeInsets.symmetric(vertical: .008.sh, horizontal: .06.sw),
        decoration: BoxDecoration(
          color: context.colors.onSurface.withAlpha(13),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LanguageProvider.translate(
                      "ticket",
                      "ticket_number",
                    ).replaceFirst("*id*", "${ticket.id}"),
                    maxLines: 1,
                    style: context.text.bodySmall!,
                  ),
                  SizedBox(height: .005.sh),
                  Text(
                    LanguageProvider.translate(
                      "ticket",
                      "ticket_category",
                    ).replaceFirst("*cat*", ticket.ticketCategory?.name ?? ""),
                    maxLines: 1,
                    style: context.text.bodySmall!.copyWith(
                      color: context.colors.onSecondary,
                    ),
                  ),
                  SizedBox(height: .005.sh),
                  Text(
                    LanguageProvider.translate(
                      "ticket",
                      "ticket_date",
                    ).replaceFirst(
                      "*date*",
                      convertDateTimeToStringDMY(ticket.createdAt),
                    ),
                    maxLines: 1,
                    style: context.text.bodySmall!.copyWith(
                      color: context.colors.onSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: .03.sw,
                    vertical: .01.sh,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(
                      0xffFF5F00,
                    ).withAlpha((0.39 * 255).round()),
                  ),
                  child: Text(
                    LanguageProvider.translate("ticket", ticket.status),
                    maxLines: 1,
                    style: context.text.bodySmall!.copyWith().copyWith(
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
