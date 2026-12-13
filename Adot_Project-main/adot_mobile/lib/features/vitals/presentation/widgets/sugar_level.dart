import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/sugar_level_bloc/sugar_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/sugar_modal.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class SugarLevel extends StatefulWidget {
  const SugarLevel({super.key});

  @override
  State<SugarLevel> createState() => _SugarLevelState();
}

class _SugarLevelState extends State<SugarLevel> {
  Future<dynamic> bottomModal(BuildContext context,
      {SugarLevelEntity? sugarLevelEntity}) {
    return showModalBottomSheet(
        isScrollControlled: true,
        showDragHandle: true,
        enableDrag: true,
        context: context,
        builder: (context) {
          return SugarModal(
            entity: sugarLevelEntity,
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return BlocBuilder<GetAllSugarLevelListBloc, GetAllSugarLevelListState>(
      builder: (context, state) {
        if (state is GetAllSugarLevelListSuccessState) {
          List<SugarLevelEntity> resultList = state.slList.reversed.toList();
          if (resultList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      height: 200,
                      width: 200,
                      child: Opacity(
                          opacity: 0.5,
                          child: Image.asset(AppImages.emptyList))),
                  Text(
                    "noData".tr(),
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      color: ThemeColors.waterMarkColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              reverse: true,
              itemCount: resultList.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Slidable(
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            flex: 1,
                            onPressed: (context) {
                              bottomModal(context,
                                  sugarLevelEntity: resultList[index]);
                            },
                            backgroundColor:
                                const Color.fromRGBO(255, 174, 99, 100),
                            foregroundColor: Colors.white,
                            icon: Icons.edit,
                            label: 'edit'.tr(),
                          ),
                          SlidableAction(
                            onPressed: (context) {
                              state.slList.remove(resultList[index]);
                              context.read<SugarBlocBloc>().add(
                                  DeleteSugarLevelEvent(
                                      id: resultList[index].id!));
                              setState(() {});
                            },
                            backgroundColor:
                                const Color.fromRGBO(255, 55, 55, 100),
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            label: 'delete'.tr(),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.06, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 40,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppImages.sugarLogo,
                                    height: 30,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              '${resultList[index].value.toString()} ',
                                          style: GoogleFonts.inter(
                                            fontSize: 19,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        TextSpan(
                                          text: resultList[index].unit,
                                          style: GoogleFonts.inter(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              DateFormat.yMMMd()
                                  .format(resultList[index].createdAt),
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black26),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: const Divider(
                        thickness: 0.1,
                        color: Colors.black38,
                      ),
                    ),
                  ],
                );
              });
        } else {
          return Text('noData'.tr());
        }
      },
    );
  }
}
