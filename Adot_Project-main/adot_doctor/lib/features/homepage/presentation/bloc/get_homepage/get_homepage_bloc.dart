import 'package:adot_doctor/features/homepage/domain/entities/homepage_entity.dart';
import 'package:adot_doctor/features/homepage/domain/usecases/get_homepage_info_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_homepage_event.dart';
part 'get_homepage_state.dart';

class GetHomepageBloc extends Bloc<GetHomepageEvent, GetHomepageState> {
  GetHomepageInfoUsecase getHomePageInfo;

  GetHomepageBloc(this.getHomePageInfo) : super(GetHomepageInitial()) {
    on<GetHomepageLoadEvent>(_getHomePageInfo);
  }

  void _getHomePageInfo(
      GetHomepageLoadEvent event, Emitter<GetHomepageState> emit) async {
    emit(GetHomepageLoading());
    final result = await getHomePageInfo(HomePageParams());
    result.fold((l) => emit(GetHomepageError('l.message')), // ! WARN
        (r) => emit(GetHomepageLoaded(r)));
  }
}
