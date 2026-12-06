import 'package:kasih/features/healthy_book/data/models/checkup_model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:math_expressions/math_expressions.dart';

class HeadCircumferenceChartDataBoy {
  //method lineChartBarData of y = 0,00000721x5 - 0,00055096x4 + 0,01688394x3 - 0,27192347x2 + 2,63126903x + 37,78553641
  List<FlSpot> listDataLine1() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000721);
      final Number const2 = Number(0.00055096);
      final Number const3 = Number(0.01688394);
      final Number const4 = Number(0.27192347);
      final Number const5 = Number(2.63126903);
      final Number const6 = Number(37.78553641);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }

    return list;
  }

  //method lineChartBarData of y = 0,00000819x5 - 0,00061770x4 + 0,01854033x3 - 0,28971686x2 + 2,69602649x + 36,49431684
  List<FlSpot> listDataLine2() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000819);
      final Number const2 = Number(0.00061770);
      final Number const3 = Number(0.01854033);
      final Number const4 = Number(0.28971686);
      final Number const5 = Number(2.69602649);
      final Number const6 = Number(36.49431684);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }
    return list;
  }

  //method lineChartBarData of y = 0,00000906x5 - 0,00067693x4 + 0,02002894x3 - 0,30609367x2 + 2,75838731x + 35,19629667
  List<FlSpot> listDataLine3() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000906);
      final Number const2 = Number(0.00067693);
      final Number const3 = Number(0.02002894);
      final Number const4 = Number(0.30609367);
      final Number const5 = Number(2.75838731);
      final Number const6 = Number(35.19629667);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }
    return list;
  }

  //method lineChartBarData of y = 0,00000973x5 - 0,00071813x4 + 0,02095051x3 - 0,31507558x2 + 2,78335970x + 33,94425959
  List<FlSpot> listDataLine4() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000973);
      final Number const2 = Number(0.00071813);
      final Number const3 = Number(0.02095051);
      final Number const4 = Number(0.31507558);
      final Number const5 = Number(2.78335970);
      final Number const6 = Number(33.94425959);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }
    return list;
  }

  //method lineChartBarData of y = 0,00000977x5 - 0,00071947x4 + 0,02098946x3 - 0,31613969x2 + 2,78348667x + 32,73469469
  List<FlSpot> listDataLine5() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000977);
      final Number const2 = Number(0.00071947);
      final Number const3 = Number(0.02098946);
      final Number const4 = Number(0.31613969);
      final Number const5 = Number(2.78348667);
      final Number const6 = Number(32.73469469);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }
    return list;
  }

  //method lineChartBarData of y = 0,00001121x5 - 0,00081471x4 + 0,02326989x3 - 0,33948538x2 + 2,86775428x + 31,40958799
  List<FlSpot> listDataLine6() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00001121);
      final Number const2 = Number(0.00081471);
      final Number const3 = Number(0.02326989);
      final Number const4 = Number(0.33948538);
      final Number const5 = Number(2.86775428);
      final Number const6 = Number(31.40958799);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }
    return list;
  }

  //method lineChartBarData of y = 0,00001113x5 - 0,00081778x4 + 0,02355179x3 - 0,34454875x2 + 2,88741952x + 30,15595154
  List<FlSpot> listDataLine7() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00001113);
      final Number const2 = Number(0.00081778);
      final Number const3 = Number(0.02355179);
      final Number const4 = Number(0.34454875);
      final Number const5 = Number(2.88741952);
      final Number const6 = Number(30.15595154);
      final exp = const1 * Power(x, 5) -
          const2 * Power(x, 4) +
          const3 * Power(x, 3) -
          const4 * Power(x, 2) +
          const5 * x +
          const6;
      final double yvalue = exp.evaluate(EvaluationType.REAL, cm);
      list.add(FlSpot(i.toDouble(), double.parse(yvalue.toStringAsFixed(2))));
    }
    return list;
  }

  //method data pasien
  List<FlSpot> listDataPasienLine(List<CheckupModel> listData) {
    final List<FlSpot> list = [];
    for (int i = 1; i <= listData.length; i++) {
      list.add(
        FlSpot(i.toDouble(), listData[i - 1].lingkarKepala?.toDouble() ?? 0.0),
      );
    }
    return list;
  }
}
