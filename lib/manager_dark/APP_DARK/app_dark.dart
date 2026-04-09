import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mwdical_hub/manager_dark/theme_manger/theme_manger.dart';

import '../../profile/profile.dart';
import '../setings_cubit/setings_cubit.dart';
import '../setings_states/seting_states.dart';

class APP extends StatelessWidget {
  const APP({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SetingsCubit()..getTheme(),
      child: BlocBuilder<SetingsCubit, setingstates>(
        builder: (context, State) {
          return MaterialApp(
            home: ProfileScreen(),
            theme: context.read<SetingsCubit>().isDark
                ? getAppTheme(isDarkMode: true)
                : getAppTheme(isDarkMode: false),
          );
        },
      ),
    );
  }
}
