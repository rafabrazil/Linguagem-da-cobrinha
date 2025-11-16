import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../data/logic_map_data_rebuilt.dart';
import '../models/map_node.dart' as custom;

class LogicMapScreen extends StatefulWidget {
  const LogicMapScreen({super.key});

  @override
  State<LogicMapScreen> createState() => _LogicMapScreenState();
}

class _LogicMapScreenState extends State<LogicMapScreen> {
  final Graph graph = Graph();
  late BuchheimWalkerConfiguration builder;

  @override
  void initState() {
    super.initState();
    final rootNode = LogicMapDataRebuilt.getLogicMap();
    _buildGraphFromMap(rootNode);

    builder = BuchheimWalkerConfiguration()
      ..siblingSeparation = (30)
      ..levelSeparation = (50)
      ..subtreeSeparation = (40)
      ..orientation = (BuchheimWalkerConfiguration.ORIENTATION_LEFT_RIGHT);
  }

  void _buildGraphFromMap(custom.MapNode customNode) {
    final node = Node.Id(customNode);
    for (var child in customNode.children) {
      final childNode = Node.Id(child);
      graph.addEdge(node, childNode);
      _buildGraphFromMap(child); // Recurse
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mapa de Progresso - Lógica"),
      ),
      body: InteractiveViewer(
        constrained: false,
        boundaryMargin: const EdgeInsets.all(100),
        minScale: 0.1,
        maxScale: 1.5,
        child: GraphView(
          graph: graph,
          algorithm: BuchheimWalkerAlgorithm(builder, TreeEdgeRenderer(builder)),
          paint: Paint()
            ..color = Colors.grey
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke,
          builder: (Node node) {
            final custom.MapNode mapNode = node.key?.value as custom.MapNode;
            bool isCompleted = false;
            if (mapNode.lessonId != null) {
              isCompleted = provider.userProgress?.isLessonCompleted(mapNode.lessonId!) ?? false;
            }
            
            return _buildNodeWidget(mapNode.title, isCompleted);
          },
        ),
      ),
    );
  }

  Widget _buildNodeWidget(String text, bool isCompleted) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.green.shade100 : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCompleted ? Colors.green : theme.primaryColor,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withAlpha(50),
            blurRadius: 5,
          )
        ]
      ),
      child: Text(text, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
    );
  }
}
