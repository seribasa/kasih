import 'package:fl_chart/fl_chart.dart';
import 'package:kasih/features/healthy_book/data/models/checkup_model.dart';
import 'package:math_expressions/math_expressions.dart';

class HeadCircumferenceChartDataGirl {
  //method lineChartBarData of y = 0,00000818x5 - 0,00061260x4 + 0,01816480x3 - 0,27842781x2 + 2,53981612x + 33,44617271
  List<FlSpot> listDataLine1() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000818);
      final Number const2 = Number(0.00061260);
      final Number const3 = Number(0.01816480);
      final Number const4 = Number(0.27842781);
      final Number const5 = Number(2.53981612);
      final Number const6 = Number(33.44617271);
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

  //method lineChartBarData of y = 0,00000767x5 - 0,00058298x4 + 0,01765221x3 - 0,27850528x2 + 2,62746400x + 37,06022569R² = 0,99976359
  List<FlSpot> listDataLine2() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000767);
      final Number const2 = Number(0.00058298);
      final Number const3 = Number(0.01765221);
      final Number const4 = Number(0.27850528);
      final Number const5 = Number(2.62746400);
      final Number const6 = Number(37.06022569);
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

  //method lineChartBarData of y = 0,00000838x5 - 0,00062466x4 + 0,01849628x3 - 0,28462621x2 + 2,62032518x + 35,84568666
  List<FlSpot> listDataLine3() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000838);
      final Number const2 = Number(0.00062466);
      final Number const3 = Number(0.01849628);
      final Number const4 = Number(0.28462621);
      final Number const5 = Number(2.62032518);
      final Number const6 = Number(35.84568666);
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

  //method lineChartBarData of y = 0,00000911x5 - 0,00067119x4 + 0,01952798x3 - 0,29314885x2 + 2,62238884x + 34,61361672
  List<FlSpot> listDataLine4() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000911);
      final Number const2 = Number(0.00067119);
      final Number const3 = Number(0.01952798);
      final Number const4 = Number(0.29314885);
      final Number const5 = Number(2.62238884);
      final Number const6 = Number(34.61361672);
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

  //method lineChartBarData of y = 0,00000847x5 - 0,00062752x4 + 0,01836595x3 - 0,27725656x2 + 2,49592593x + 32,27184983
  List<FlSpot> listDataLine5() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000847);
      final Number const2 = Number(0.00062752);
      final Number const3 = Number(0.01836595);
      final Number const4 = Number(0.27725656);
      final Number const5 = Number(2.49592593);
      final Number const6 = Number(32.27184983);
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

  //method lineChartBarData of y = 0,00000955x5 - 0,00069062x4 + 0,01965735x3 - 0,28787021x2 + 2,51369006x + 30,98830812
  List<FlSpot> listDataLine6() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000955);
      final Number const2 = Number(0.00069062);
      final Number const3 = Number(0.01965735);
      final Number const4 = Number(0.28787021);
      final Number const5 = Number(2.51369006);
      final Number const6 = Number(30.98830812);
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

  //method lineChartBarData of y = 0,00000955x5 - 0,00069061x4 + 0,01961847x3 - 0,28582585x2 + 2,47565050x + 29,79702364
  List<FlSpot> listDataLine7() {
    final List<FlSpot> list = [];
    for (int i = 1; i <= 24; i++) {
      final Variable x = Variable('x');
      final xValue = Number(i);
      final ContextModel cm = ContextModel()..bindVariable(x, xValue);
      final Number const1 = Number(0.00000955);
      final Number const2 = Number(0.00069061);
      final Number const3 = Number(0.01961847);
      final Number const4 = Number(0.28582585);
      final Number const5 = Number(2.47565050);
      final Number const6 = Number(29.79702364);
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
