import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kasih/core/utils/constant.dart';
import 'package:kasih/routers/route_paths/vaccination_route_paths.dart';

class VaccinationScreen extends StatelessWidget {
  const VaccinationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0.0,
        title: Text(
          AppConstant.VACCINATION,
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SizedBox.expand(
        child: ColoredBox(
          color: Colors.black,
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            elevation: 0,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 150,
                    child: SvgPicture.asset(
                      'assets/images/undraw_medical_care_movn.svg',
                      semanticsLabel: 'Ilustrasi layanan vaksinasi',
                    ),
                  ),
                  SizedBox(height: 20),
                  Card(
                    child: ListTile(
                      onTap: () {
                        context.push(
                          VaccinationRoutePaths.chooseChildVaccination.fullPath,
                        );
                      },
                      leading: Icon(
                        Icons.medical_services_outlined,
                        color: Theme.of(context).primaryColor,
                        size: 30,
                      ),
                      title: Text('Vaksinasi'),
                    ),
                  ),
                  Card(
                    child: ListTile(
                      onTap: () {
                        context.push(
                          VaccinationRoutePaths.appointmentVaccination.fullPath,
                        );
                      },
                      leading: Icon(
                        Icons.list_rounded,
                        color: Theme.of(context).primaryColor,
                        size: 30,
                      ),
                      title: Text('Daftar Janji'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
