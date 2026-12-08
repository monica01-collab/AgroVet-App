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

bool? hayLluviaProxima(dynamic respuesta) {
  final d = respuesta == null ? null : respuesta['daily'];
  if (d == null) {
    return false;
  }
  final List ll = d['precipitation_probability_max'] ?? [];
  for (var i = 0; i < ll.length && i < 4; i++) {
    if (ll[i] != null && (ll[i] as num) >= 70) {
      return true;
    }
  }
  return false;
}
