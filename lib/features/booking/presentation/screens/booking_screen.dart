import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/service_locator.dart';
import '../../../../domain/entities/announcement.dart';
import '../../../../domain/entities/booking.dart';
import '../../../../domain/repositories/booking_repository.dart';
import '../bloc/booking_bloc.dart';

class BookingScreen extends StatefulWidget {
  final Announcement announcement;

  const BookingScreen({super.key, required this.announcement});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _startDate;
  DateTime? _endDate;
  PaymentMethod _paymentMethod = PaymentMethod.mobileMoney;
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  late final BookingBloc _bookingBloc;

  @override
  void initState() {
    super.initState();
    _bookingBloc = BookingBloc(bookingRepository: sl());
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _messageController.dispose();
    _bookingBloc.close();
    super.dispose();
  }

  int get _totalDays {
    if (_startDate == null || _endDate == null) return 0;
    return _endDate!.difference(_startDate!).inDays + 1;
  }

  double get _totalPrice {
    return widget.announcement.price * _totalDays;
  }

  double get _caution {
    return widget.announcement.caution ?? (widget.announcement.price * AppConstants.defaultCautionMultiplier);
  }

  double get _serviceFee {
    return _totalPrice * AppConstants.commissionRate;
  }

  double get _totalAmount {
    return _totalPrice + _caution + _serviceFee;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bookingBloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Réserver'),
        ),
        body: BlocConsumer<BookingBloc, BookingState>(
          listener: (context, state) {
            if (state is BookingCreated) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Réservation créée avec succès!'),
                  backgroundColor: AppColors.success,
                ),
              );
              Navigator.pushReplacementNamed(context, '/booking-success', arguments: state.booking);
            } else if (state is BookingError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.shimmerBase,
                            ),
                            child: widget.announcement.mainImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      widget.announcement.mainImage!,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : const Icon(Icons.image, color: AppColors.textSecondary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.announcement.title, style: AppTextStyles.h4, maxLines: 2),
                                const SizedBox(height: 4),
                                Text('${widget.announcement.price.toStringAsFixed(0)} FCA/jour', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Sélectionnez les dates', style: AppTextStyles.h4),
                  const SizedBox(height: 12),
                  TableCalendar(
                    firstDay: DateTime.now(),
                    lastDay: DateTime.now().add(const Duration(days: 365)),
                    focusedDay: _startDate ?? DateTime.now(),
                    selectedDayPredicate: (day) {
                      if (_startDate == null) return false;
                      if (_endDate == null) return isSameDay(day, _startDate);
                      return day.isAfter(_startDate!.subtract(const Duration(days: 1))) && 
                             day.isBefore(_endDate!.add(const Duration(days: 1)));
                    },
                    rangeStartDay: _startDate,
                    rangeEndDay: _endDate,
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        if (_startDate == null || (_startDate != null && _endDate != null)) {
                          _startDate = selectedDay;
                          _endDate = null;
                        } else if (selectedDay.isAfter(_startDate!)) {
                          _endDate = selectedDay;
                        } else {
                          _startDate = selectedDay;
                          _endDate = null;
                        }
                      });
                    },
                    calendarStyle: CalendarStyle(
                      selectedDecoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                      todayDecoration: BoxDecoration(color: AppColors.primaryLight.withOpacity(0.5), shape: BoxShape.circle),
                      rangeHighlightColor: AppColors.primaryLight.withOpacity(0.3),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Mode de paiement', style: AppTextStyles.h4),
                  const SizedBox(height: 12),
                  ...AppConstants.paymentMethods.entries.map((entry) {
                    return RadioListTile<PaymentMethod>(
                      value: PaymentMethod.values.firstWhere((e) => e.name == entry.key),
                      groupValue: _paymentMethod,
                      onChanged: (value) => setState(() => _paymentMethod = value!),
                      title: Text(entry.value),
                      secondary: Icon(
                        entry.key == 'mobile_money' ? Icons.phone_android :
                        entry.key == 'card' ? Icons.credit_card :
                        entry.key == 'cash' ? Icons.money : Icons.account_balance,
                      ),
                    );
                  }),
                  if (_paymentMethod == PaymentMethod.mobileMoney) ...[
                    const SizedBox(height: 16),
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Numéro Mobile Money',
                        hintText: '+241 XX XXX XX XX',
                        prefixIcon: Icon(Icons.phone),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  TextField(
                    controller: _messageController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Message (optionnel)',
                      hintText: 'Ajouter un message au propriétaire...',
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Récapitulatif', style: AppTextStyles.h4),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildPriceRow('Prix journalier', '${widget.announcement.price.toStringAsFixed(0)} FCA'),
                          _buildPriceRow('Nombre de jours', '$_totalDays'),
                          _buildPriceRow('Sous-total', '${_totalPrice.toStringAsFixed(0)} FCA'),
                          _buildPriceRow('Caution', '${_caution.toStringAsFixed(0)} FCA'),
                          _buildPriceRow('Frais de service', '${_serviceFee.toStringAsFixed(0)} FCA'),
                          const Divider(),
                          _buildPriceRow('Total', '${_totalAmount.toStringAsFixed(0)} FCA', isTotal: true),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state is BookingLoading || _startDate == null || _endDate == null
                          ? null
                          : () {
                              final booking = Booking(
                                id: '',
                                announcementId: widget.announcement.id,
                                announcementTitle: widget.announcement.title,
                                announcementImage: widget.announcement.mainImage,
                                renterId: '',
                                renterName: '',
                                renterPhone: _phoneController.text,
                                ownerId: widget.announcement.ownerId,
                                ownerName: widget.announcement.ownerName,
                                ownerPhone: '',
                                startDate: _startDate!,
                                endDate: _endDate!,
                                pricePerDay: widget.announcement.price,
                                totalDays: _totalDays,
                                totalPrice: _totalPrice,
                                caution: _caution,
                                serviceFee: _serviceFee,
                                totalAmount: _totalAmount,
                                paymentMethod: _paymentMethod,
                                message: _messageController.text.isNotEmpty ? _messageController.text : null,
                                createdAt: DateTime.now(),
                              );
                              _bookingBloc.add(CreateBooking(booking: booking));
                            },
                      child: state is BookingLoading
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : Text('Confirmer la réservation'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: isTotal ? AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold) : AppTextStyles.bodyMedium),
          Text(value, style: isTotal ? AppTextStyles.h4.copyWith(color: AppColors.primary) : AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}