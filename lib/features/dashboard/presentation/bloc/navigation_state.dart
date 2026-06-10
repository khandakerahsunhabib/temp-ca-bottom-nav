part of 'navigation_bloc.dart';

enum NavigationTab { home, cart, categories, chat, settings }

class NavigationState extends Equatable {
  final NavigationTab currentTab;
  final int index;

  const NavigationState({
    required this.currentTab,
    required this.index,
  });

  factory NavigationState.initial() {
    return const NavigationState(
      currentTab: NavigationTab.home,
      index: 0,
    );
  }

  NavigationState copyWith({
    NavigationTab? currentTab,
    int? index,
  }) {
    return NavigationState(
      currentTab: currentTab ?? this.currentTab,
      index: index ?? this.index,
    );
  }

  @override
  List<Object> get props => [currentTab, index];
}
