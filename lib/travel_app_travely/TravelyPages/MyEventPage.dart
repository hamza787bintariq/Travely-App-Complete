import 'package:flutter/material.dart';

class TravelyMyEventPage extends StatefulWidget {
  const TravelyMyEventPage({super.key});

  @override
  State<TravelyMyEventPage> createState() => _TravelyMyEventPageState();
}

class _TravelyMyEventPageState extends State<TravelyMyEventPage> {
  final List<Map<String, dynamic>> _events = [
    {
      "title": "Trip to Cox's Bazar",
      "date": "2025-10-05",
      "location": "Cox's Bazar, Bangladesh",
      "upcoming": true,
    },
    {
      "title": "Visit Istanbul",
      "date": "2025-08-20",
      "location": "Istanbul, Turkey",
      "upcoming": false,
    },
  ];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  DateTime? _selectedDate;

  // ➕ Add Event
  void _addEvent() {
    if (_titleController.text.trim().isEmpty ||
        _locationController.text.trim().isEmpty ||
        _selectedDate == null)
      return;

    setState(() {
      _events.add({
        "title": _titleController.text,
        "date": _selectedDate.toString().split(" ")[0],
        "location": _locationController.text,
        "upcoming": true,
      });
    });

    _titleController.clear();
    _locationController.clear();
    _selectedDate = null;
    Navigator.pop(context);
  }

  // 📅 Pick Date
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // ➕ Show BottomSheet
  void _showAddEventSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Add New Event",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Event Title",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: "Location",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedDate == null
                          ? "No date chosen"
                          : "Date: ${_selectedDate.toString().split(" ")[0]}",
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: const Text("Pick Date"),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _addEvent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Add Event"),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  // 🎨 Event Card
  Widget _buildEventCard(Map<String, dynamic> event) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: event["upcoming"] ? Colors.greenAccent : Colors.grey,
          child: Icon(
            event["upcoming"] ? Icons.event_available : Icons.history,
            color: Colors.black,
          ),
        ),
        title: Text(
          event["title"],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("${event["location"]}\n📅 ${event["date"]}"),
        isThreeLine: true,
        trailing: event["upcoming"]
            ? const Text(
                "Upcoming",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              )
            : const Text(
                "Past",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final upcomingEvents = _events.where((e) => e["upcoming"]).toList();
    final pastEvents = _events.where((e) => !e["upcoming"]).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Events"),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Text(
            "Upcoming Events",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...upcomingEvents.map((e) => _buildEventCard(e)),

          const SizedBox(height: 20),
          const Text(
            "Past Events",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...pastEvents.map((e) => _buildEventCard(e)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
        onPressed: _showAddEventSheet,
      ),
    );
  }
}
