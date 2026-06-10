import '../../../../core/shared/shared.dart';

part 'navigation_event.dart';
part 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(NavigationState.initial()) {
    on<TabChanged>((event, emit) {
      emit(state.copyWith(
        currentTab: event.tab,
        index: event.tab.index,
      ));
    });
  }
}
