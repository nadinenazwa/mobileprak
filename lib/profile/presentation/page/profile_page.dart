import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttermobilecoba/core/widgets/common_widgets.dart';
import 'package:fluttermobilecoba/features/profile/presentation/providers/profile_provider.dart';
import 'package:fluttermobilecoba/features/profile/presentation/widgets/profile_widget.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        elevation: 0,
      ),
      body: profileState.when(
        loading: () => const LoadingWidget(),
        error: (error, stack) => CustomErrorWidget(
          message: 'Gagal memuat profil: ${error.toString()}',
          onRetry: () => ref.read(profileNotifierProvider.notifier).loadProfile(),
        ),
        data: (profile) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                ProfileHeader(profile: profile),
                const SizedBox(height: 32),
                ProfileInfoItem(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: profile.email,
                ),
                ProfileInfoItem(
                  icon: Icons.school_outlined,
                  label: 'Jurusan',
                  value: profile.jurusan,
                ),
                const ProfileInfoItem(
                  icon: Icons.location_on_outlined,
                  label: 'Alamat',
                  value: 'Semarang, Indonesia',
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Edit Profil'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
