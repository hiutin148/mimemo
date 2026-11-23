import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

@RoutePage()
class RadarScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:maplibre/maplibre.dart';
// import 'package:mimemo/common/blocs/main/main_cubit.dart';
// import 'package:mimemo/core/extension/extensions.dart';
// import 'package:mimemo/models/enums/app_map_type.dart';
// import 'package:mimemo/ui/screens/radar/radar_cubit.dart';
// import 'package:mimemo/ui/screens/radar/widgets/map_type_list.dart';
// import 'package:mimemo/ui/screens/radar/widgets/radar_header.dart';
// import 'package:mimemo/ui/screens/radar/widgets/radar_timeline.dart';
// import 'package:mimemo/ui/widgets/app_button.dart';
//
// class RadarScreen extends StatelessWidget {
//   const RadarScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => RadarCubit(mainCubit: context.read<MainCubit>()),
//       child: const RadarView(),
//     );
//   }
// }
//
// class RadarView extends StatefulWidget {
//   const RadarView({super.key});
//
//   @override
//   State<RadarView> createState() => _RadarViewState();
// }
//
// class _RadarViewState extends State<RadarView> {
//   late final RadarCubit _radarCubit;
//   MapController? _mapController;
//   StyleController? _mapStyle;
//
//   // ---------------------------------------------------------------------
//   // Quản lý layer/source theo "frame index". Mỗi frame có 1 source + 1
//   // layer riêng, id ổn định theo index nên không đụng vào nhau khi
//   // add/remove.
//   //
//   // CHIẾN LƯỢC MỚI (opacity-based, thay cho remove/add để đổi thứ tự):
//   // - Mỗi frame, MỘT KHI đã addLayer, layer đó tồn tại VĨNH VIỄN trong
//   //   style (không remove nữa) cho tới khi đổi map type / dispose.
//   // - Chỉ frame active có raster-opacity = 1, mọi frame khác = 0.
//   // - Đổi opacity vẫn phải remove+add lại (package không có API update
//   //   paint property tại chỗ), NHƯNG chỉ làm việc đó với layer ĐÃ preload
//   //   xong / đã từng hiển thị (tile gần như chắc chắn đã cache) -> không
//   //   bao giờ remove+add một layer đang trong quá trình tải lần đầu, nên
//   //   không còn bị MapLibre cancel request giữa chừng.
//   // ---------------------------------------------------------------------
//
//   /// index -> đã addSource thành công (tile url đã đăng ký, có thể đã có
//   /// layer hoặc chưa).
//   final Set<int> _sourcesAdded = {};
//
//   /// index -> đã addLayer thành công (đang tồn tại trên style, ở opacity
//   /// 0 hoặc 1).
//   final Set<int> _layersAdded = {};
//
//   /// Frame đang hiển thị (opacity = 1).
//   int? _activeIndex;
//
//   /// Hàng đợi "chỉ giữ giá trị mới nhất" để tránh 2 lệnh promote chồng lấn
//   /// nhau khi timer autoplay bắn tick nhanh hơn tốc độ xử lý map.
//   int? _pendingActiveIndex;
//   bool _isPromoting = false;
//
//   /// Tăng lên mỗi khi đổi map type để huỷ vòng preload nền đang chạy dở.
//   int _preloadGeneration = 0;
//   bool _preloadRunning = false;
//
//   bool _disposed = false;
//
//   String _sourceIdFor(int index) => 'weather-overlay-source-$index';
//
//   String _layerIdFor(int index) => 'weather-overlay-layer-$index';
//
//   @override
//   void initState() {
//     super.initState();
//     _radarCubit = context.read<RadarCubit>();
//     _radarCubit.init();
//   }
//
//   @override
//   void dispose() {
//     _disposed = true;
//     _preloadGeneration++;
//     super.dispose();
//   }
//
//   // ---------------------------------------------------------------------
//   // Core: add source cho 1 frame (idempotent) - đây là bước thực sự khiến
//   // MapLibre bắt đầu tải tile cho frame đó MỘT KHI có layer tham chiếu tới.
//   // ---------------------------------------------------------------------
//   Future<void> _ensureSource(int index, String tileUrl) async {
//     if (_sourcesAdded.contains(index)) return;
//     final style = _mapStyle;
//     if (style == null) return;
//
//     await style.sources.add(
//       RasterSource.tiles(
//         id: _sourceIdFor(index),
//         tiles: [tileUrl],
//         attribution: '© Your Provider',
//       ),
//     );
//     _sourcesAdded.add(index);
//   }
//
//   /// Remove (nếu đang có) rồi add lại layer của [index] với opacity chỉ
//   /// định. CHỈ gọi cho layer đã tồn tại từ trước (đã preload / đã từng
//   /// active) - tile của nó gần như chắc chắn đã cache, nên remove+add ở
//   /// đây không risk huỷ mất 1 request đang tải dở.
//   Future<void> _setLayerOpacity(int index, bool visible) async {
//     final style = _mapStyle;
//     if (style == null) return;
//
//     if (_layersAdded.contains(index)) {
//       try {
//         await style.sources.remove(_layerIdFor(index));
//       } catch (_) {}
//     }
//     await style.layers.add(
//       RasterStyleLayer(
//         id: _layerIdFor(index),
//         sourceId: _sourceIdFor(index),
//         opacity: visible
//             ? const Expression.literal(1)
//             : const Expression.literal(0),
//       ),
//     );
//     _layersAdded.add(index);
//   }
//
//   /// Preload 1 frame ở dạng "ẩn": add source + layer với opacity 0. Việc
//   /// add layer (dù invisible) vẫn khiến MapLibre coi đây là layer active
//   /// trong style nên vẫn tải tile cho viewport hiện tại ở nền.
//   Future<void> _preloadFrame(int index) async {
//     if (_layersAdded.contains(index)) return;
//     final style = _mapStyle;
//     final tileUrl = _radarCubit.tileUrlForIndex(index);
//     if (style == null || tileUrl == null) return;
//
//     _radarCubit.markTileStatus(index, TileLoadStatus.loading);
//     try {
//       await _ensureSource(index, tileUrl);
//       if (_disposed) return;
//
//       await style.layers.add(
//         RasterStyleLayer(
//           id: _layerIdFor(index),
//           sourceId: _sourceIdFor(index),
//           opacity: const Expression.literal(0),
//         ),
//       );
//       _layersAdded.add(index);
//       // Xấp xỉ "đã tải" - xem ghi chú trong TileLoadStatus.
//       _radarCubit.markTileStatus(index, TileLoadStatus.loaded);
//     } catch (e, st) {
//       debugPrint('Preload frame $index FAILED: $e\n$st');
//       _radarCubit.markTileStatus(index, TileLoadStatus.error);
//     }
//   }
//
//   /// Đưa 1 frame lên làm active (opacity 1, hiển thị) và ẩn frame active
//   /// cũ đi (opacity 0). KHÔNG bao giờ remove/add layer của frame ĐANG
//   /// được promote nếu nó chưa từng tồn tại trong style - chỉ add mới 1
//   /// lần với opacity 1 thẳng, tránh huỷ tile-fetch đang tải của chính nó.
//   Future<void> _promote(int index) async {
//     if (_activeIndex == index) return;
//     final style = _mapStyle;
//     final tileUrl = _radarCubit.tileUrlForIndex(index);
//     if (style == null || tileUrl == null) return;
//
//     final previousActive = _activeIndex;
//     try {
//       await _ensureSource(index, tileUrl);
//       if (_disposed) return;
//
//       if (_layersAdded.contains(index)) {
//         // Đã preload sẵn (đang opacity 0) -> tile gần như chắc chắn đã
//         // tải, an toàn remove+add lại với opacity 1.
//         await _setLayerOpacity(index, true);
//       } else {
//         // Chưa từng tồn tại: add mới 1 lần duy nhất, thẳng opacity 1.
//         _radarCubit.markTileStatus(index, TileLoadStatus.loading);
//         await style.layers.add(
//           RasterStyleLayer(
//             id: _layerIdFor(index),
//             sourceId: _sourceIdFor(index),
//             opacity: const Expression.literal(1),
//           ),
//         );
//         _layersAdded.add(index);
//       }
//
//       _activeIndex = index;
//       _radarCubit.markTileStatus(index, TileLoadStatus.loaded);
//
//       // Ẩn frame active cũ (nó vừa được hiển thị trước đó nên tile gần
//       // như chắc chắn đã tải xong - remove+add ở đây an toàn).
//       if (previousActive != null &&
//           previousActive != index &&
//           _layersAdded.contains(previousActive)) {
//         await _setLayerOpacity(previousActive, false);
//       }
//     } catch (e, st) {
//       debugPrint('Promote frame $index FAILED: $e\n$st');
//       _radarCubit.markTileStatus(index, TileLoadStatus.error);
//     }
//   }
//
//   /// Wrapper "chỉ giữ giá trị mới nhất": nếu nhiều lệnh dồn lại trong lúc
//   /// đang promote dở, chỉ frame cuối cùng được yêu cầu mới thực sự chạy -
//   /// tránh 2 lệnh promote chồng lấn nhau.
//   Future<void> _requestActiveFrame(int index) async {
//     _pendingActiveIndex = index;
//     if (_isPromoting) return;
//
//     _isPromoting = true;
//     try {
//       while (_pendingActiveIndex != null && !_disposed) {
//         final target = _pendingActiveIndex!;
//         _pendingActiveIndex = null;
//         await _promote(target);
//       }
//     } finally {
//       _isPromoting = false;
//     }
//   }
//
//   /// Chạy nền: preload tuần tự các frame còn lại (không await ở nơi gọi).
//   Future<void> _preloadRemainingFrames() async {
//     if (_preloadRunning) return;
//     _preloadRunning = true;
//     final generation = _preloadGeneration;
//
//     try {
//       final timestamps = _radarCubit.state.timestamps;
//       for (var i = 0; i < timestamps.length; i++) {
//         if (_disposed || generation != _preloadGeneration) return;
//         if (_layersAdded.contains(i)) continue;
//         await _preloadFrame(i);
//         // Nhường frame cho UI/main map thread giữa các lần add, tránh giật
//         // khi người dùng đang tương tác map cùng lúc.
//         await Future<void>.delayed(const Duration(milliseconds: 30));
//       }
//     } finally {
//       _preloadRunning = false;
//     }
//   }
//
//   /// Xoá sạch mọi layer/source đã add - gọi khi đổi map type (bộ timestamps
//   /// hoàn toàn khác, không còn gì để tái sử dụng).
//   Future<void> _clearAllFrames() async {
//     final style = _mapStyle;
//     _preloadGeneration++; // huỷ preload loop cũ đang chạy dở
//     _pendingActiveIndex = null;
//
//     if (style != null) {
//       for (final index in _layersAdded.toList()) {
//         try {
//           await style.layers.remove(_layerIdFor(index));
//         } catch (_) {}
//       }
//       for (final index in _sourcesAdded.toList()) {
//         try {
//           await style.layers.remove(_sourceIdFor(index));
//         } catch (_) {}
//       }
//     }
//
//     _layersAdded.clear();
//     _sourcesAdded.clear();
//     _activeIndex = null;
//     _radarCubit.resetTileStatuses();
//   }
//
//   Future<void> _onMapTypeChanged() async {
//     await _clearAllFrames();
//     if (_disposed) return;
//     await _requestActiveFrame(_radarCubit.state.selectedTimestampIndex);
//     if (_disposed) return;
//     if (_radarCubit.state.timestamps.isNotEmpty) {
//       unawaited(_preloadRemainingFrames());
//     }
//   }
//
//   void _showAllMapTypesBottomSheet() {
//     unawaited(
//       showModalBottomSheet<void>(
//         isScrollControlled: true,
//         context: context,
//         backgroundColor: Colors.white,
//         useSafeArea: true,
//         builder: (context) {
//           return BlocProvider.value(
//             value: _radarCubit,
//             child: const MapTypeList(),
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocListener(
//       listeners: [
//         BlocListener<RadarCubit, RadarState>(
//           listenWhen: (prev, curr) =>
//               prev.selectedTimestampIndex != curr.selectedTimestampIndex,
//           listener: (context, state) =>
//               _requestActiveFrame(state.selectedTimestampIndex),
//         ),
//         BlocListener<RadarCubit, RadarState>(
//           listenWhen: (prev, curr) =>
//               prev.currentMapType != curr.currentMapType,
//           listener: (context, state) => _onMapTypeChanged(),
//         ),
//       ],
//       child: Scaffold(
//         appBar: _buildAppBar(),
//         body: DefaultTabController(
//           length: 3,
//           child: Stack(
//             children: [
//               _buildMaps(),
//               Positioned(
//                 top: 0,
//                 left: 0,
//                 right: 0,
//                 child: _buildMapTypesButton(),
//               ),
//               const Positioned(
//                 left: 12,
//                 right: 12,
//                 bottom: 24,
//                 child: RadarTimeline(),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMapTypesButton() {
//     return BlocSelector<RadarCubit, RadarState, AppMapType>(
//       selector: (state) => state.currentMapType,
//       builder: (context, type) {
//         return Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.black54, Colors.transparent],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
//           ),
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               spacing: 8,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildAllMapsButton(context),
//                 ..._buildMapTypeButtons(context, type),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildAllMapsButton(BuildContext context) {
//     return AppButton(
//       radius: 100,
//       backgroundColor: Colors.white,
//       padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
//       onPressed: _showAllMapTypesBottomSheet,
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.layers_outlined, color: Colors.black),
//           const SizedBox(width: 4),
//           Text(
//             'All maps',
//             style: context.textTheme.labelMedium?.copyWith(color: Colors.black),
//           ),
//         ],
//       ),
//     );
//   }
//
//   List<Widget> _buildMapTypeButtons(
//     BuildContext context,
//     AppMapType currentType,
//   ) {
//     final mapTypes = [
//       (AppMapType.radar, 'Radar'),
//       (AppMapType.clouds, 'Cloud'),
//       (AppMapType.temperature, 'Temperature'),
//     ];
//
//     return mapTypes.map((mapTypeData) {
//       final (mapType, label) = mapTypeData;
//       final isSelected = currentType == mapType;
//
//       return AppButton(
//         radius: 100,
//         backgroundColor: isSelected ? Colors.black : Colors.white,
//         padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
//         onPressed: () => _radarCubit.changeMapType(mapType),
//         child: Text(
//           label,
//           style: context.textTheme.labelMedium?.copyWith(
//             color: isSelected ? Colors.white : Colors.black,
//           ),
//         ),
//       );
//     }).toList();
//   }
//
//   Widget _buildMaps() {
//     return MapLibreMap(
//       options: MapOptions(
//         style: MapStyle.url('https://tiles.openfreemap.org/styles/positron'),
//         gestures: const MapGestures(),
//         initCamera: CameraUpdate.position(
//           bearing: 0,
//           center: Geographic(
//             lat:
//             _radarCubit.mainCubit.state.positionInfo?.geoPosition?.latitude ??
//                 0,
//             lon:
//             _radarCubit
//                 .mainCubit
//                 .state
//                 .positionInfo
//                 ?.geoPosition
//                 ?.longitude ??
//                 0,
//           ),
//         ),
//       ),
//       onMapCreated: (controller) => _mapController = controller,
//       onStyleLoaded: (style) async {
//         _mapStyle = style;
//         try {
//           // await _mapController?.enableLocation();
//           // await _mapController?.trackLocation();
//         } catch (e, st) {
//           debugPrint('Location init failed: $e\n$st');
//         }
//
//         // 1) Hiện frame hiện tại NGAY - map không bị chặn chờ preload.
//         await _requestActiveFrame(_radarCubit.state.selectedTimestampIndex);
//         if (_disposed) return;
//
//         // 2) Preload các frame còn lại ở nền, không await ở đây.
//         if (_radarCubit.state.timestamps.isNotEmpty) {
//           unawaited(_preloadRemainingFrames());
//         }
//       },
//     );
//   }
//
//   AppBar? _buildAppBar() {
//     final currentMapType = context.watch<RadarCubit>().state.currentMapType;
//     return switch (currentMapType) {
//       AppMapType.radar => AppBar(
//         shadowColor: Colors.black,
//         surfaceTintColor: Colors.white,
//         backgroundColor: Colors.white,
//         title: const RadarHeader(),
//       ),
//       _ => null,
//     };
//   }
// }
