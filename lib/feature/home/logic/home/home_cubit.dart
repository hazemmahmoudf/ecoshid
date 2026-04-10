import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;

  HomeCubit(this._homeRepo) : super(const HomeState.initial());

  // -------- GET DASHBOARD --------
  Future<void> getDashboard() async {
    if (isClosed) return;

    emit(const HomeState.loading());

    final result = await _homeRepo.getDashboard();

    if (isClosed) return;

    result.when(
      success: (dashboardResponse) {
        if (isClosed) return;
        emit(HomeState.success(dashboard: dashboardResponse));
      },
      failure: (error) {
        if (isClosed) return;
        emit(
          HomeState.error(
            message: error.apiErrorModel.message ?? 'Failed to load dashboard',
          ),
        );
      },
    );
  }
}
