import 'package:browser_web_project/features/settings/presentation/widget/app_icon/presentation/cubits/app_icon_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/presentation/cubits/app_icon_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';



class SelectAppIconPage extends StatefulWidget {
  const SelectAppIconPage({super.key});

  @override
  State<SelectAppIconPage> createState() => _SelectAppIconPageState();
}

class _SelectAppIconPageState extends State<SelectAppIconPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<AppIconCubit>().loadIcons());
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.appIcon)),
      body: BlocBuilder<AppIconCubit, AppIconState>(
        builder: (context, state) {
          if (state.error != null) {
            return Center(
              child: Text("${context.l10n.errorPrefix}: ${state.error}", style: const TextStyle(color: Colors.red)),
            );
          }

          return Stack(
            children: [
              GridView.builder(
                padding: EdgeInsets.all(SizeConfig.padding),
                itemCount: state.icons.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: SizeConfig.padding,
                  mainAxisSpacing: SizeConfig.padding,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final icon = state.icons[index];
                  final isSelected = icon.alias == state.currentAlias;
                  return InkWell(
                    borderRadius: BorderRadius.circular(SizeConfig.borderRadius),
                    onTap: () => context.read<AppIconCubit>().selectIcon(icon.alias),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                          width: isSelected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(SizeConfig.borderRadius),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Theme.of(context).colorScheme.primary.withOpacity(0.15),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ]
                            : null,
                      ),
                      padding: EdgeInsets.all(SizeConfig.widthPercent(3)),
                      child: Stack(
                        children: [
                          Center(
                            child: Image.asset(
                              icon.image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                            ),
                          ),
                          if (isSelected)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              if (state.isLoading)
                Container(
                  color: Colors.black26,
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }
}
