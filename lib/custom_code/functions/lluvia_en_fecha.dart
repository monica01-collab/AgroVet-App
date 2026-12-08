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

int? lluviaEnFecha(
  dynamic respuesta,
  DateTime? fecha,
) {
  final d = respuesta == null ? null : respuesta['daily'];
  if (d == null || fecha == null) {
    return 0;
  }
  final List t = d['time'] ?? [];
  final List ll = d['precipitation_probability_max'] ?? [];
  final k =
      '${fecha.year.toString().padLeft(4, '0')}-${fecha.month.toString().padLeft(2, '0')}-${fecha.day.toString().padLeft(2, '0')}';
  for (var i = 0; i < t.length && i < ll.length; i++) {
    if (t[i].toString() == k) {
      return ll[i] == null ? 0 : (ll[i] as num).toInt();
    }
  }
  return 0;
}
