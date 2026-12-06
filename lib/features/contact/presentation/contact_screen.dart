import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kasih/core/utils/constant.dart';
import 'package:kasih/routers/route_paths/contact_route_paths.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0.0,
        title: Text(
          AppConstant.CONTACT,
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
                      'assets/images/undraw_doctors_hwty.svg',
                    ),
                  ),
                  SizedBox(height: 20),
                  Card(
                    child: ListTile(
                      onTap: () {
                        context.push(
                          ContactRoutePaths.healthWorkers.fullPath,
                          extra: {'name': 'Tenaga Kesehatan'},
                        );
                      },
                      leading: Icon(
                        Icons.medical_services_rounded,
                        color: Theme.of(context).primaryColor,
                        size: 30,
                      ),
                      title: Text('Tenaga Kesehatan'),
                    ),
                  ),
                  Card(
                    child: ListTile(
                      onTap: () {
                        context.push(
                          ContactRoutePaths.clinics.fullPath,
                          extra: {'name': 'Klinik'},
                        );
                      },
                      leading: Icon(
                        Icons.local_hospital_rounded,
                        color: Theme.of(context).primaryColor,
                        size: 30,
                      ),
                      title: Text('Klinik'),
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
