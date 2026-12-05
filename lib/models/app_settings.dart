import 'package:flutter/foundation.dart';

/// Siapa yang bisa melihat lokasi observasi.
enum LocationPrivacy { exact, approximate, hidden }

/// Siapa yang bisa melihat profil pengguna.
enum ProfileVisibility { everyone, communityMembers, onlyMe }

/// Seberapa sering notifikasi "Nearby sightings" dikirim.
enum SightingsFrequency { asTheyHappen, weeklySummary, off }

/// Pengaturan aplikasi milik pengguna. Immutable: ubah lewat [copyWith]
/// lalu kirim ke `SettingsController.update`.
///
/// Nilai default mengikuti prinsip privacy by default: lokasi samar,
/// profil hanya untuk anggota, dan tidak tampil di leaderboard sebelum
/// pengguna memilihnya sendiri.
@immutable
class AppSettings {
  const AppSettings({
    this.locationPrivacy = LocationPrivacy.approximate,
    this.profileVisibility = ProfileVisibility.communityMembers,
    this.leaderboards = false,
    this.allowIdSuggestions = true,
    this.locationTagging = true,
    this.photoLocation = true,
    this.nearbySightings = SightingsFrequency.weeklySummary,
    this.missionReminders = true,
    this.repliesAndMentions = true,
    this.idSuggestionAlerts = true,
    this.badgesAndRank = false,
    this.newsUpdates = false,
    this.pauseAtNight = true,
    this.quietStartMinutes = 22 * 60,
    this.quietEndMinutes = 7 * 60,
  });

  final LocationPrivacy locationPrivacy;
  final ProfileVisibility profileVisibility;
  final bool leaderboards;
  final bool allowIdSuggestions;

  /// Menambahkan lokasi saat ini ke foto yang diambil lewat kamera WildSpot.
  final bool locationTagging;

  /// Memakai lokasi yang tersimpan di foto galeri (EXIF).
  final bool photoLocation;

  // ── Notifications ──────────────────────────────────────────────────────
  // Default tenang: notifikasi dari orang lain dan pengingat yang dipicu
  // pengguna sendiri menyala; yang otomatis dikirim lebih jarang atau mati.
  final SightingsFrequency nearbySightings;
  final bool missionReminders;
  final bool repliesAndMentions;
  final bool idSuggestionAlerts;
  final bool badgesAndRank;
  final bool newsUpdates;
  final bool pauseAtNight;

  /// Jam tenang dalam menit sejak 00:00 (22:00 → 1320).
  final int quietStartMinutes;
  final int quietEndMinutes;

  static const defaults = AppSettings();

  AppSettings copyWith({
    LocationPrivacy? locationPrivacy,
    ProfileVisibility? profileVisibility,
    bool? leaderboards,
    bool? allowIdSuggestions,
    bool? locationTagging,
    bool? photoLocation,
    SightingsFrequency? nearbySightings,
    bool? missionReminders,
    bool? repliesAndMentions,
    bool? idSuggestionAlerts,
    bool? badgesAndRank,
    bool? newsUpdates,
    bool? pauseAtNight,
    int? quietStartMinutes,
    int? quietEndMinutes,
  }) =>
      AppSettings(
        locationPrivacy: locationPrivacy ?? this.locationPrivacy,
        profileVisibility: profileVisibility ?? this.profileVisibility,
        leaderboards: leaderboards ?? this.leaderboards,
        allowIdSuggestions: allowIdSuggestions ?? this.allowIdSuggestions,
        locationTagging: locationTagging ?? this.locationTagging,
        photoLocation: photoLocation ?? this.photoLocation,
        nearbySightings: nearbySightings ?? this.nearbySightings,
        missionReminders: missionReminders ?? this.missionReminders,
        repliesAndMentions: repliesAndMentions ?? this.repliesAndMentions,
        idSuggestionAlerts: idSuggestionAlerts ?? this.idSuggestionAlerts,
        badgesAndRank: badgesAndRank ?? this.badgesAndRank,
        newsUpdates: newsUpdates ?? this.newsUpdates,
        pauseAtNight: pauseAtNight ?? this.pauseAtNight,
        quietStartMinutes: quietStartMinutes ?? this.quietStartMinutes,
        quietEndMinutes: quietEndMinutes ?? this.quietEndMinutes,
      );

