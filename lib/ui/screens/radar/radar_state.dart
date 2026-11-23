part of 'radar_cubit.dart';

/// Trạng thái load của từng frame (theo index trong timestamps).
/// LƯU Ý: MapLibre trên mobile hiện không expose tín hiệu "tile đã vẽ xong"
/// theo từng source (xem github.com/maplibre/flutter-maplibre-gl/issues/902),
/// nên `loaded` ở đây là xấp xỉ: được đánh dấu ngay sau khi lệnh addLayer
/// trả về thành công, tức là layer đã được đăng ký vào style và MapLibre đã
/// bắt đầu/gần như tải xong tile cho viewport hiện tại - không phải là bằng
/// chứng chắc chắn 100% mọi tile đã render.
enum TileLoadStatus { pending, loading, loaded, error }

class RadarState extends Equatable {
  const RadarState({
    this.loadStatus = LoadStatus.initial,
    this.currentMapType = AppMapType.radar,
    this.precipitationColors = const {},
    this.timestamps = const [],
    this.selectedTimestampIndex = 0,
    this.isPlaying = false,
    this.tileLoadStatuses = const {},
  });

  final LoadStatus loadStatus;
  final AppMapType currentMapType;
  final Map<String?, List<MinuteColor>> precipitationColors;

  /// Danh sách các mốc thời gian của map type hiện tại.
  /// Rỗng với các map type tĩnh (risk, rainfall, storm surge...).
  final List<DateTime> timestamps;
  final int selectedTimestampIndex;
  final bool isPlaying;

  /// index -> trạng thái load. Được cập nhật từ RadarView (nơi trực tiếp gọi
  /// addSource/addLayer trên MapLibre), cubit chỉ giữ hộ để UI (timeline)
  /// đọc qua BlocSelector.
  final Map<int, TileLoadStatus> tileLoadStatuses;

  DateTime? get selectedTimestamp =>
      timestamps.isNotEmpty ? timestamps[selectedTimestampIndex] : null;

  RadarState copyWith({
    LoadStatus? loadStatus,
    AppMapType? currentMapType,
    Map<String?, List<MinuteColor>>? precipitationColors,
    List<DateTime>? timestamps,
    int? selectedTimestampIndex,
    bool? isPlaying,
    Map<int, TileLoadStatus>? tileLoadStatuses,
  }) {
    return RadarState(
      loadStatus: loadStatus ?? this.loadStatus,
      currentMapType: currentMapType ?? this.currentMapType,
      precipitationColors: precipitationColors ?? this.precipitationColors,
      timestamps: timestamps ?? this.timestamps,
      selectedTimestampIndex:
      selectedTimestampIndex ?? this.selectedTimestampIndex,
      isPlaying: isPlaying ?? this.isPlaying,
      tileLoadStatuses: tileLoadStatuses ?? this.tileLoadStatuses,
    );
  }

  @override
  List<Object?> get props => [
    loadStatus,
    currentMapType,
    precipitationColors,
    timestamps,
    selectedTimestampIndex,
    isPlaying,
    tileLoadStatuses,
  ];
}