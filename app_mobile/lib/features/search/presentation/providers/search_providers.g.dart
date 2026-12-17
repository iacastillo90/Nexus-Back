// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared preferences provider

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Shared preferences provider

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedPreferences>,
          SharedPreferences,
          FutureOr<SharedPreferences>
        >
    with
        $FutureModifier<SharedPreferences>,
        $FutureProvider<SharedPreferences> {
  /// Shared preferences provider
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $FutureProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedPreferences> create(Ref ref) {
    return sharedPreferences(ref);
  }
}

String _$sharedPreferencesHash() => r'dc403fbb1d968c7d5ab4ae1721a29ffe173701c7';

/// Search datasource provider

@ProviderFor(searchDataSource)
final searchDataSourceProvider = SearchDataSourceProvider._();

/// Search datasource provider

final class SearchDataSourceProvider
    extends
        $FunctionalProvider<
          AsyncValue<SearchDataSource>,
          SearchDataSource,
          FutureOr<SearchDataSource>
        >
    with $FutureModifier<SearchDataSource>, $FutureProvider<SearchDataSource> {
  /// Search datasource provider
  SearchDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchDataSourceHash();

  @$internal
  @override
  $FutureProviderElement<SearchDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SearchDataSource> create(Ref ref) {
    return searchDataSource(ref);
  }
}

String _$searchDataSourceHash() => r'5a6f8a46a4718c0552a6534fa21e4383d0567a18';

/// Search repository provider

@ProviderFor(searchRepository)
final searchRepositoryProvider = SearchRepositoryProvider._();

/// Search repository provider

final class SearchRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<SearchRepository>,
          SearchRepository,
          FutureOr<SearchRepository>
        >
    with $FutureModifier<SearchRepository>, $FutureProvider<SearchRepository> {
  /// Search repository provider
  SearchRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<SearchRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SearchRepository> create(Ref ref) {
    return searchRepository(ref);
  }
}

String _$searchRepositoryHash() => r'01bfc6c0713cc0cc41c3516495a7cc43318a7617';

/// Search query provider

@ProviderFor(SearchQuery)
final searchQueryProvider = SearchQueryProvider._();

/// Search query provider
final class SearchQueryProvider extends $NotifierProvider<SearchQuery, String> {
  /// Search query provider
  SearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQueryHash();

  @$internal
  @override
  SearchQuery create() => SearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchQueryHash() => r'185286cbd043ae154c5e2f9f60456d8249203d25';

/// Search query provider

abstract class _$SearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Search filter type provider

@ProviderFor(SearchFilter)
final searchFilterProvider = SearchFilterProvider._();

/// Search filter type provider
final class SearchFilterProvider
    extends $NotifierProvider<SearchFilter, SearchResultType?> {
  /// Search filter type provider
  SearchFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchFilterHash();

  @$internal
  @override
  SearchFilter create() => SearchFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchResultType? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchResultType?>(value),
    );
  }
}

String _$searchFilterHash() => r'1329824c41524ea45cd5d5132a71448f9370c5b3';

/// Search filter type provider

abstract class _$SearchFilter extends $Notifier<SearchResultType?> {
  SearchResultType? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SearchResultType?, SearchResultType?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SearchResultType?, SearchResultType?>,
              SearchResultType?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Search results provider

@ProviderFor(SearchResults)
final searchResultsProvider = SearchResultsProvider._();

/// Search results provider
final class SearchResultsProvider
    extends $AsyncNotifierProvider<SearchResults, List<SearchResultEntity>> {
  /// Search results provider
  SearchResultsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchResultsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchResultsHash();

  @$internal
  @override
  SearchResults create() => SearchResults();
}

String _$searchResultsHash() => r'530e880b934db830de25a8600b71814796c8bfa8';

/// Search results provider

abstract class _$SearchResults
    extends $AsyncNotifier<List<SearchResultEntity>> {
  FutureOr<List<SearchResultEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<SearchResultEntity>>,
              List<SearchResultEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SearchResultEntity>>,
                List<SearchResultEntity>
              >,
              AsyncValue<List<SearchResultEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Recent searches provider

@ProviderFor(RecentSearches)
final recentSearchesProvider = RecentSearchesProvider._();

/// Recent searches provider
final class RecentSearchesProvider
    extends $AsyncNotifierProvider<RecentSearches, List<String>> {
  /// Recent searches provider
  RecentSearchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentSearchesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentSearchesHash();

  @$internal
  @override
  RecentSearches create() => RecentSearches();
}

String _$recentSearchesHash() => r'cc7f656c181985c35d8cb34644bf852433311bf3';

/// Recent searches provider

abstract class _$RecentSearches extends $AsyncNotifier<List<String>> {
  FutureOr<List<String>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<String>>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<String>>, List<String>>,
              AsyncValue<List<String>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Trending tags provider

@ProviderFor(TrendingTags)
final trendingTagsProvider = TrendingTagsProvider._();

/// Trending tags provider
final class TrendingTagsProvider
    extends $AsyncNotifierProvider<TrendingTags, List<SearchResultEntity>> {
  /// Trending tags provider
  TrendingTagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trendingTagsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trendingTagsHash();

  @$internal
  @override
  TrendingTags create() => TrendingTags();
}

String _$trendingTagsHash() => r'9a3d30b9fe8e48134410da1a8ba4f500fb5057ed';

/// Trending tags provider

abstract class _$TrendingTags extends $AsyncNotifier<List<SearchResultEntity>> {
  FutureOr<List<SearchResultEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<SearchResultEntity>>,
              List<SearchResultEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SearchResultEntity>>,
                List<SearchResultEntity>
              >,
              AsyncValue<List<SearchResultEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
