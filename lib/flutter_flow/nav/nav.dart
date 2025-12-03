import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => MENUPrincipalWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => MENUPrincipalWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: UsuarioCrearWidget.routeName,
          path: UsuarioCrearWidget.routePath,
          builder: (context, params) => UsuarioCrearWidget(),
        ),
        FFRoute(
          name: RegistrarProductoWidget.routeName,
          path: RegistrarProductoWidget.routePath,
          builder: (context, params) => RegistrarProductoWidget(),
        ),
        FFRoute(
          name: UsuariosEditarWidget.routeName,
          path: UsuariosEditarWidget.routePath,
          builder: (context, params) => UsuariosEditarWidget(),
        ),
        FFRoute(
          name: EditarProductooWidget.routeName,
          path: EditarProductooWidget.routePath,
          builder: (context, params) => EditarProductooWidget(),
        ),
        FFRoute(
          name: UsuariosListaWidget.routeName,
          path: UsuariosListaWidget.routePath,
          builder: (context, params) => UsuariosListaWidget(),
        ),
        FFRoute(
          name: HistorialClienteWidget.routeName,
          path: HistorialClienteWidget.routePath,
          builder: (context, params) => HistorialClienteWidget(),
        ),
        FFRoute(
          name: UsuariosInactivosWidget.routeName,
          path: UsuariosInactivosWidget.routePath,
          builder: (context, params) => UsuariosInactivosWidget(),
        ),
        FFRoute(
          name: MENUPrincipalWidget.routeName,
          path: MENUPrincipalWidget.routePath,
          builder: (context, params) => MENUPrincipalWidget(),
        ),
        FFRoute(
          name: MenuProductosWidget.routeName,
          path: MenuProductosWidget.routePath,
          builder: (context, params) => MenuProductosWidget(),
        ),
        FFRoute(
          name: MenuGestionusuariosWidget.routeName,
          path: MenuGestionusuariosWidget.routePath,
          builder: (context, params) => MenuGestionusuariosWidget(),
        ),
        FFRoute(
          name: MenuPuntodeventaWidget.routeName,
          path: MenuPuntodeventaWidget.routePath,
          builder: (context, params) => MenuPuntodeventaWidget(),
        ),
        FFRoute(
          name: ReporteInventarioWidget.routeName,
          path: ReporteInventarioWidget.routePath,
          builder: (context, params) => ReporteInventarioWidget(),
        ),
        FFRoute(
          name: RegistrarProveedorWidget.routeName,
          path: RegistrarProveedorWidget.routePath,
          builder: (context, params) => RegistrarProveedorWidget(),
        ),
        FFRoute(
          name: RegistraVentaWidget.routeName,
          path: RegistraVentaWidget.routePath,
          builder: (context, params) => RegistraVentaWidget(),
        ),
        FFRoute(
          name: DetalleVentaWidget.routeName,
          path: DetalleVentaWidget.routePath,
          builder: (context, params) => DetalleVentaWidget(),
        ),
        FFRoute(
          name: ConsultarVentas1Widget.routeName,
          path: ConsultarVentas1Widget.routePath,
          builder: (context, params) => ConsultarVentas1Widget(),
        ),
        FFRoute(
          name: ListadoDeProductosWidget.routeName,
          path: ListadoDeProductosWidget.routePath,
          builder: (context, params) => ListadoDeProductosWidget(),
        ),
        FFRoute(
          name: EliminarVentaWidget.routeName,
          path: EliminarVentaWidget.routePath,
          builder: (context, params) => EliminarVentaWidget(),
        ),
        FFRoute(
          name: CrearTicketWidget.routeName,
          path: CrearTicketWidget.routePath,
          builder: (context, params) => CrearTicketWidget(),
        ),
        FFRoute(
          name: HistorialdeTicketsWidget.routeName,
          path: HistorialdeTicketsWidget.routePath,
          builder: (context, params) => HistorialdeTicketsWidget(),
        ),
        FFRoute(
          name: MenuMarketingWidget.routeName,
          path: MenuMarketingWidget.routePath,
          builder: (context, params) => MenuMarketingWidget(),
        ),
        FFRoute(
          name: CrearMarketingWidget.routeName,
          path: CrearMarketingWidget.routePath,
          builder: (context, params) => CrearMarketingWidget(),
        ),
        FFRoute(
          name: MenuDeTicketsWidget.routeName,
          path: MenuDeTicketsWidget.routePath,
          builder: (context, params) => MenuDeTicketsWidget(),
        ),
        FFRoute(
          name: EnvioMarketingWidget.routeName,
          path: EnvioMarketingWidget.routePath,
          builder: (context, params) => EnvioMarketingWidget(),
        ),
        FFRoute(
          name: ListaMarketingWidget.routeName,
          path: ListaMarketingWidget.routePath,
          builder: (context, params) => ListaMarketingWidget(),
        ),
        FFRoute(
          name: EstadoMarketingWidget.routeName,
          path: EstadoMarketingWidget.routePath,
          builder: (context, params) => EstadoMarketingWidget(),
        ),
        FFRoute(
          name: EliminarProductoWidget.routeName,
          path: EliminarProductoWidget.routePath,
          builder: (context, params) => EliminarProductoWidget(),
        ),
        FFRoute(
          name: RespuestaTicketWidget.routeName,
          path: RespuestaTicketWidget.routePath,
          builder: (context, params) => RespuestaTicketWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
