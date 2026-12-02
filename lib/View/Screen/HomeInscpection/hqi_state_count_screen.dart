import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:jhamtani_app/Api/ResponseModel/HomeInspection/hqi_state_count_res_model.dart';
import 'package:jhamtani_app/View/Screen/HomeInscpection/hqi_state_count_controller.dart';

class HqiStateCountScreen extends StatefulWidget {
  final int projectId;
  final int towerId;
  final String towerName;

  const HqiStateCountScreen({
    super.key,
    required this.projectId,
    required this.towerId,
    required this.towerName,
  });

  @override
  State<HqiStateCountScreen> createState() => _HqiStateCountScreenState();
}

class _HqiStateCountScreenState extends State<HqiStateCountScreen> {
  late HqiStateCountController controller;

  static const Color navy = Color(0xFF152B46);
  static const Color background = Color(0xFFF1F4F9);
  static const Color blue = Color(0xFF2469AE);
  static const Color green = Color(0xFF16866F);
  static const Color orange = Color(0xFFC27A19);
  static const Color textColor = Color(0xFF647A97);
  static const Color borderColor = Color(0xFFD7E1EF);

  List<HqiTowerCountModel> controllerTowerList = [];
  int? selectedFlatId;

  @override
  void initState() {
    super.initState();

    controller = Get.isRegistered<HqiStateCountController>()
        ? Get.find<HqiStateCountController>()
        : Get.put(HqiStateCountController());

    controller.getHqiStateCount(
      projectId: widget.projectId,
      towerId: widget.towerId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: GetBuilder<HqiStateCountController>(
                builder: (controller) {
                  if (controller.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: blue),
                    );
                  }

                  if (controller.hqiStateCountResponse.data == null) {
                    return _buildErrorView();
                  }

                  final HqiStateCountResponse response =
                      controller.hqiStateCountResponse.data;

                  if (response.status != 'SUCCESS' || response.towers.isEmpty) {
                    return _buildErrorView();
                  }

                  controllerTowerList = response.towers;

                  // PROJECT-WISE DASHBOARD
                  if (widget.towerId == 0) {
                    final int total = response.totalFlats;

                    // final int draft = response.towers.fold(
                    //   0,
                    //   (sum, tower) => sum + tower.draft,
                    // );

                    final int pendingFlats = response.pendingFlats;
                    final int progress = response.towers.fold(
                      0,
                      (sum, tower) => sum + tower.progress,
                    );

                    final int completed = response.towers.fold(
                      0,
                      (sum, tower) => sum + tower.completed,
                    );

                    return _buildDashboard(
                      total: total,
                      draft: pendingFlats, //draft,
                      progress: progress,
                      completed: completed,
                      towerName: response.projectName,
                    );
                  }

                  // INDIVIDUAL TOWER DASHBOARD
                  final matchingTowers = response.towers.where(
                    (tower) => tower.towerId == widget.towerId,
                  );

                  if (matchingTowers.isEmpty) {
                    return _buildErrorView();
                  }

                  final HqiTowerCountModel tower = matchingTowers.first;

                  return _buildDashboard(
                    total: tower.totalFlats,
                    draft: tower.pendingFlats,
                    progress: tower.progress,
                    completed: tower.completed,
                    towerName: tower.towerName,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        color: navy,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFF29415D),
            width: 1,
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dreamwarez',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'PROPOSED QUALITY APP MODULE',
                      style: TextStyle(
                        color: Color(0xFFBDCCDE),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
              if (constraints.maxWidth > 400)
                const Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'JHAMTANI  /  ACE ABODE',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'QUALITY FIRST  •  MANAGEMENT DASHBOARD',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Color(0xFFBDCCDE),
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  // MAIN DASHBOARD
  Widget _buildDashboard({
    required int total,
    required int draft,
    required int progress,
    required int completed,
    required String towerName,
  }) {
    final double completionPercentage =
        total > 0 ? (completed / total) * 100 : 0;

    final double pendingPercentage = total > 0 ? (draft / total) * 100 : 0;

    final double progressPercentage = total > 0 ? (progress / total) * 100 : 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool desktop = constraints.maxWidth >= 750;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: desktop ? 30 : 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quality & Snagging Dashboard',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  color: navy,
                ),
              ),

              const SizedBox(height: 4),
              Text(
                'Internal inspection summary  •  $towerName  •  '
                'Status as of ${DateFormat('dd MMMM yyyy').format(DateTime.now())}',
                style: const TextStyle(
                  fontSize: 11,
                  color: textColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 14),

              // SUMMARY CARDS
              _buildSummaryCards(
                total: total,
                draft: draft,
                progress: progress,
                completed: completed,
                completionPercentage: completionPercentage,
              ),

              const SizedBox(height: 14),

              // PROGRESS PANELS
              if (desktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildSnaggingPanel(
                        total: total,
                        draft: draft,
                        progress: progress,
                        completed: completed,
                        completionPercentage: completionPercentage,
                        pendingPercentage: pendingPercentage,
                        progressPercentage: progressPercentage,
                      ),
                    ),
                    // const SizedBox(width: 14),
                    // Expanded(
                    //   child: _buildPipelinePanel(
                    //     total: total,
                    //     draft: draft,
                    //     progress: progress,
                    //     completed: completed,
                    //   ),
                    // ),
                  ],
                )
              else
                Column(
                  children: [
                    _buildSnaggingPanel(
                      total: total,
                      draft: draft,
                      progress: progress,
                      completed: completed,
                      completionPercentage: completionPercentage,
                      pendingPercentage: pendingPercentage,
                      progressPercentage: progressPercentage,
                    ),
                    // const SizedBox(height: 14),
                    // _buildPipelinePanel(
                    //   total: total,
                    //   draft: draft,
                    //   progress: progress,
                    //   completed: completed,
                    // ),
                  ],
                ),

              const SizedBox(height: 14),

              // INSPECTION SUMMARY TABLE
              _buildInspectionTable(
                towers: widget.towerId == 0
                    ? controllerTowerList
                    : controllerTowerList
                        .where((tower) => tower.towerId == widget.towerId)
                        .toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  // SUMMARY CARDS
  Widget _buildSummaryCards({
    required int total,
    required int draft,
    required int progress,
    required int completed,
    required double completionPercentage,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int columns;

        if (constraints.maxWidth >= 750) {
          columns = 4;
        } else if (constraints.maxWidth >= 450) {
          columns = 2;
        } else {
          columns = 1;
        }

        const spacing = 11.0;

        final cardWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            SizedBox(
              width: cardWidth,
              child: _buildSummaryCard(
                title: 'Total flats',
                value: total.toString(),
                description: '',
                color: blue,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: _buildSummaryCard(
                title: 'Flats snagging completed',
                value: completed.toString(),
                description: '',
                // '${completionPercentage.toStringAsFixed(1)}% of total flats',
                color: green,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: _buildSummaryCard(
                title: 'Flats pending inspection',
                value: draft.toString(),
                description: 'In progress: $progress',
                color: orange,
              ),
            ),
            // SizedBox(
            //   width: cardWidth,
            //   child: _buildSummaryCard(
            //     title: 'Flats fully desnagged',
            //     value: '—',
            //     description: '', //  Verified count not supplied',
            //     color: green,
            //   ),
            // ),
          ],
        );
      },
    );
  }

  // SUMMARY CARD DESIGN
  Widget _buildSummaryCard({
    required String title,
    required String value,
    required String description,
    required Color color,
  }) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 4,
            width: double.infinity,
            color: color,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(13, 7, 10, 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 29,
                      height: 1,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                  Text(
                    description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      color: textColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PANEL CONTAINER
  Widget _buildPanel({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  // SNAGGING PROGRESS PANEL

  Widget _buildSnaggingPanel({
    required int total,
    required int draft,
    required int progress,
    required int completed,
    required double completionPercentage,
    required double pendingPercentage,
    required double progressPercentage,
  }) {
    return _buildPanel(
      title: 'Tower-wise snagging progress',
      child: widget.towerId == 0
          ? Column(
              children: [
                ...controllerTowerList.map((tower) {
                  final int total = tower.totalFlats;
                  final int completed = tower.completed;
                  final double percentage = total == 0
                      ? 0.0
                      : ((tower.completed + tower.progress) / total) * 100;

                  return _buildProgressRow(
                    title: tower.towerName,
                    value: completed,
                    total: total,
                    percentage: percentage,
                    color: green,
                  );
                }).toList(),
              ],
            )
          : _buildProgressRow(
              title: widget.towerName,
              value: completed,
              total: total,
              percentage: completionPercentage,
              color: green,
            ),
    );
  }

  // Widget _buildSnaggingPanel({
  //   required int total,
  //   required int draft,
  //   required int progress,
  //   required int completed,
  //   required double completionPercentage,
  //   required double pendingPercentage,
  //   required double progressPercentage,
  // }) {
  //   return _buildPanel(
  //     title: 'Tower-wise snagging progress',
  //     child: Column(
  //       children: [
  //         _buildProgressRow(
  //           title: 'Snagging completed',
  //           value: completed,
  //           total: total,
  //           percentage: completionPercentage,
  //           color: green,
  //         ),
  //         const SizedBox(height: 18),
  //         _buildProgressRow(
  //           title: 'Pending inspection',
  //           value: draft,
  //           total: total,
  //           percentage: pendingPercentage,
  //           color: orange,
  //         ),
  //         const SizedBox(height: 18),
  //         _buildProgressRow(
  //           title: 'In progress',
  //           value: progress,
  //           total: total,
  //           percentage: progressPercentage,
  //           color: blue,
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // PROGRESS ROW
  Widget _buildProgressRow({
    required String title,
    required int value,
    required int total,
    required double percentage,
    required Color color,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: navy,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              '${percentage.toStringAsFixed(1)}%',
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: LinearProgressIndicator(
            value: total > 0 ? (percentage / 100).clamp(0.0, 1.0) : 0,
            minHeight: 13,
            backgroundColor: const Color(0xFFE6EDF6),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '$value / $total',
            style: const TextStyle(
              fontSize: 9,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }

  // INTERNAL HANDOVER PIPELINE
  Widget _buildPipelinePanel({
    required int total,
    required int draft,
    required int progress,
    required int completed,
  }) {
    return _buildPanel(
      title: 'Internal handover pipeline',
      child: Column(
        children: [
          _buildPipelineRow(
            title: 'Total flats',
            value: total,
            maxValue: total,
            color: blue,
          ),
          const SizedBox(height: 18),
          _buildPipelineRow(
            title: 'Snagging completed',
            value: completed,
            maxValue: total,
            color: green,
          ),
          const SizedBox(height: 18),
          _buildPipelineRow(
            title: 'Pending inspection',
            value: draft,
            maxValue: total,
            color: orange,
          ),
          const SizedBox(height: 18),
          _buildPipelineRow(
            title: 'Inspection in progress',
            value: progress,
            maxValue: total,
            color: blue,
          ),
        ],
      ),
    );
  }

  // PIPELINE ROW
  Widget _buildPipelineRow({
    required String title,
    required int value,
    required int maxValue,
    required Color color,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 125,
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: navy,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: maxValue > 0 ? (value / maxValue).clamp(0.0, 1.0) : 0,
              minHeight: 12,
              backgroundColor: const Color(0xFFE6EDF6),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 32,
          child: Text(
            value.toString(),
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: navy,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

// TOWER-WISE INSPECTION SUMMARY TABLE
  Widget _buildInspectionTable({
    required List<HqiTowerCountModel> towers,
  }) {
    final int total = towers.fold(0, (sum, tower) => sum + tower.totalFlats);
    final int completed = towers.fold(0, (sum, tower) => sum + tower.completed);
    //  final int draft = towers.fold(0, (sum, tower) => sum + tower.draft);
    final int pendingFlats = towers.fold(
      0,
      (sum, tower) => sum + tower.pendingFlats,
    );

    final int progress = towers.fold(0, (sum, tower) => sum + tower.progress);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tower-wise inspection summary',
            style: TextStyle(
              color: navy,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowHeight: 36,
              dataRowMinHeight: 38,
              dataRowMaxHeight: 42,
              horizontalMargin: 10,
              columnSpacing: 25,
              headingRowColor: WidgetStateProperty.all(
                const Color(0xFFE5EDF7),
              ),
              columns: const [
                DataColumn(label: _TableHeader('Tower')),
                DataColumn(label: _TableHeader('Total flats')),
                DataColumn(label: _TableHeader('Completed')),
                DataColumn(label: _TableHeader('Pending')),
                DataColumn(label: _TableHeader('In progress')),
              ],
              rows: [
                ...towers.map((tower) {
                  return DataRow(
                    cells: [
                      DataCell(_TableText(tower.towerName)),
                      DataCell(_TableText(tower.totalFlats.toString())),
                      DataCell(_TableText(tower.completed.toString())),
                      // DataCell(_TableText(tower.draft.toString())),
                      DataCell(_TableText(tower.pendingFlats.toString())),
                      DataCell(_TableText(tower.progress.toString())),
                    ],
                  );
                }),

                // TOTAL ROW
                DataRow(
                  color: WidgetStateProperty.all(
                    const Color(0xFFEAF1F8),
                  ),
                  cells: [
                    const DataCell(_TableText('Total', bold: true)),
                    DataCell(_TableText(total.toString(), bold: true)),
                    DataCell(_TableText(completed.toString(), bold: true)),
                    //  DataCell(_TableText(draft.toString(), bold: true)),
                    DataCell(_TableText(pendingFlats.toString(), bold: true)),
                    DataCell(_TableText(progress.toString(), bold: true)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // const Text(
          //   '* Counts are based on the available HQI state count API response.',
          //   style: TextStyle(color: textColor, fontSize: 10),
          // ),
        ],
      ),
    );
  }

  // ERROR VIEW
  Widget _buildErrorView() {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.analytics_outlined,
              color: blue,
              size: 40,
            ),
            const SizedBox(height: 12),
            const Text(
              'Unable to load dashboard data',
              style: TextStyle(
                color: navy,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                controller.getHqiStateCount(
                  projectId: widget.projectId,
                  towerId: widget.towerId,
                );
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

// TABLE HEADER
class _TableHeader extends StatelessWidget {
  final String text;

  const _TableHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        color: const Color(0xFF152B46),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

// TABLE TEXT
class _TableText extends StatelessWidget {
  final String text;
  final bool bold;

  const _TableText(
    this.text, {
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 10,
        color: const Color(0xFF152B46),
        fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
      ),
    );
  }
}
