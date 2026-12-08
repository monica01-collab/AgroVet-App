import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/tarjeta_actividad_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'actividades_model.dart';
export 'actividades_model.dart';

class ActividadesWidget extends StatefulWidget {
  const ActividadesWidget({super.key});

  static String routeName = 'Actividades';
  static String routePath = '/actividades';

  @override
  State<ActividadesWidget> createState() => _ActividadesWidgetState();
}

class _ActividadesWidgetState extends State<ActividadesWidget> {
  late ActividadesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActividadesModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ActividadesRecord>>(
      stream: queryActividadesRecord(
        queryBuilder: (actividadesRecord) => actividadesRecord
            .where(
              'propietario',
              isEqualTo: currentUserReference,
            )
            .orderBy('fecha'),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<ActividadesRecord> actividadesActividadesRecordList =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            floatingActionButton: FloatingActionButton(
              onPressed: () async {
                context.pushNamed(NuevaActividadWidget.routeName);
              },
              backgroundColor: FlutterFlowTheme.of(context).primary,
              elevation: 8.0,
              child: Icon(
                Icons.add,
                color: Colors.white,
                size: 28.0,
              ),
            ),
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              title: Text(
                'Actividades',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.interTight(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: Colors.white,
                      fontSize: 22.0,
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
              actions: [],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.stretch).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.spaceEvenly).flutterValue,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.estadoFiltro = 'Pendiente';
                            safeSetState(() {});
                          },
                          child: Text(
                            (List<String> var1) {
                              return 'Pendientes (' +
                                  var1
                                      .where((e) => e == 'Pendiente')
                                      .length
                                      .toString() +
                                  ')';
                            }(actividadesActividadesRecordList
                                .map((e) => e.estado)
                                .toList()),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: _model.estadoFiltro == 'Pendiente'
                                      ? Color(0xFF2E5E3E)
                                      : Color(0xFF666666),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.estadoFiltro = 'En proceso';
                            safeSetState(() {});
                          },
                          child: Text(
                            (List<String> var1) {
                              return 'En proceso (' +
                                  var1
                                      .where((e) => e == 'En proceso')
                                      .length
                                      .toString() +
                                  ')';
                            }(actividadesActividadesRecordList
                                .map((e) => e.estado)
                                .toList()),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: _model.estadoFiltro == 'En proceso'
                                      ? Color(0xFF2E5E3E)
                                      : Color(0xFF666666),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.estadoFiltro = 'Realizada';
                            safeSetState(() {});
                          },
                          child: Text(
                            (List<String> var1) {
                              return 'Realizadas (' +
                                  var1
                                      .where((e) => e == 'Realizada')
                                      .length
                                      .toString() +
                                  ')';
                            }(actividadesActividadesRecordList
                                .map((e) => e.estado)
                                .toList()),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: _model.estadoFiltro == 'Realizada'
                                      ? Color(0xFF2E5E3E)
                                      : Color(0xFF666666),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Toca una actividad para avanzar su estado.',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF666666),
                            fontSize: 11.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Builder(
                      builder: (context) {
                        final actividadDoc =
                            actividadesActividadesRecordList.toList();

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.stretch).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: List.generate(actividadDoc.length,
                              (actividadDocIndex) {
                            final actividadDocItem =
                                actividadDoc[actividadDocIndex];
                            return Visibility(
                              visible: actividadDocItem.estado ==
                                  _model.estadoFiltro,
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await actividadDocItem.reference
                                      .update(createActividadesRecordData(
                                    estado: (String? var1) {
                                      return (var1 ?? 'Pendiente') ==
                                              'Pendiente'
                                          ? 'En proceso'
                                          : 'Realizada';
                                    }(actividadDocItem.estado),
                                  ));
                                },
                                child: wrapWithModel(
                                  model: _model.tarjetaActividadModels.getModel(
                                    actividadDocIndex.toString(),
                                    actividadDocIndex,
                                  ),
                                  updateCallback: () => safeSetState(() {}),
                                  child: TarjetaActividadWidget(
                                    key: Key(
                                      'Keywe2_${actividadDocIndex.toString()}',
                                    ),
                                    titulo: actividadDocItem.tipo,
                                    detalle: (String? var1, String? var2,
                                            String? var3) {
                                      return [
                                        var1 ?? '',
                                        var2 ?? '',
                                        var3 ?? ''
                                      ].where((s) => s.isNotEmpty).join(' · ');
                                    }(
                                        actividadDocItem.lote,
                                        dateTimeFormat(
                                            "d/M/y", actividadDocItem.fecha),
                                        actividadDocItem.hora),
                                    estado: actividadDocItem.estado,
                                  ),
                                ),
                              ),
                            );
                          }).divide(
                            SizedBox(height: 10.0),
                            filterFn: (actividadDocIndex) {
                              final actividadDocItem =
                                  actividadDoc[actividadDocIndex];
                              return actividadDocItem.estado ==
                                  _model.estadoFiltro;
                            },
                          ),
                        );
                      },
                    ),
                  ].divide(SizedBox(height: 10.0)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
