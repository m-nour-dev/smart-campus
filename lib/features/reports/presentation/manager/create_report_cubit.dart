import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import '../../data/models/report_model.dart';
import '../../data/services/report_service.dart';
import 'create_report_state.dart';

class CreateReportCubit extends Cubit<CreateReportState> {
  final ReportService reportService;

  final bool isBroadcast;

  CreateReportCubit(
    this.reportService, {
    this.isBroadcast = false,
  }) : super(CreateReportInitial());

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedCategory = 'Sağlık';
  String selectedDepartment = 'IT';

  final List<File> selectedImages = [];

  double? lat;
  double? lng;

  void changeCategory(String value) {
    selectedCategory = value;
    emit(CreateReportCategoryChanged());
  }

  Future<void> pickCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) throw Exception("Location service disabled");

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception("Location permission denied forever");
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      lat = position.latitude;
      lng = position.longitude;

      emit(CreateReportLocationUpdated());
    } catch (e) {
      emit(CreateReportFailure("Konum alınamadı"));
    }
  }

  void addImage(File image) {
    selectedImages.add(image);
    emit(CreateReportImagesUpdated());
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
    emit(CreateReportImagesUpdated());
  }

  Future<void> submitReport() async {
    if (titleController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      emit(CreateReportFailure("Lütfen tüm alanları doldurun"));
      return;
    }

    emit(CreateReportLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final reportId = FirebaseFirestore.instance.collection('reports').doc().id;

      final List<String> imageUrls = [];

      for (final image in selectedImages) {
        final ref = FirebaseStorage.instance
            .ref()
            .child('reports')
            .child(reportId)
            .child('${DateTime.now().millisecondsSinceEpoch}.jpg');

        await ref.putFile(image);
        final url = await ref.getDownloadURL();
        imageUrls.add(url);
      }

      final report = ReportModel(
        id: reportId,
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        category: selectedCategory,
        department: selectedDepartment,
        userId: user.uid,
        status: 'open',
        createdAt: Timestamp.now(),
        images: imageUrls,
        lat: lat,
        lng: lng,

        isFromAdmin: isBroadcast,
        isEmergency: isBroadcast,
      );

      await reportService.createReport(report);

      emit(CreateReportSuccess());
    } catch (e) {
      emit(CreateReportFailure(e.toString()));
    }
  }

  @override
  Future<void> close() {
    titleController.dispose();
    descriptionController.dispose();
    return super.close();
  }
}