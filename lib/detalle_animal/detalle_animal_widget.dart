import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/tarjeta_animal_widget.dart';
import '/components/tarjeta_insumo_widget.dart';
import '/components/tarjeta_k_p_i_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detalle_animal_model.dart';
export 'detalle_animal_model.dart';

class DetalleAnimalWidget extends StatefulWidget {
  const DetalleAnimalWidget({
    super.key,
    this.animal,
  });

  final AnimalesRecord? animal;

  static String routeName = 'DetalleAnimal';
  static String routePath = '/detalleAnimal';

  @override
  State<DetalleAnimalWidget> createState() => _DetalleAnimalWidgetState();
}

class _DetalleAnimalWidgetState extends State<DetalleAnimalWidget> {
  late DetalleAnimalModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetalleAnimalModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ProduccionRecord>>(
      stream: queryProduccionRecord(
        queryBuilder: (produccionRecord) => produccionRecord
            .where(
              'propietario',
              isEqualTo: currentUserReference,
            )
            .where(
              'animal',
              isEqualTo: widget.animal?.reference,
            )
            .orderBy('fecha', descending: true),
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
        List<ProduccionRecord> detalleAnimalProduccionRecordList =
            snapshot.data!;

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
                'Arete ${widget.animal?.arete} – ${widget.animal?.nombre}',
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
                padding: EdgeInsetsDirectional.fromSTEB(14.0, 14.0, 14.0, 14.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      wrapWithModel(
                        model: _model.tarjetaAnimalModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TarjetaAnimalWidget(
                          titulo:
                              '${widget.animal?.raza} · ${widget.animal?.sexo}',
                          detalle: widget.animal!.lote,
                          estado: widget.animal!.estado,
                        ),
                      ),
                      Text(
                        'Historial productivo (leche)',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              fontSize: 17.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Container(
                        child: wrapWithModel(
                          model: _model.tarjetaKPIModel,
                          updateCallback: () => safeSetState(() {}),
                          child: TarjetaKPIWidget(
                            valor: (List<double>? var1) {
                              return (var1 == null || var1.isEmpty)
                                  ? '0 L'
                                  : (var1.reduce((a, b) => a + b) / var1.length)
                                          .toStringAsFixed(1) +
                                      ' L';
                            }(detalleAnimalProduccionRecordList
                                .map((e) => e.cantidad)
                                .toList()),
                            etiqueta: 'Litros promedio por registro',
                          ),
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          final produccionDoc =
                              detalleAnimalProduccionRecordList.toList();

                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.stretch).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: List.generate(produccionDoc.length,
                                (produccionDocIndex) {
                              final produccionDocItem =
                                  produccionDoc[produccionDocIndex];
                              return wrapWithModel(
                                model: _model.tarjetaInsumoModels.getModel(
                                  produccionDocItem.reference.id,
                                  produccionDocIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: TarjetaInsumoWidget(
                                  key: Key(
                                    'Keylp6_${produccionDocItem.reference.id}',
                                  ),
                                  titulo:
                                      '${dateTimeFormat("d/M/y", produccionDocItem.fecha)} · ${produccionDocItem.turno}',
                                  detalle: produccionDocItem.tipo,
                                  estado: (double? var1) {
                                    return (var1 ?? 0).toStringAsFixed(1) +
                                        ' L';
                                  }(produccionDocItem.cantidad),
                                  porcentaje:
                                      ((produccionDocItem.cantidad ?? 0) / 25)
                                          .clamp(0.0, 1.0)
                                          .toDouble(),
                                ),
                              );
                            }).divide(SizedBox(height: 10.0)),
                          );
                        },
                      ),
                      FFButtonWidget(
                        onPressed: () async {
                          context
                              .pushNamed(RegistrarProduccionWidget.routeName);
                        },
                        text: '+ Registrar producción',
                        options: FFButtonOptions(
                          height: 48.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: FlutterFlowTheme.of(context).primary,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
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
                          borderRadius: BorderRadius.circular(10.0),
                        ),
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
