import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ReflectiveGlass extends StatefulWidget {
  final Widget child;

  /// Widget that exists BEHIND the glass.
  ///
  /// This widget is rendered into an offscreen image and
  /// supplied to the fragment shader.
  final Widget background;

  final double width;
  final double height;

  final double radius;

  /// Optical distortion strength.
  final double distortion;

  /// Strength of reflected pixels.
  final double reflection;

  /// Strength of edge highlights.
  final double edge;

  /// How frequently the background is recaptured.
  ///
  /// 30 FPS is a reasonable starting point.
  final Duration refreshRate;

  const ReflectiveGlass({
    super.key,
    required this.background,
    required this.child,
    required this.width,
    required this.height,
    this.radius = 24,
    this.distortion = 0.5,
    this.reflection = 0.35,
    this.edge = 0.7,
    this.refreshRate = const Duration(milliseconds: 33),
  });

  @override
  State<ReflectiveGlass> createState() =>
      _ReflectiveGlassState();
}

class _ReflectiveGlassState
    extends State<ReflectiveGlass>
    with SingleTickerProviderStateMixin {

  final GlobalKey _backgroundKey =
      GlobalKey();

  ui.FragmentShader? _shader;

  ui.Image? _backgroundImage;

  Timer? _timer;

  double _time = 0;

  @override
  void initState() {
    super.initState();

    _loadShader();

    _timer = Timer.periodic(
      widget.refreshRate,
      (_) => _captureBackground(),
    );
  }

  Future<void> _loadShader() async {
    final program =
        await ui.FragmentProgram.fromAsset(
      'shaders/reflective_glass.frag',
    );

    if (!mounted) return;

    setState(() {
      _shader = program.fragmentShader();
    });

    await _captureBackground();
  }

  Future<void> _captureBackground() async {
    if (!mounted) return;

    final boundary = _backgroundKey.currentContext
        ?.findRenderObject();

    if (boundary is! RenderRepaintBoundary) {
      return;
    }

    if (boundary.debugNeedsPaint) {
      return;
    }

    try {
      final image = await boundary.toImage(
        pixelRatio:
            MediaQuery.devicePixelRatioOf(context),
      );

      final oldImage = _backgroundImage;

      if (!mounted) {
        image.dispose();
        return;
      }

      setState(() {
        _backgroundImage = image;
        _time += 0.033;
      });

      oldImage?.dispose();
    } catch (_) {
      // The widget may not have been painted yet.
    }
  }

  @override
  void dispose() {
    _timer?.cancel();

    _backgroundImage?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        // fit: StackFit.expand,
        children: [

          // ----------------------------------------------------
          // BACKGROUND
          // ----------------------------------------------------

          RepaintBoundary(
            key: _backgroundKey,
            child: widget.background,
          ),

          // ----------------------------------------------------
          // GLASS
          // ----------------------------------------------------

          if (_shader != null &&
              _backgroundImage != null)
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(widget.radius),
              child: CustomPaint(
                painter: _ReflectiveGlassPainter(
                  shader: _shader!,
                  background:
                      _backgroundImage!,
                  distortion:
                      widget.distortion,
                  reflection:
                      widget.reflection,
                  edge:
                      widget.edge,
                  time:
                      _time,
                ),
                child: widget.child,
              ),
            )
          else
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(widget.radius),
              child: widget.child,
            ),
        ],
      ),
    );
  }
}

class _ReflectiveGlassPainter
    extends CustomPainter {

  final ui.FragmentShader shader;

  final ui.Image background;

  final double distortion;
  final double reflection;
  final double edge;
  final double time;

  _ReflectiveGlassPainter({
    required this.shader,
    required this.background,
    required this.distortion,
    required this.reflection,
    required this.edge,
    required this.time,
  });

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    // ----------------------------------------------------------
    // FLOAT UNIFORMS
    // ----------------------------------------------------------

    shader.setFloat(
      0,
      size.width,
    );

    shader.setFloat(
      1,
      size.height,
    );

    shader.setFloat(
      2,
      distortion,
    );

    shader.setFloat(
      3,
      reflection,
    );

    shader.setFloat(
      4,
      edge,
    );

    shader.setFloat(
      5,
      time,
    );

    // ----------------------------------------------------------
    // IMAGE SAMPLER
    // ----------------------------------------------------------

    shader.setImageSampler(
      0,
      background,
    );

    // ----------------------------------------------------------
    // DRAW
    // ----------------------------------------------------------

    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = shader,
    );
  }

  @override
  bool shouldRepaint(
    covariant _ReflectiveGlassPainter oldDelegate,
  ) {
    return oldDelegate.background != background ||
        oldDelegate.distortion != distortion ||
        oldDelegate.reflection != reflection ||
        oldDelegate.edge != edge ||
        oldDelegate.time != time;
  }
}