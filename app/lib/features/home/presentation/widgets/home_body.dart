import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/home.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({
    required this.pagingController,
    required this.onRefresh,
    required this.onUserPressed,
    super.key,
  });

  final CommonPagingController<User> pagingController;
  final RefreshCallback onRefresh;
  final ValueChanged<User> onUserPressed;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
              previous.users != current.users ||
              previous.isShimmerLoading != current.isShimmerLoading,
          builder: (context, state) => RefreshIndicator(
            onRefresh: onRefresh,
            child: state.isShimmerLoading && state.users.data.isEmpty
                ? const HomeListLoader()
                : CommonPagedListView<User>(
                    pagingController: pagingController,
                    itemBuilder: (context, user, index) => HomeUserTile(
                      user: user,
                      isLoading: state.isShimmerLoading,
                      onPressed: () => onUserPressed(user),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
