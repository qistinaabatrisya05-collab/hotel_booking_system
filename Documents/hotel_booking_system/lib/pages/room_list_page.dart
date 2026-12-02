import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 600;
  String selectedRoomType = 'All';

  final List<String> roomTypes = ['All', 'Standard', 'Deluxe', 'Suite'];

  final Map<String, bool> facilities = {
    'Wi-Fi': true,
    'Breakfast': true,
    'Parking': false,
    'Swimming Pool': false,
  };

  // Fixed: Added Map<String, dynamic> as the List data type.
  final List<Map<String, dynamic>> rooms = [
    {
      'name': 'Garden Standard Room',
      'type': 'Standard',
      'price': 220.0,
      'image': 'https://images.unsplash.com/photo-1611892440504-42a792e24d32?auto=format&fit=crop&w=800&q=80',
      'summary': 'Cozy queen room facing the courtyard.',
      'details': '28 sqm • Queen bed • Free Wi-Fi • Work desk • Rain shower.',
      'expanded': false,
    },
    {
      'name': 'Terracotta Deluxe King',
      'type': 'Deluxe',
      'price': 360.0,
      'image': 'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=800&q=80',
      'summary': 'Spacious king room with balcony and breakfast.',
      'details': '40 sqm • King bed • Balcony • Breakfast & Wi-Fi included.',
      'expanded': true,
    },
    {
      'name': 'Sanctuary Pool Suite',
      'type': 'Suite',
      'price': 580.0,
      'image': 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80',
      'summary': 'Suite with lounge area and pool access.',
      'details': '62 sqm • King bed + lounge • Swimming pool & parking access.',
      'expanded': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final visibleRooms = rooms.where((room) {
      final matchesType =
          selectedRoomType == 'All' || room['type'] == selectedRoomType;

      final matchesPrice = (room['price'] as double) <= maxPrice;

      return matchesType && matchesPrice;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Rooms & Filters')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRICE FILTER
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Price Preference',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'Max RM ${maxPrice.round()} / night',
                          style: const TextStyle(
                            color: AppTheme.accentTerracotta,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: maxPrice,
                      min: 150,
                      max: 700,
                      divisions: 11,
                      activeColor: AppTheme.accentTerracotta,
                      label: 'RM ${maxPrice.round()}',
                      onChanged: (value) {
                        setState(() {
                          maxPrice = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ROOM TYPE FILTER
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Room Type',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    RadioGroup<String>(
                      groupValue: selectedRoomType,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedRoomType = value;
                          });
                        }
                      },
                      child: Column(
                        children: roomTypes.map((type) {
                          return RadioListTile<String>(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(type),
                            value: type,
                            activeColor: AppTheme.primaryPine,
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ADDITIONAL FACILITIES
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Additional Facilities',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    ...facilities.keys.map((facility) {
                      return CheckboxListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(facility),
                        value: facilities[facility],
                        activeColor: AppTheme.primaryPine,
                        onChanged: (checked) {
                          setState(() {
                            facilities[facility] = checked ?? false;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // AVAILABLE ROOMS TITLE
            const Text(
              'Available Rooms',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),

            const SizedBox(height: 10),

            // ROOM LIST
            ...visibleRooms.map((room) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ROOM IMAGE
                      SizedBox(
                        height: 145,
                        width: double.infinity,
                        child: Image.network(
                          room['image'] as String,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(Icons.bed_outlined, size: 40),
                            );
                          },
                        ),
                      ),

                      // ROOM INFORMATION
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    room['name'] as String,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  'RM ${(room['price'] as double).round()}/night',
                                  style: const TextStyle(
                                    color: AppTheme.accentTerracotta,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 4),

                            Text(
                              '${room['type']} • ${room['summary']}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // EXPANDABLE ROOM DETAILS
                      ExpansionPanelList(
                        elevation: 0,
                        expandedHeaderPadding: EdgeInsets.zero,
                        expansionCallback: (index, isExpanded) {
                          setState(() {
                            room['expanded'] = isExpanded;
                          });
                        },
                        children: [
                          ExpansionPanel(
                            canTapOnHeader: true,
                            isExpanded: room['expanded'] as bool,
                            backgroundColor: AppTheme.cardWhite,

                            headerBuilder: (context, isExpanded) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                child: Text(
                                  'Room Facilities & Details',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              );
                            },

                            body: Padding(
                              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                              child: Text(
                                room['details'] as String,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),

            // EMPTY ROOM MESSAGE
            if (visibleRooms.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'No rooms available for your selected filters.',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
