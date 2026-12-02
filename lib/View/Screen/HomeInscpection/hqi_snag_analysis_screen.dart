import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jhamtani_app/Api/ResponseModel/HomeInspection/hqi_snag_analysis_res_model.dart';
import 'package:jhamtani_app/View/Screen/HomeInscpection/hqi_snag_analysis_controller.dart';

class HqiSnagAnalysisScreen extends StatefulWidget {
//  final int flatSiteVisitId;
  final int flatId;

  const HqiSnagAnalysisScreen({
    super.key,
    //   required this.flatSiteVisitId,
    required this.flatId,
  });

  @override
  State<HqiSnagAnalysisScreen> createState() => _HqiSnagAnalysisScreenState();
}

class _HqiSnagAnalysisScreenState extends State<HqiSnagAnalysisScreen> {
  late HqiSnagAnalysisController controller;

  // COLORS
  static const Color navy = Color(0xFF152B46);
  static const Color background = Color(0xFFF1F4F9);
  static const Color blue = Color(0xFF2469AE);
  static const Color green = Color(0xFF16866F);
  static const Color red = Color(0xFFD64B4B);
  static const Color orange = Color(0xFFC27A19);
  static const Color textColor = Color(0xFF647A97);
  static const Color borderColor = Color(0xFFD7E1EF);
  static const Color barBackground = Color(0xFFE7EDF5);

