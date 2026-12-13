import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/shimmers/references_shimmer.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_references/get_references_bloc.dart';
import 'package:adot_doctor/features/tools/presentation/pages/reference_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ReferencesPage extends StatefulWidget {
  const ReferencesPage({super.key});

  @override
  State<ReferencesPage> createState() => _ReferencesPageState();
}

class _ReferencesPageState extends State<ReferencesPage> {
  @override
  void initState() {
    super.initState();
    context.read<GetReferencesBloc>().add(GetReferencesBlocEvent());
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<GetReferencesBloc>().add(GetReferencesBlocEvent());
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Reading Materials',
            style: GoogleFonts.inter(fontSize: 20),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: BlocBuilder<GetReferencesBloc, GetReferencesState>(
            builder: (context, state) {
              if (state is GetReferencesLoaded) {
                return Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, right: 20.0, bottom: 20),
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.references.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ReferencePage(
                                      url: state.references[index].document))),
                          contentPadding: const EdgeInsets.all(10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          tileColor: const Color(0xFFF9FAFB),
                          title: Text(state.references[index].title,
                              style: GoogleFonts.inter(
                                  color: ThemeColors.coolGray700,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              Text(state.references[index].description,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: GoogleFonts.inter(
                                      color: ThemeColors.coolGray600,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400)),
                              const SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                          leading: Container(
                            width: 70,
                            height: 70,
                            child: Image.network(
                                state.references[index].thumbnailImage),
                          ),
                        ),
                      ),
                    ));
              } else if (state is GetReferencesLoading) {
                return ReferencesShimmer();
              }
              if (state is GetReferencesError) {
                return LoadingError(
                    txt: state.errorMessage, height: 300, width: 200);
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
