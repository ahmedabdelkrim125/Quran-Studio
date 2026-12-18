import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/routing/app_routes.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_loader.dart';
import 'package:quran_clear/core/widgets/app_screen_scaffold.dart';

import '../logic/library_cubit.dart';
import '../logic/library_state.dart';
import 'widgets/library_delete_dialog.dart';
import 'widgets/library_empty_view.dart';
import 'widgets/library_item_card.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LibraryCubit>().load();
  }

  Future<void> _openItem(BuildContext context, int index) async {
    final cubit = context.read<LibraryCubit>();
    await cubit.stopPlayback();
    if (!context.mounted) return;
    final item = cubit.state.items[index];
    await Navigator.of(context).pushNamed(AppRoutes.enhancement, arguments: item);
    if (context.mounted) {
      await cubit.load();
    }
  }

  Future<void> _confirmDelete(BuildContext context, int index) async {
    final cubit = context.read<LibraryCubit>();
    final confirmed = await LibraryDeleteDialog.confirm(context);
    if (!confirmed || !context.mounted) return;
    await cubit.deleteItem(cubit.state.items[index]);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return AppScreenScaffold(
      title: strings.libraryTitle,
      child: BlocBuilder<LibraryCubit, LibraryState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const AppLoader();
          }
          if (state.items.isEmpty) {
            return const LibraryEmptyView();
          }
          return ListView.separated(
            itemCount: state.items.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final item = state.items[index];
              final isPlaying = state.playingId == item.id && state.isPlaying;
              return LibraryItemCard(
                item: item,
                isPlaying: isPlaying,
                onTap: () => _openItem(context, index),
                onPlayTap: () => context.read<LibraryCubit>().togglePlay(item),
                onDeleteTap: () => _confirmDelete(context, index),
              );
            },
          );
        },
      ),
    );
  }
}
