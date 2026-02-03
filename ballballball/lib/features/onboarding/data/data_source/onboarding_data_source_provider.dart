import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'onboarding_data_source.dart';
import 'onboarding_data_source_impl.dart';

part 'onboarding_data_source_provider.g.dart';

/// 온보딩 DataSource Provider
@Riverpod(keepAlive: true)
OnboardingDataSource onboardingDataSource(OnboardingDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return OnboardingDataSourceImpl(dio);
}
