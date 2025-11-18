import 'package:flutter/material.dart';

void main() {
  runApp(const SmartHomeApp());
}

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Home Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class Device {
  String id;
  String name;
  String type;
  String room;
  bool isOn;
  IconData icon;
  double brightness;

  Device({
    required this.id,
    required this.name,
    required this.type,
    required this.room,
    this.isOn = false,
    required this.icon,
    this.brightness = 50.0,
  });
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Device> devices = [
    Device(
      id: '1',
      name: 'Living Room Light',
      type: 'Light',
      room: 'Living Room',
      isOn: true,
      icon: Icons.lightbulb,
      brightness: 75.0,
    ),
    Device(
      id: '2',
      name: 'Bedroom Fan',
      type: 'Fan',
      room: 'Bedroom',
      isOn: false,
      icon: Icons.air,
      brightness: 50.0,
    ),
    Device(
      id: '3',
      name: 'AC Unit',
      type: 'AC',
      room: 'Living Room',
      isOn: true,
      icon: Icons.ac_unit,
      brightness: 60.0,
    ),
    Device(
      id: '4',
      name: 'Security Camera',
      type: 'Camera',
      room: 'Front Door',
      isOn: true,
      icon: Icons.videocam,
    ),
    Device(
      id: '5',
      name: 'Kitchen Light',
      type: 'Light',
      room: 'Kitchen',
      isOn: false,
      icon: Icons.lightbulb_outline,
      brightness: 40.0,
    ),
    Device(
      id: '6',
      name: 'Garage Door',
      type: 'Door',
      room: 'Garage',
      isOn: false,
      icon: Icons.garage,
    ),
  ];

  void _toggleDevice(String id) {
    setState(() {
      final device = devices.firstWhere((d) => d.id == id);
      device.isOn = !device.isOn;
    });
  }

  void _updateDevice(Device updatedDevice) {
    setState(() {
      final index = devices.indexWhere((d) => d.id == updatedDevice.id);
      if (index != -1) {
        devices[index] = updatedDevice;
      }
    });
  }

  void _addDevice(Device newDevice) {
    setState(() {
      devices.add(newDevice);
    });
  }

  void _showAddDeviceDialog() {
    showDialog(
      context: context,
      builder: (context) => AddDeviceDialog(onAdd: _addDevice),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        title: const Text('Smart Home Dashboard'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.blue[700]),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: devices.length,
          itemBuilder: (context, index) {
            return DeviceCard(
              device: devices[index],
              onToggle: _toggleDevice,
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DeviceDetailsScreen(
                      device: devices[index],
                    ),
                  ),
                );
                if (result != null && result is Device) {
                  _updateDevice(result);
                }
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDeviceDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class DeviceCard extends StatefulWidget {
  final Device device;
  final Function(String) onToggle;
  final VoidCallback onTap;

  const DeviceCard({
    Key? key,
    required this.device,
    required this.onToggle,
    required this.onTap,
  }) : super(key: key);

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Card(
          color: widget.device.isOn ? Colors.blue[50] : Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  widget.device.icon,
                  size: 48,
                  color: widget.device.isOn ? Colors.blue[700] : Colors.grey,
                ),
                const SizedBox(height: 8),
                Text(
                  widget.device.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  widget.device.room,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Switch(
                  value: widget.device.isOn,
                  onChanged: (value) => widget.onToggle(widget.device.id),
                  activeTrackColor: Colors.blue[200],
                  activeColor: Colors.blue[700],
                ),
                Text(
                  widget.device.isOn
                      ? '${widget.device.type} is ON'
                      : '${widget.device.type} is OFF',
                  style: TextStyle(
                    fontSize: 12,
                    color: widget.device.isOn ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DeviceDetailsScreen extends StatefulWidget {
  final Device device;

  const DeviceDetailsScreen({Key? key, required this.device}) : super(key: key);

  @override
  State<DeviceDetailsScreen> createState() => _DeviceDetailsScreenState();
}

class _DeviceDetailsScreenState extends State<DeviceDetailsScreen> {
  late Device _device;

  @override
  void initState() {
    super.initState();
    _device = Device(
      id: widget.device.id,
      name: widget.device.name,
      type: widget.device.type,
      room: widget.device.room,
      isOn: widget.device.isOn,
      icon: widget.device.icon,
      brightness: widget.device.brightness,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_device.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context, _device),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: _device.isOn ? Colors.blue[50] : Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                _device.icon,
                size: 120,
                color: _device.isOn ? Colors.blue[700] : Colors.grey,
              ),
            ),
            const SizedBox(height: 32),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _device.name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _device.room,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: _device.isOn,
                          onChanged: (value) {
                            setState(() {
                              _device.isOn = value;
                            });
                          },
                          activeTrackColor: Colors.blue[200],
                          activeColor: Colors.blue[700],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _device.isOn ? Colors.green[50] : Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _device.isOn ? Icons.check_circle : Icons.cancel,
                            color: _device.isOn ? Colors.green : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Status: ${_device.isOn ? 'ON' : 'OFF'}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: _device.isOn ? Colors.green[700] : Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_device.type == 'Light' || _device.type == 'Fan' || _device.type == 'AC')
              Card(
                margin: const EdgeInsets.only(top: 16),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _device.type == 'Light'
                            ? 'Brightness'
                            : _device.type == 'Fan'
                            ? 'Speed'
                            : 'Temperature',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: _device.brightness,
                              min: 0,
                              max: 100,
                              divisions: 100,
                              label: '${_device.brightness.round()}%',
                              onChanged: _device.isOn
                                  ? (value) {
                                setState(() {
                                  _device.brightness = value;
                                });
                              }
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${_device.brightness.round()}%',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context, _device),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back to Dashboard'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddDeviceDialog extends StatefulWidget {
  final Function(Device) onAdd;

  const AddDeviceDialog({Key? key, required this.onAdd}) : super(key: key);

  @override
  State<AddDeviceDialog> createState() => _AddDeviceDialogState();
}

class _AddDeviceDialogState extends State<AddDeviceDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _roomController = TextEditingController();
  String _selectedType = 'Light';
  final List<String> _deviceTypes = ['Light', 'Fan', 'AC', 'Camera', 'Door', 'Thermostat'];

  IconData _getIconForType(String type) {
    switch (type) {
      case 'Light':
        return Icons.lightbulb;
      case 'Fan':
        return Icons.air;
      case 'AC':
        return Icons.ac_unit;
      case 'Camera':
        return Icons.videocam;
      case 'Door':
        return Icons.meeting_room;
      case 'Thermostat':
        return Icons.thermostat;
      default:
        return Icons.devices;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.add_circle, color: Colors.blue, size: 28),
                    const SizedBox(width: 8),
                    const Text(
                      'Add New Device',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Device Name',
                    prefixIcon: const Icon(Icons.devices),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter device name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedType,
                  decoration: InputDecoration(
                    labelText: 'Device Type',
                    prefixIcon: const Icon(Icons.category),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: _deviceTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(_getIconForType(type), size: 20),
                          const SizedBox(width: 8),
                          Text(type),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedType = value!;
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _roomController,
                  decoration: InputDecoration(
                    labelText: 'Room Name',
                    prefixIcon: const Icon(Icons.room),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter room name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final newDevice = Device(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              name: _nameController.text,
                              type: _selectedType,
                              room: _roomController.text,
                              isOn: false,
                              icon: _getIconForType(_selectedType),
                            );
                            widget.onAdd(newDevice);
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Add Device'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roomController.dispose();
    super.dispose();
  }
}