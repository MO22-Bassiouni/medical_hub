import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mwdical_hub/manager_dark/setings_cubit/setings_cubit.dart';
import 'package:mwdical_hub/manager_dark/setings_states/seting_states.dart';

class LightDarkMode extends StatelessWidget {
  const LightDarkMode({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {

        var cubit = context.read<SetingsCubit>();

        return IconButton(
          onPressed: () {

            cubit.changeThene(
              newvalue: !cubit.isDark,
            );
          },

          icon: cubit.isDark
              ? const Icon(Icons.light_mode, size: 40, color: Colors.yellow)
              : const Icon(Icons.dark_mode, size: 40, color: Colors.indigo),
        );
      },
    );
  }
}