// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_locales_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's preferred languages, most preferred first, as BCP-47 tags
/// (e.g. `['en-CA', 'fr-CA']`).
///
/// The default reads the platform dispatcher's locale list, and rebuilds when
/// the system locale list changes (a device language change), so
/// `resolvedLocaleIdProvider` re-resolves. The provider listens through a
/// [WidgetsBindingObserver], never by replacing the dispatcher's
/// `onLocaleChanged`, which the framework owns. Tests override this provider
/// so the locale resolution order (`resolvedLocaleIdProvider`, Amendment 03
/// section 6) is deterministic and driver-free.

@ProviderFor(deviceLocales)
final deviceLocalesProvider = DeviceLocalesProvider._();

/// The phone's preferred languages, most preferred first, as BCP-47 tags
/// (e.g. `['en-CA', 'fr-CA']`).
///
/// The default reads the platform dispatcher's locale list, and rebuilds when
/// the system locale list changes (a device language change), so
/// `resolvedLocaleIdProvider` re-resolves. The provider listens through a
/// [WidgetsBindingObserver], never by replacing the dispatcher's
/// `onLocaleChanged`, which the framework owns. Tests override this provider
/// so the locale resolution order (`resolvedLocaleIdProvider`, Amendment 03
/// section 6) is deterministic and driver-free.

final class DeviceLocalesProvider
    extends $FunctionalProvider<List<String>, List<String>, List<String>>
    with $Provider<List<String>> {
  /// The phone's preferred languages, most preferred first, as BCP-47 tags
  /// (e.g. `['en-CA', 'fr-CA']`).
  ///
  /// The default reads the platform dispatcher's locale list, and rebuilds when
  /// the system locale list changes (a device language change), so
  /// `resolvedLocaleIdProvider` re-resolves. The provider listens through a
  /// [WidgetsBindingObserver], never by replacing the dispatcher's
  /// `onLocaleChanged`, which the framework owns. Tests override this provider
  /// so the locale resolution order (`resolvedLocaleIdProvider`, Amendment 03
  /// section 6) is deterministic and driver-free.
  DeviceLocalesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceLocalesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceLocalesHash();

  @$internal
  @override
  $ProviderElement<List<String>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<String> create(Ref ref) {
    return deviceLocales(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$deviceLocalesHash() => r'b08a026dd64aa7e3bff81df14415640f7d0de95a';
