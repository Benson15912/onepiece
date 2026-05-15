import 'dart:io';

import 'package:flutter/material.dart';

Widget buildFileImage(String path, Widget fallback) => Image.file(
      File(path),
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback,
    );
