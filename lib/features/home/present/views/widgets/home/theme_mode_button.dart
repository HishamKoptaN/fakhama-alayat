import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/theme_mode_cubit.dart';

// زر اختيار مظهر التطبيق: فاتح أو داكن أو حسب النظام.
class ThemeModeButton extends StatelessWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeModeCubit, ThemeMode>(
      builder: (BuildContext context, ThemeMode mode) {
        return PopupMenuButton<ThemeMode>(
          tooltip: 'المظهر',
          initialValue: mode,
          onSelected: (ThemeMode mode) {
            context.read<ThemeModeCubit>().select(mode);
          },
          itemBuilder: (BuildContext context) {
            return const <PopupMenuEntry<ThemeMode>>[
              PopupMenuItem<ThemeMode>(
                value: ThemeMode.light,
                child: Text('فاتح'),
              ),
              PopupMenuItem<ThemeMode>(
                value: ThemeMode.dark,
                child: Text('داكن'),
              ),
              PopupMenuItem<ThemeMode>(
                value: ThemeMode.system,
                child: Text('حسب النظام'),
              ),
            ];
          },
          icon: FaIcon(
            switch (mode) {
              ThemeMode.light => FontAwesomeIcons.sun,
              ThemeMode.dark => FontAwesomeIcons.moon,
              ThemeMode.system => FontAwesomeIcons.circleHalfStroke,
            },
          ),
        );
      },
    );
  }
}
