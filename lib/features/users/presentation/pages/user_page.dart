import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/shimmer_loading_widget.dart';
import '../bloc/user_cubit.dart';
import '../bloc/user_state.dart';
import '../widgets/user_card.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Inject Cubit via GetIt, langsung fetch saat dibuat
      create: (_) => sl<UserCubit>()..fetchUsers(),
      child: const _UserView(),
    );
  }
}

class _UserView extends StatelessWidget {
  const _UserView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '👥 Daftar User',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // Tombol refresh
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh dari API',
            onPressed: () => context.read<UserCubit>().refreshUsers(),
          ),
        ],
      ),
      body: BlocConsumer<UserCubit, UserState>(
        // listener: untuk side-effect (snackbar, dialog, dll)
        listener: (context, state) {
          if (state is UserError) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red.shade700,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  action: SnackBarAction(
                    label: 'Coba Lagi',
                    textColor: Colors.white,
                    onPressed: () => context.read<UserCubit>().fetchUsers(),
                  ),
                ),
              );
          }
        },
        // builder: untuk membangun UI berdasarkan state
        builder: (context, state) {
          if (state is UserInitial) {
            return const SizedBox.shrink();
          }

          if (state is UserLoading) {
            return const ShimmerListLoading(itemCount: 6);
          }

          if (state is UserError) {
            return AppErrorWidget(
              message: state.message,
              onRetry: () => context.read<UserCubit>().fetchUsers(),
            );
          }

          if (state is UserLoaded) {
            if (state.users.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('Tidak ada data user'),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () => context.read<UserCubit>().refreshUsers(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.users.length,
                itemBuilder: (_, index) {
                  return UserCard(user: state.users[index]);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
