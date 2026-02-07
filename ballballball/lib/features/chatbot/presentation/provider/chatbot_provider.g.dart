// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chatbot_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chatbotNotifierHash() => r'99e9175b51934edaa22651cbb16b30fc04024345';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ChatbotNotifier
    extends BuildlessAutoDisposeNotifier<ChatbotState> {
  late final ChatbotMode mode;

  ChatbotState build(
    ChatbotMode mode,
  );
}

/// 챗봇 Notifier (모드별로 분리)
///
/// Copied from [ChatbotNotifier].
@ProviderFor(ChatbotNotifier)
const chatbotNotifierProvider = ChatbotNotifierFamily();

/// 챗봇 Notifier (모드별로 분리)
///
/// Copied from [ChatbotNotifier].
class ChatbotNotifierFamily extends Family<ChatbotState> {
  /// 챗봇 Notifier (모드별로 분리)
  ///
  /// Copied from [ChatbotNotifier].
  const ChatbotNotifierFamily();

  /// 챗봇 Notifier (모드별로 분리)
  ///
  /// Copied from [ChatbotNotifier].
  ChatbotNotifierProvider call(
    ChatbotMode mode,
  ) {
    return ChatbotNotifierProvider(
      mode,
    );
  }

  @override
  ChatbotNotifierProvider getProviderOverride(
    covariant ChatbotNotifierProvider provider,
  ) {
    return call(
      provider.mode,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'chatbotNotifierProvider';
}

/// 챗봇 Notifier (모드별로 분리)
///
/// Copied from [ChatbotNotifier].
class ChatbotNotifierProvider
    extends AutoDisposeNotifierProviderImpl<ChatbotNotifier, ChatbotState> {
  /// 챗봇 Notifier (모드별로 분리)
  ///
  /// Copied from [ChatbotNotifier].
  ChatbotNotifierProvider(
    ChatbotMode mode,
  ) : this._internal(
          () => ChatbotNotifier()..mode = mode,
          from: chatbotNotifierProvider,
          name: r'chatbotNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$chatbotNotifierHash,
          dependencies: ChatbotNotifierFamily._dependencies,
          allTransitiveDependencies:
              ChatbotNotifierFamily._allTransitiveDependencies,
          mode: mode,
        );

  ChatbotNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.mode,
  }) : super.internal();

  final ChatbotMode mode;

  @override
  ChatbotState runNotifierBuild(
    covariant ChatbotNotifier notifier,
  ) {
    return notifier.build(
      mode,
    );
  }

  @override
  Override overrideWith(ChatbotNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChatbotNotifierProvider._internal(
        () => create()..mode = mode,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        mode: mode,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ChatbotNotifier, ChatbotState>
      createElement() {
    return _ChatbotNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatbotNotifierProvider && other.mode == mode;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, mode.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ChatbotNotifierRef on AutoDisposeNotifierProviderRef<ChatbotState> {
  /// The parameter `mode` of this provider.
  ChatbotMode get mode;
}

class _ChatbotNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<ChatbotNotifier, ChatbotState>
    with ChatbotNotifierRef {
  _ChatbotNotifierProviderElement(super.provider);

  @override
  ChatbotMode get mode => (origin as ChatbotNotifierProvider).mode;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
