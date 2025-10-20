import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/app_icon_cubit.dart';
import '../cubits/app_icon_state.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

class SelectAppIcon extends StatefulWidget {
  const SelectAppIcon({super.key});

  @override
  State<SelectAppIcon> createState() => _SelectAppIconState();
}

class _SelectAppIconState extends State<SelectAppIcon> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<AppIconCubit>().loadAppIcons());
  }

  @override
  Widget build(BuildContext context) {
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
                padding: const EdgeInsets.all(12),
                itemCount: state.icons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final icon = state.icons[index];
                  final isSelected = icon.alias == state.currentAlias;
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => context.read<AppIconCubit>().changeIcon(icon.alias),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                          width: isSelected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          Expanded(child: Image.asset(icon.image, errorBuilder: (_, __, ___) {
                            return const Icon(Icons.broken_image);
                          })),
                          const SizedBox(height: 6),
                          Text(
                            icon.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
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