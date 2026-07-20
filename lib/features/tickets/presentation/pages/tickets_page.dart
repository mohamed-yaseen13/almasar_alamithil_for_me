
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/app_lotties.dart';
import '../../../../core/widgets/empty_animation_widget.dart';
import '../../../../core/widgets/loading_animation_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/svg_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../provider/add_ticket_provider.dart';
import '../provider/tickets_provider.dart';
import '../widgets/ticket_widget.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});
  @override
  Widget build(BuildContext context) {
    TicketsProvider ticketsProvider = Provider.of(context);
    ticketsProvider.pagination();
    return Scaffold(
      extendBody: true,
      appBar: AppBar(centerTitle: true,
        title: Text(LanguageProvider.translate("ticket", "support_ticket")),
        actions: [
          InkWell(
            onTap: (){
              Provider.of<AddTicketProvider>(context,listen: false).goToAddTicketPage();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: .03.sw,),
              margin: EdgeInsets.symmetric(vertical: .01.sh,horizontal: .02.sw,),
              decoration:const BoxDecoration(
                  image: DecorationImage(image: AssetImage(AppImages.addTicket,),fit:BoxFit.contain)
              ),
              child: Row(
                children: [
                  SizedBox(width: .01.sw,),
                  Icon(Icons.add, color: Colors.white, size: .04.sw,),
                  SizedBox(width: .01.sw,),
                  Text(LanguageProvider.translate("ticket","add_ticket"),
                    style: context.text.bodySmall,),
                  SizedBox(width: 2.w,),
                ],
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ticketsProvider.refresh();
        },
        child: SizedBox(
          width: 1.sw,
          height: 1.sh,
          child: SingleChildScrollView(
            controller: ticketsProvider.controller,
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                Builder(
                  builder: (context) {
                    if (ticketsProvider.tickets == null) {
                      return LoadingAnimationWidget(
                        gif: AppLottie.loading,
                        width: .40.sw,
                        height: .10.sh,
                        topPadding: .10.sh,
                      );
                      // return LoadingAnimationWidget(gif: AppLotties.noChat, width: 100.w, height: 50.h,topPadding: 0,);
                    } else if (ticketsProvider.tickets!.isEmpty) {
                      // return EmptyAnimation(title: "ticket",gif: AppLotties.noSearch,width: 100.w,);
                      return const EmptyAnimationWidget(
                        title: "",
                        gif: AppLottie.empty,
                      );
                    }
                    return Column(
                      children: [
                        SizedBox(height: .015.sh),
                        Wrap(
                          runSpacing: .005.sh,
                          children: List.generate(
                            ticketsProvider.tickets!.length,
                            (index) => TicketWidget(
                              ticket: ticketsProvider.tickets![index],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: .03.sh),
                if (ticketsProvider.paginationStarted) const LoadingWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
