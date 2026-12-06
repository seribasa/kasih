import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';
import 'package:kasih/features/vaccination/data/models/appointment_model.dart';
import 'package:kasih/features/vaccination/data/models/appointment_payment_entity.dart';
import 'package:kasih/features/vaccination/data/repositories/appointment_repository.dart';

part 'appointment_event.dart';
part 'appointment_state.dart';

@injectable
class AppointmentBloc extends Bloc<AppointmentEvent, AppointmentState> {
  final AppointmentRepository appointmentRepository;

  AppointmentBloc(this.appointmentRepository) : super(AppointmentState()) {
    on<LoadAppointmentsEvent>(_onLoadAppointments);
    on<LoadAppointmentEvent>(_onLoadAppointment);
    on<CreateAppointmentEvent>(_onCreateAppointment);
    on<UpdateAppointmentEvent>(_onUpdateAppointment);
    on<ChangeSortCriteriaEvent>(_onChangeSortCriteria);
  }

  Future<void> _onLoadAppointments(LoadAppointmentsEvent event, Emitter<AppointmentState> emit) async {
    emit(
      state.copyWith(statusGetAppointments: FormzSubmissionStatus.inProgress),
    );
    try {
      final appointments = await appointmentRepository.getAppointments(
        userId: event.userId,
        sortCriteria: state.sortCriteria,
      );
      emit(
        state.copyWith(
          statusGetAppointments: FormzSubmissionStatus.success,
          getAppointments: appointments,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          statusGetAppointments: FormzSubmissionStatus.failure,
          errorMessage: 'Gagal memuat data janji',
        ),
      );
    }
  }

  Future<void> _onCreateAppointment(CreateAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(state.copyWith(statusSubmit: FormzSubmissionStatus.inProgress));
    try {
      final appointment = event.appointment;
      final result = await appointmentRepository.setAppointment(appointment);
      emit(
        state.copyWith(
          statusSubmit: FormzSubmissionStatus.success,
          appointmentWithOrder: result,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          statusSubmit: FormzSubmissionStatus.failure,
          errorMessage: 'Gagal membuat janji',
        ),
      );
    }
  }

  Future<void> _onUpdateAppointment(UpdateAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(state.copyWith(statusSubmit: FormzSubmissionStatus.inProgress));
    try {
      final appointment = event.appointment;
      final result = await appointmentRepository.updateAppointment(appointment);
      emit(
        state.copyWith(
          statusSubmit: FormzSubmissionStatus.success,
          appointmentWithOrder: AppointmentOrderEntity(appointment: result),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          statusSubmit: FormzSubmissionStatus.failure,
          errorMessage: 'Gagal mengubah janji',
        ),
      );
    }
  }

  Future<void> _onLoadAppointment(LoadAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(
      state.copyWith(statusGetAppointment: FormzSubmissionStatus.inProgress),
    );
    try {
      final appointment = await appointmentRepository.getAppointment(
        id: event.id,
      );
      emit(
        state.copyWith(
          statusGetAppointment: FormzSubmissionStatus.success,
          getAppointmentWithOrder: appointment,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          statusGetAppointment: FormzSubmissionStatus.failure,
          errorMessage: 'Gagal memuat data janji',
        ),
      );
    }
  }

  Future<void> _onChangeSortCriteria(
    ChangeSortCriteriaEvent event,
    Emitter<AppointmentState> emit,
  ) async {
    emit(state.copyWith(sortCriteria: event.sortCriteria));
  }
}
