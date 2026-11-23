import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mimemo/ui/screens/radar/radar_cubit.dart';

class RadarTimeline extends StatelessWidget {
  const RadarTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RadarCubit>();

    return BlocSelector<RadarCubit, RadarState, (List<DateTime>, int, bool)>(
      selector: (s) => (s.timestamps, s.selectedTimestampIndex, s.isPlaying),
      builder: (context, data) {
        final (timestamps, index, isPlaying) = data;
        if (timestamps.isEmpty) return const SizedBox.shrink();

        final selected = timestamps[index];
        final isPast = selected.isBefore(DateTime.now().toUtc());

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                    ),
                    onPressed: cubit.togglePlay,
                  ),
                  Expanded(
                    child: Slider(
                      min: 0,
                      max: (timestamps.length - 1).toDouble(),
                      divisions: timestamps.length > 1
                          ? timestamps.length - 1
                          : null,
                      value: index.toDouble(),
                      activeColor: Colors.white,
                      onChanged: (v) => cubit.selectTimestampIndex(v.round()),
                    ),
                  ),
                  SizedBox(
                    width: 56,
                    child: Text(
                      DateFormat('HH:mm').format(selected.toLocal()),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: isPast ? FontWeight.normal : FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              _TimelineStatusDots(timestampsLength: timestamps.length),
            ],
          ),
        );
      },
    );
  }
}

/// Hàng chấm nhỏ dưới slider, mỗi chấm ứng với 1 frame - cho biết frame đó
/// đã preload xong (trắng), đang tải (viền), hay lỗi (đỏ). Frame chưa từng
/// được đụng tới (pending) hiển thị mờ.
class _TimelineStatusDots extends StatelessWidget {
  const _TimelineStatusDots({required this.timestampsLength});

  final int timestampsLength;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<RadarCubit, RadarState, Map<int, TileLoadStatus>>(
      selector: (s) => s.tileLoadStatuses,
      builder: (context, statuses) {
        return Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(timestampsLength, (i) {
              final status = statuses[i] ?? TileLoadStatus.pending;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.5),
                child: _Dot(status: status),
              );
            }),
          ),
        );
      },
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.status});

  final TileLoadStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      TileLoadStatus.pending => Colors.white24,
      TileLoadStatus.loading => Colors.white60,
      TileLoadStatus.loaded => Colors.white,
      TileLoadStatus.error => Colors.redAccent,
    };
    return Container(
      width: 4,
      height: 4,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}