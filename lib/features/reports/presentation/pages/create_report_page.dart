import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/report_app_bar.dart';
import '../widgets/report_category_field.dart';
import '../widgets/report_text_field.dart';
import '../widgets/report_location_section.dart';
import '../widgets/report_image_picker.dart';
import '../widgets/submit_report_button.dart';

import '../manager/create_report_cubit.dart';
import '../manager/create_report_state.dart';

import '../../data/services/report_service.dart';

import 'package:smart_campus/panels/admin/presentation/widgets/admin_broadcast_Banner.dart';

class CreateReportPage extends StatelessWidget {
  final bool isBroadcast;

  const CreateReportPage({
    super.key,
    this.isBroadcast = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CreateReportCubit(
        ReportService(),
        isBroadcast: isBroadcast,
      ),
      child: BlocListener<CreateReportCubit, CreateReportState>(
        listener: (context, state) {
          if (state is CreateReportSuccess) {
            Navigator.pop(context);
          }

          if (state is CreateReportFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Builder(
          builder: (context) {
            final cubit = context.read<CreateReportCubit>();

            return Scaffold(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              body: SafeArea(
                child: Column(
                  children: [
                    const ReportAppBar(),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isBroadcast) ...[
                              AdminBroadcastBanner(
                                onTap: () {},
                              ),
                              const SizedBox(height: 18),

                             

                              const SizedBox(height: 20),
                            ] else ...[
                              const ReportCategoryField(),
                              const SizedBox(height: 20),
                            ],

                            ReportTextField(
                              label: 'Başlık',
                              hint: isBroadcast
                                  ? 'Örn: Kampüs Acil Duyuru'
                                  : 'Örn: Kütüphane Girişi Kaygan Zemin',
                              controller: cubit.titleController,
                            ),

                            const SizedBox(height: 20),

                            ReportTextField(
                              label: 'Açıklama',
                              hint: 'Detaylı bilgi giriniz...',
                              maxLines: 5,
                              controller: cubit.descriptionController,
                            ),

                            const SizedBox(height: 24),

                            const ReportLocationSection(),

                            const SizedBox(height: 24),

                            ReportImagePicker(),

                            const SizedBox(height: 32),

                            const SubmitReportButton(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}