import '../data/prayer_repository_impl.dart';

export '../data/location_search_service.dart';

/// Application-layer helper exposing cached GPS coordinates to presentation
/// without importing [PrayerRepositoryImpl] directly.
({double latitude, double longitude})? cachedGpsCoordinates() =>
    PrayerRepositoryImpl.cachedGpsCoordinates();
