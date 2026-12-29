import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/home.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends BasePageState<HomePage, HomeBloc> {
  late final _pagingController = CommonPagingController<User>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const HomePageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const UserLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) => previous.users != current.users,
          listener: (context, state) {
            _pagingController.appendPage(
              items: state.users.data,
              page: state.users.page,
              isLastPage: state.users.isLastPage,
              isRefreshSuccess: state.users.isRefreshSuccess,
            );
          },
        ),
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) =>
              previous.loadUsersException != current.loadUsersException,
          listener: (context, state) {
            _pagingController.error = state.loadUsersException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold.themed(
      body: HomeBody(
        pagingController: _pagingController,
        onRefresh: _onRefresh,
        onUserPressed: (user) => navigator.push(AppRouteInfo.itemDetail(user)),
      ),
    );
  }

  Future<void> _onRefresh() {
    final completer = Completer<void>();
    bloc.add(HomePageRefreshed(completer: completer));

    return completer.future;
  }
}
