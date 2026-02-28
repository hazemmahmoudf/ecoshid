import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:ecoshid/core/constants/app_colors.dart';

class PerformanceGauge extends StatelessWidget {
  const PerformanceGauge({super.key, required this.value});
  final double value;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      // عشان يمنع التمدد الأفقي ويخلي القوس شبه الصورة
      aspectRatio: 2, // جرّبي 2.0 - 2.4 حسب المساحة المتاحة
      child: SfRadialGauge(
        axes: [
          RadialAxis(
            minimum: 0,
            maximum: 100,
            startAngle: 180,
            endAngle: 360,
            showTicks: false,
            showLabels: false,
            // صغّري/كبّري القوس جوا المساحة
            radiusFactor: 2,
            // القيمه 0.9 أو 1.0 بتنزل القوس لتحت (0.5 هي الوسط)
            centerY: 0.95,
            axisLineStyle: const AxisLineStyle(
              thicknessUnit: GaugeSizeUnit.factor,
              thickness: 0.22, 
              cornerStyle: CornerStyle.bothCurve,
              color: Colors.transparent,
            ),
            ranges: [
              GaugeRange(
                startValue: 0,
                endValue: 33,
                color: const Color(0xFFE53935),
                startWidth: 0.22,
                endWidth: 0.22,
                sizeUnit: GaugeSizeUnit.factor,
              ),
              GaugeRange(
                startValue: 33,
                endValue: 66,
                color: const Color(0xFFFFEB3B),
                startWidth: 0.22,
                endWidth: 0.22,
                sizeUnit: GaugeSizeUnit.factor,
              ),
              GaugeRange(
                startValue: 66,
                endValue: 100,
                color: const Color(0xFF43A047),
                startWidth: 0.22,
                endWidth: 0.22,
                sizeUnit: GaugeSizeUnit.factor,
              ),
            ],
            pointers: [
                NeedlePointer(
                value: value.clamp(0, 100),
                enableAnimation: true,
                animationType: AnimationType.easeOutBack,
                needleColor: AppColors.background2Color,
                needleStartWidth: 0,
                needleEndWidth: 10,
                needleLength: 0.89,
                knobStyle:const KnobStyle(
                  knobRadius: 0.055,                 
                  sizeUnit: GaugeSizeUnit.factor,
                  color: AppColors.background2Color,  
                  borderColor: AppColors.background2Color,
                  borderWidth: 0,
                ),

              ),
            ], ),
        
        ],
      ),
    );
  }
}