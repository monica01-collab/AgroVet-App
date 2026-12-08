import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/tarjeta_actividad_widget.dart';
import '/components/tarjeta_k_p_i_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'inicio_model.dart';
export 'inicio_model.dart';

class InicioWidget extends StatefulWidget {
  const InicioWidget({super.key});

  static String routeName = 'Inicio';
  static String routePath = '/inicio';

  @override
  State<InicioWidget> createState() => _InicioWidgetState();
}

class _InicioWidgetState extends State<InicioWidget> {
  late InicioModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InicioModel());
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
        List<ActividadesRecord> inicioActividadesRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              iconTheme: IconThemeData(color: Colors.white),
              automaticallyImplyLeading: true,
              title: Text(
                'AgroVet',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: Colors.white,
                      fontSize: 20.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
              actions: [],
              centerTitle: false,
              elevation: 0.0,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(14.0, 14.0, 14.0, 14.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment:
                        (FFMainAxisAlignment.center).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      AuthUserStreamWidget(
                        builder: (context) => Text(
                          (String? var1) {
                            return 'Hola, ' +
                                ((var1 == null || var1.trim().isEmpty)
                                    ? 'productor'
                                    : var1.trim().split(' ').first);
                          }(currentUserDisplayName),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2A22),
                                    fontSize: 24.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      Container(
                        width: 100.0,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12.0),
                            topRight: Radius.circular(12.0),
                            bottomLeft: Radius.circular(12.0),
                            bottomRight: Radius.circular(12.0),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 12.0, 12.0, 12.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.start).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  (String? var1) {
                                    return '\u{1F69C} ' +
                                        ((var1 == null || var1.isEmpty)
                                            ? 'Mi finca'
                                            : var1);
                                  }(valueOrDefault(
                                      currentUserDocument?.finca, '')),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF1F2A22),
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  valueOrDefault(
                                      currentUserDocument?.ubicacion, ''),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF1F2A22),
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: FutureBuilder<int>(
                              future: queryAnimalesRecordCount(
                                queryBuilder: (animalesRecord) =>
                                    animalesRecord.where(
                                  'propietario',
                                  isEqualTo: currentUserReference,
                                ),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                int tarjetaKPICount = snapshot.data!;

                                return wrapWithModel(
                                  model: _model.tarjetaKPIModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: TarjetaKPIWidget(
                                    valor: valueOrDefault<String>(
                                      tarjetaKPICount.toString(),
                                      '0',
                                    ),
                                    etiqueta: 'Animales',
                                  ),
                                );
                              },
                            ),
                          ),
                          Expanded(
                            child: StreamBuilder<List<ProduccionRecord>>(
                              stream: queryProduccionRecord(
                                queryBuilder: (produccionRecord) =>
                                    produccionRecord.where(
                                  'propietario',
                                  isEqualTo: currentUserReference,
                                ),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<ProduccionRecord>
                                    tarjetaKPIProduccionRecordList =
                                    snapshot.data!;

                                return wrapWithModel(
                                  model: _model.tarjetaKPIModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: TarjetaKPIWidget(
                                    valor:
                                        (List<double> var1, List<String> var2) {
                                      return List.generate(
                                                  var1.length, (i) => i)
                                              .where((i) =>
                                                  i < var2.length &&
                                                  var2[i] ==
                                                      DateTime.now()
                                                              .day
                                                              .toString() +
                                                          '/' +
                                                          DateTime.now()
                                                              .month
                                                              .toString() +
                                                          '/' +
                                                          DateTime.now()
                                                              .year
                                                              .toString())
                                              .fold<double>(
                                                  0.0, (t, i) => t + var1[i])
                                              .toStringAsFixed(1) +
                                          ' L';
                                    }(
                                            tarjetaKPIProduccionRecordList
                                                .map((e) => e.cantidad)
                                                .toList(),
                                            tarjetaKPIProduccionRecordList
                                                .map((e) => dateTimeFormat(
                                                    "d/M/y", e.fecha))
                                                .toList()),
                                    etiqueta: 'Producción hoy',
                                  ),
                                );
                              },
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: FutureBuilder<int>(
                              future: queryInsumosRecordCount(
                                queryBuilder: (insumosRecord) => insumosRecord
                                    .where(
                                      'propietario',
                                      isEqualTo: currentUserReference,
                                    )
                                    .where(
                                      'estado',
                                      isEqualTo: 'Stock bajo',
                                    ),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                int tarjetaKPICount = snapshot.data!;

                                return wrapWithModel(
                                  model: _model.tarjetaKPIModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: TarjetaKPIWidget(
                                    valor: valueOrDefault<String>(
                                      tarjetaKPICount.toString(),
                                      '0',
                                    ),
                                    etiqueta: 'Insumos con stock bajo',
                                  ),
                                );
                              },
                            ),
                          ),
                          Expanded(
                            child: wrapWithModel(
                              model: _model.tarjetaKPIModel4,
                              updateCallback: () => safeSetState(() {}),
                              child: TarjetaKPIWidget(
                                valor: (List<String> var1) {
                                  return var1
                                      .where((e) => e == 'Pendiente')
                                      .length
                                      .toString();
                                }(inicioActividadesRecordList
                                    .map((e) => e.estado)
                                    .toList()),
                                etiqueta: 'Actividades pendientes',
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                context.pushNamed(NuevoAnimalWidget.routeName);
                              },
                              text: '+ Animal',
                              options: FFButtonOptions(
                                height: 48.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Color(0xFF2E5E3E),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                context.pushNamed(
                                    RegistrarProduccionWidget.routeName);
                              },
                              text: '+ Producción',
                              options: FFButtonOptions(
                                height: 48.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Colors.white,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF2E5E3E),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Color(0xFF2E5E3E),
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Text(
                        'Próximas actividades',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF1F2A22),
                              fontSize: 19.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Builder(
                        builder: (context) {
                          final actividadDoc = inicioActividadesRecordList
                              .toList()
                              .take(3)
                              .toList();

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.stretch).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: List.generate(actividadDoc.length,
                                (actividadDocIndex) {
                              final actividadDocItem =
                                  actividadDoc[actividadDocIndex];
                              return wrapWithModel(
                                model: _model.tarjetaActividadModels.getModel(
                                  actividadDocItem.reference.id,
                                  actividadDocIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: TarjetaActividadWidget(
                                  key: Key(
                                    'Keylfc_${actividadDocItem.reference.id}',
                                  ),
                                  titulo: actividadDocItem.tipo,
                                  detalle:
                                      '${actividadDocItem.lote} · ${dateTimeFormat("d/M/y", actividadDocItem.fecha)}',
                                  estado: actividadDocItem.estado,
                                ),
                              );
                            }).divide(SizedBox(height: 8.0)),
                          );
                        },
                      ),
                    ].divide(SizedBox(height: 10.0)),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
