import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_home_sections_usecase.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeSectionsUseCase getHomeSectionsUseCase;

  HomeCubit({required this.getHomeSectionsUseCase})
    : super(const HomeInitial());

  Future<void> loadHomeSections() async {
    emit(const HomeLoading());

    final result = await getHomeSectionsUseCase(NoParams());

    result.fold(
      (failure) =>
          emit(HomeError(failure.message ?? 'Failed to load sections')),
      (sections) => emit(HomeLoaded(sections)),
    );
  }

  void refresh() {
    loadHomeSections();
  }
}