  @override
  void initState() {
    super.initState();

    controller = Get.isRegistered<HqiSnagAnalysisController>()
        ? Get.find<HqiSnagAnalysisController>()
        : Get.put(HqiSnagAnalysisController());

    controller.getHqiSnagAnalysis(
      //  flatSiteVisitId: widget.flatSiteVisitId,
      flatId: widget.flatId,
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
              child: GetBuilder<HqiSnagAnalysisController>(
                builder: (controller) {
                  if (controller.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: blue,
                      ),
                    );
                  }

                  if (controller.hqiSnagAnalysisResponse == null) {
                    return _buildErrorView(
                      controller.errorMessage,
                    );
                  }

                  final HqiSnagAnalysisResponse data =
                      controller.hqiSnagAnalysisResponse!;

                  return _buildAnalysisContent(data);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 13,
      ),
      color: navy,
      child: Row(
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
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'PROPOSED QUALITY APP MODULE',
                  style: TextStyle(
                    color: Color(0xFFB7CBE2),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // const Flexible(
          //   child: Column(
          //     crossAxisAlignment: CrossAxisAlignment.end,
          //     children: [
          //       Text(
          //         'JHAMTANI  /  ACE ABODE',
          //         textAlign: TextAlign.end,
          //         style: TextStyle(
          //           color: Colors.white,
          //           fontSize: 15,
          //           fontWeight: FontWeight.bold,
          //         ),
          //       ),
          //       SizedBox(height: 5),
          //       Text(
          //         'QUALITY FIRST  •  MANAGEMENT DASHBOARD',
          //         textAlign: TextAlign.end,
          //         style: TextStyle(
          //           color: Color(0xFFB7CBE2),
          //           fontSize: 9,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // MAIN CONTENT
  // --------------------------------------------------

  Widget _buildAnalysisContent(HqiSnagAnalysisResponse data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 750;

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE
              const Text(
                'Advanced drill-down | Snag analysis',
                style: TextStyle(
                  color: navy,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              // SUBTITLE
              Text(
                'Verified historical sample  •  '
                '${data.towerName} / ${data.flatName}  •  '
                '${data.reference}  •  ${data.visitDate}',
                style: const TextStyle(
                  color: textColor,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 14),

              // SUMMARY CARDS
              _buildSummaryCards(data, isWide),

              const SizedBox(height: 15),

              // SEVERITY AND TRADE WISE
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildSeverityPanel(data),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildTradePanel(data),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    _buildSeverityPanel(data),
                    const SizedBox(height: 14),
                    _buildTradePanel(data),
                  ],
                ),

              const SizedBox(height: 14),

              // PROPOSED SEVERITY
              // _buildProposedSeverity(data),
            ],
          ),
        );
      },
    );
  }

  // --------------------------------------------------
  // SUMMARY CARDS
  // --------------------------------------------------

  Widget _buildSummaryCards(
    HqiSnagAnalysisResponse data,
    bool isWide,
  ) {
    final cards = [
      _buildMetricCard(
        title: 'Total snags',
        value: '${data.totalSnags}',
        subtitle: 'Recorded defects',
        color: blue,
      ),
      _buildMetricCard(
        title: 'Total desnags',
        value: '${data.totalDesnags}',
        subtitle: 'Verified closed in report',
        color: green,
      ),
      _buildMetricCard(
        title: 'Pending snags',
        value: '${data.pendingSnags}',
        subtitle: 'All defects pending',
        color: red,
      ),
      _buildMetricCard(
        title: 'Closure rate',
        value: '${data.closureRate.toStringAsFixed(0)}%',
        subtitle: 'Historical sample only',
        color: orange,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final double spacing = 12;

        final int columns = constraints.maxWidth >= 750
            ? 4
            : constraints.maxWidth >= 450
                ? 2
                : 1;

        final double width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: cards.map((card) {
            return SizedBox(
              width: width,
              child: card,
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 9, 14, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: double.infinity,
            color: color,
          ),
          const SizedBox(height: 9),
          Text(
            title,
            style: const TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            subtitle,
            style: const TextStyle(
              color: textColor,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // COMMON PANEL
  // --------------------------------------------------

  Widget _buildPanel({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  // --------------------------------------------------
  // SEVERITY WISE SNAGS
  // --------------------------------------------------

  Widget _buildSeverityPanel(HqiSnagAnalysisResponse data) {
    final severity = data.severityWise;
    final List<Map<String, dynamic>> items = [
      {
        'title': 'High',
        'count': severity.high,
        'color': const Color(0xFFFF9800),
      },
      {
        'title': 'Moderate',
        'count': severity.moderate,
        'color': const Color(0xFFFFEB3B),
      },
      {
        'title': 'Low',
        'count': severity.low,
        'color': const Color(0xFF4CAF50),
      },
      {
        'title': 'Critical',
        'count': severity.critical,
        'color': const Color(0xFFF44336),
      },
      {
        'title': 'Aesthetic',
        'count': severity.aesthetic,
        'color': const Color(0xFF2196F3),
      },
    ];

    final int maxValue = items.fold<int>(
      0,
      (previous, item) => math.max(previous, item['count'] as int),
    );

    return _buildPanel(
      title: 'Severity-wise snags | Existing HQI labels',
      child: Column(
        children: [
          ...items.map((item) {
            return _buildProgressRow(
              title: item['title'],
              count: item['count'],
              maxValue: maxValue,
              color: item['color'],
            );
          }),
          const SizedBox(height: 23),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Existing severity labels are retained from HQI.',
              style: TextStyle(
                color: textColor,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget _buildTradePanel(HqiSnagAnalysisResponse data) {
  final trades = data.tradeWise;

  final int maxValue = trades.fold<int>(
    0,
    (previous, item) => math.max(previous, item.count),
  );

  final Map<String, Color> tradeColors = {
    'TILING': const Color(0xFFE91E63),
    'DOORS AND WINDOWS': const Color(0xFF607D8B),
    'PLUMBING AND SANITATION': const Color(0xFFFFEB3B),
    'ELECTRIFICATION': const Color(0xFF9E9E9E),
    'PAINTING': const Color(0xFFFF9800),
    'MISCELLANEOUS': const Color(0xFF00BCD4),
    'WALLS AND CEILINGS': const Color(0xFF4CAF50),
  };

  return _buildPanel(
    title: 'Trade-wise snags | ${data.flatName}',
    child: Column(
      children: [
        if (trades.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'No trade-wise data available',
              style: TextStyle(
                color: textColor,
                fontSize: 12,
              ),
            ),
          )
        else
          ...trades.map((item) {
            final Color tradeColor =
                tradeColors[item.trade.trim().toUpperCase()] ?? blue;

            return _buildProgressRow(
              title: item.trade,
              count: item.count,
              maxValue: maxValue,
              color: tradeColor,
            );
          }),
        const SizedBox(height: 23),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Trade totals aggregate the room-wise chart.',
            style: TextStyle(
              color: textColor,
              fontSize: 10,
            ),
          ),
        ),
      ],
    ),
  );
}

  // --------------------------------------------------
  // COMMON PROGRESS BAR
  // --------------------------------------------------

  Widget _buildProgressRow({
    required String title,
    required int count,
    required int maxValue,
    required Color color,
  }) {
    final double progress = maxValue == 0 ? 0 : count / maxValue;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          SizedBox(
            width: 105,
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: navy,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 14,
                backgroundColor: barBackground,
                valueColor: AlwaysStoppedAnimation<Color>(
                  color,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 22,
            child: Text(
              '$count',
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: navy,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // PROPOSED SEVERITY
  // --------------------------------------------------

  Widget _buildProposedSeverity(HqiSnagAnalysisResponse data) {
    final proposed = data.proposedSeverity;

    return _buildPanel(
      title: 'Proposed severity view | Minor / Major / Critical',
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final double columnWidth = (constraints.maxWidth - 20) / 3;

              return Wrap(
                spacing: 10,
                children: [
                  _buildProposedItem(
                    width: columnWidth,
                    title: 'MINOR',
                    description: 'Low / aesthetic',
                    count: proposed.minor,
                    color: orange,
                  ),
                  _buildProposedItem(
                    width: columnWidth,
                    title: 'MAJOR',
                    description: 'Moderate / high',
                    count: proposed.major,
                    color: red,
                  ),
                  _buildProposedItem(
                    width: columnWidth,
                    title: 'CRITICAL',
                    description: 'Critical',
                    count: proposed.critical,
                    color: const Color(0xFFB32632),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 13),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Illustrative mapping only; Jhamtani Quality must approve the rules before implementation.',
              style: TextStyle(
                color: textColor,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProposedItem({
    required double width,
    required String title,
    required String description,
    required int count,
    required Color color,
  }) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            description,
            style: const TextStyle(
              color: navy,
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 5),

          // Count from API
          Text(
            '$count',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // ERROR VIEW
  // --------------------------------------------------

  Widget _buildErrorView(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.analytics_outlined,
              color: textColor,
              size: 45,
            ),
            const SizedBox(height: 12),
            Text(
              message.isEmpty ? 'No snag analysis data available' : message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: textColor,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                controller.getHqiSnagAnalysis(
                  //    flatSiteVisitId: widget.flatSiteVisitId,
                  flatId: widget.flatId,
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
