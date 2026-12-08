import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<dynamic>? pronosticoDias(dynamic respuesta) {
  if (respuesta == null) {
    return [];
  }
  final d = respuesta['daily'];
  if (d == null) {
    return [];
  }
  final List t = d['time'] ?? [];
  final List mx = d['temperature_2m_max'] ?? [];
  final List ll = d['precipitation_probability_max'] ?? [];
  final List wc = d['weathercode'] ?? [];
  final out = <dynamic>[];
  for (var i = 0; i < t.length && i < 4; i++) {
    final p = t[i].toString().split('-');
    final c = (i < wc.length && wc[i] != null) ? (wc[i] as num).toInt() : 0;
    final ic = c == 0 ? '☀️' : (c <= 3 ? '⛅' : (c >= 95 ? '⛈️' : '\u{1F327}️'));
    final m = (i < mx.length && mx[i] != null) ? (mx[i] as num).round() : 0;
    final l = (i < ll.length && ll[i] != null) ? (ll[i] as num).toInt() : 0;
    out.add({
      'dia': '${int.parse(p[2])}/${int.parse(p[1])}',
      'icono': ic,
      'max': '$m°',
      'lluvia': '$l%',
      'll': l
    });
  }
  return out;
}
