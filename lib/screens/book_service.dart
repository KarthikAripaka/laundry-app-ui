import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../providers/offers_provider.dart';

class BookServiceScreen extends StatefulWidget {
  const BookServiceScreen({super.key});

  @override
  State<BookServiceScreen> createState() => _BookServiceScreenState();
}

class _BookServiceScreenState extends State<BookServiceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  final _contactCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _pinCtrl.dispose();
    _contactCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext ctx, BookingProvider prov) async {
    final now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: ctx,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) prov.setDate(picked);
  }

  Future<void> _pickTime(BuildContext ctx, BookingProvider prov) async {
    final TimeOfDay? picked = await showTimePicker(
      context: ctx,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) prov.setTime(picked);
  }

  @override
  Widget build(BuildContext context) {
    final bookingProv = Provider.of<BookingProvider>(context);
    final offersProv = Provider.of<OffersProvider>(context, listen: false);
    final selected = offersProv.selectedOffer;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Service'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _pickDate(context, bookingProv),
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Pickup Date *',
                            hintText: bookingProv.date == null
                                ? 'DD/MM/YYYY'
                                : DateFormat('dd/MM/yyyy')
                                    .format(bookingProv.date!),
                            suffixIcon: const Icon(Icons.calendar_today),
                          ),
                          validator: (_) =>
                              bookingProv.date == null ? 'Select date' : null,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _pickTime(context, bookingProv),
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Time *',
                            hintText: bookingProv.time == null
                                ? 'HH:MM'
                                : bookingProv.time!.format(context),
                            suffixIcon: const Icon(Icons.access_time),
                          ),
                          validator: (_) =>
                              bookingProv.time == null ? 'Select time' : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text('Pickup Address*',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _addressCtrl,
                decoration: const InputDecoration(
                    labelText: 'No, Street Name, Landmarks'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter address' : null,
                onChanged: (v) => bookingProv.setAddress(v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cityCtrl,
                decoration: const InputDecoration(labelText: 'City, Area'),
                onChanged: (v) => bookingProv.setCity(v),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _stateCtrl,
                      decoration: const InputDecoration(labelText: 'State'),
                      onChanged: (v) => bookingProv.setStateVal(v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _pinCtrl,
                      decoration: const InputDecoration(labelText: 'Pin code'),
                      keyboardType: TextInputType.number,
                      onChanged: (v) => bookingProv.setPin(v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Location Type'),
              Row(
                children: ['Home', 'Office', 'Other'].map((t) {
                  return Expanded(
                    child: RadioListTile(
                      title: Text(t),
                      value: t,
                      groupValue: bookingProv.locationType,
                      onChanged: (val) => bookingProv.setLocationType(val!),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _contactCtrl,
                decoration: const InputDecoration(
                    labelText: 'Contact Details (Optional)',
                    prefixText: '+91 '),
                keyboardType: TextInputType.phone,
                onChanged: (v) => bookingProv.setContact(v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteCtrl,
                decoration: const InputDecoration(
                    labelText: 'Add note',
                    hintText: 'Message for delivery person'),
                maxLines: 3,
                onChanged: (v) => bookingProv.setNote(v),
              ),
              const SizedBox(height: 18),
              if (selected != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          child:
                              Text('${selected.title} • ${selected.subtitle}')),
                      Text(selected.price,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (!bookingProv.validateAll()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Please fill required fields')),
                      );
                      return;
                    }

                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Confirm Booking'),
                        content: Text(
                          'Pickup: ${bookingProv.date != null ? DateFormat('dd/MM/yyyy').format(bookingProv.date!) : ''} '
                          '${bookingProv.time != null ? bookingProv.time!.format(context) : ''}\n'
                          'Address: ${bookingProv.address}\n'
                          'Contact: ${bookingProv.contact}',
                        ),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cancel')),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Booking submitted')));
                              bookingProv.reset();
                              Navigator.pop(context);
                            },
                            child: const Text('Confirm'),
                          )
                        ],
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48)),
                child: const Text('Next'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
