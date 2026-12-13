import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    double rating = 3;
    TextEditingController feedbackController = TextEditingController();
    return BlocListener<FeedbackBloc, FeedbackState>(
      listener: (context, state) {
        if (state is FeedbackSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: ThemeColors.primary,
            content: Text('feedback_success'.tr()),
          ));
        }
        if (state is FeedbackError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: ThemeColors.primary,
            content: Text('feedback_error'.tr()),
          ));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: Text('feedback_header'.tr()),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              context.pop();
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  'feedback_message'.tr(),
                  style: GoogleFonts.inter(
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.justify,
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'satisfaction_question'.tr(),
                  textAlign: TextAlign.justify,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                RatingBar.builder(
                  initialRating: 3,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                  itemBuilder: (context, _) => Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {
                    rating = rating;
                  },
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  "suggestions_question".tr(),
                  style: GoogleFonts.inter(
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.justify,
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  controller: feedbackController,
                  keyboardType: TextInputType.multiline,
                  maxLines: 6,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'enter_feedback_prompt'.tr(),
                    hintStyle: GoogleFonts.inter(
                      fontSize: 16,
                    ),
                  ),
                ),
                SizedBox(
                  height: 50,
                ),
                MaterialButton(
                  onPressed: () {
                    context.read<FeedbackBloc>().add(AddFeedbackEvent(
                        FeedbackParam(
                            feedback: feedbackController.text,
                            rating: rating)));
                  },
                  child: BlocBuilder<FeedbackBloc, FeedbackState>(
                    builder: (context, state) {
                      if (state is FeedbackLoading) {
                        return CircularProgressIndicator(
                          color: Colors.white,
                        );
                      }
                      return Text('submit'.tr(),
                          style: GoogleFonts.inter(
                            fontSize: 16,
                          ));
                    },
                  ),
                  color: ThemeColors.primary,
                  textColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                  minWidth: double.infinity,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
