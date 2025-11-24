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

  String _getLocalizedIconTitle(BuildContext context, String englishTitle) {
    switch (englishTitle) {
      case 'Default':
        return context.l10n.iconDefault;
      case 'Grey':
        return context.l10n.iconGrey;
      case 'Blue':
        return context.l10n.iconBlue;
      case 'Green':
        return context.l10n.iconGreen;
      case 'GreenBlue':
        return context.l10n.iconGreenBlue;
      case 'PinkPurple':
        return context.l10n.iconPinkPurple;
      case 'Red-Orange':
        return context.l10n.iconRedOrange;
      case 'YellowGreen':
        return context.l10n.iconYellowGreen;
      case 'YellowWhite':
        return context.l10n.iconYellowWhite;
      default:
        return englishTitle; // fallback to original
    }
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
                padding: EdgeInsets.all(SizeConfig.padding * 0.75), // 12
                itemCount: state.icons.length,
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: SizeConfig.padding * 0.75, // 12
                  mainAxisSpacing: SizeConfig.padding * 0.75, // 12
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final icon = state.icons[index];
                  final isSelected = icon.alias == state.currentAlias;
                  return InkWell(
                    borderRadius: BorderRadius.circular(SizeConfig.borderRadius), // 12
                    onTap: () =>
                        context.read<AppIconCubit>().selectIcon(icon.alias),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context)
                                  .colorScheme
                                  .outlineVariant,
                          width: isSelected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(SizeConfig.borderRadius), // 12
                      ),
                      padding: EdgeInsets.all(SizeConfig.widthPercent(2)), // 8
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.asset(
                              icon.image,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.broken_image),
                            ),
                          ),
                          SizedBox(height: SizeConfig.widthPercent(1.5)), // 6
                          Text(
                            _getLocalizedIconTitle(context, icon.title),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: SizeConfig.fontSize('caption'), // 12
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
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