  Map<String, Object?> toJson() => {
        'locationPrivacy': locationPrivacy.name,
        'profileVisibility': profileVisibility.name,
        'leaderboards': leaderboards,
        'allowIdSuggestions': allowIdSuggestions,
        'locationTagging': locationTagging,
        'photoLocation': photoLocation,
        'nearbySightings': nearbySightings.name,
        'missionReminders': missionReminders,
        'repliesAndMentions': repliesAndMentions,
        'idSuggestionAlerts': idSuggestionAlerts,
        'badgesAndRank': badgesAndRank,
        'newsUpdates': newsUpdates,
        'pauseAtNight': pauseAtNight,
        'quietStartMinutes': quietStartMinutes,
        'quietEndMinutes': quietEndMinutes,
      };

  /// Kunci yang hilang atau bernilai salah memakai nilai default.
  factory AppSettings.fromJson(Map<String, Object?> json) {
    T pick<T extends Enum>(List<T> values, Object? name, T fallback) =>
        values.asNameMap()[name] ?? fallback;
    bool flag(Object? v, bool fallback) => v is bool ? v : fallback;
    int minutes(Object? v, int fallback) =>
        v is int && v >= 0 && v < 24 * 60 ? v : fallback;

    return AppSettings(
      locationPrivacy: pick(LocationPrivacy.values, json['locationPrivacy'],
          defaults.locationPrivacy),
      profileVisibility: pick(ProfileVisibility.values,
          json['profileVisibility'], defaults.profileVisibility),
      leaderboards: flag(json['leaderboards'], defaults.leaderboards),
      allowIdSuggestions:
          flag(json['allowIdSuggestions'], defaults.allowIdSuggestions),
      locationTagging: flag(json['locationTagging'], defaults.locationTagging),
      photoLocation: flag(json['photoLocation'], defaults.photoLocation),
      nearbySightings: pick(SightingsFrequency.values,
          json['nearbySightings'], defaults.nearbySightings),
      missionReminders:
          flag(json['missionReminders'], defaults.missionReminders),
      repliesAndMentions:
          flag(json['repliesAndMentions'], defaults.repliesAndMentions),
      idSuggestionAlerts:
          flag(json['idSuggestionAlerts'], defaults.idSuggestionAlerts),
      badgesAndRank: flag(json['badgesAndRank'], defaults.badgesAndRank),
      newsUpdates: flag(json['newsUpdates'], defaults.newsUpdates),
      pauseAtNight: flag(json['pauseAtNight'], defaults.pauseAtNight),
      quietStartMinutes:
          minutes(json['quietStartMinutes'], defaults.quietStartMinutes),
      quietEndMinutes:
          minutes(json['quietEndMinutes'], defaults.quietEndMinutes),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppSettings &&
          other.locationPrivacy == locationPrivacy &&
          other.profileVisibility == profileVisibility &&
          other.leaderboards == leaderboards &&
          other.allowIdSuggestions == allowIdSuggestions &&
          other.locationTagging == locationTagging &&
          other.photoLocation == photoLocation &&
          other.nearbySightings == nearbySightings &&
          other.missionReminders == missionReminders &&
          other.repliesAndMentions == repliesAndMentions &&
          other.idSuggestionAlerts == idSuggestionAlerts &&
          other.badgesAndRank == badgesAndRank &&
          other.newsUpdates == newsUpdates &&
          other.pauseAtNight == pauseAtNight &&
          other.quietStartMinutes == quietStartMinutes &&
          other.quietEndMinutes == quietEndMinutes;

  @override
  int get hashCode => Object.hashAll([
        locationPrivacy,
        profileVisibility,
        leaderboards,
        allowIdSuggestions,
        locationTagging,
        photoLocation,
        nearbySightings,
        missionReminders,
        repliesAndMentions,
        idSuggestionAlerts,
        badgesAndRank,
        newsUpdates,
        pauseAtNight,
        quietStartMinutes,
        quietEndMinutes,
      ]);
}
