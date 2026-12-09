import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:newsreader/presentation/app/branch_root_paths.dart';

/// Cierra el detalle abierto en el panel derecho del master-detail, igual que
/// el chevron de volver del lector: retrocede una ruta. En la raíz de una tab
/// (nada abierto) no hace nada. Lo dispara `Esc`.
void closeOpenDetail(BuildContext context) {
  final path = GoRouterState.of(context).uri.path;
  if (branchRootPaths.contains(path)) return;
  final router = GoRouter.of(context);
  if (router.canPop()) router.pop();
}
