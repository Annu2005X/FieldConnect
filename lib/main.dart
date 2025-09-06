import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';
import 'dart:ui';

void main() {
  runApp(const EngineerPortalApp());
}

class EngineerPortalApp extends StatelessWidget {
  const EngineerPortalApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Space Grotesk'),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 253, 253, 253),
                    Color.fromARGB(255, 255, 255, 255),
                    Color(0xFFECECFF)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 600,
              decoration: BoxDecoration(
                color:
                    const Color.fromARGB(255, 255, 255, 255).withOpacity(0.4),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -200,
            right: -200,
            child: Container(
              height: 600,
              width: 600,
              decoration: BoxDecoration(
                color:
                    const Color.fromARGB(255, 255, 255, 255).withOpacity(0.4),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 250,
                      child: VideoPlayerWidget(),
                    ),
                    const SizedBox(height: 34),
                    const Text(
                      'Engineer Portal Access',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Welcome back, please login to your account',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Engineer ID',
                              prefixIcon: const Icon(FontAwesomeIcons.userCog,
                                  size: 18),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon:
                                  const Icon(FontAwesomeIcons.lock, size: 18),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const HomeScreen()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color.fromARGB(255, 12, 55, 90),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text(
                              'Login',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(
      'assets/video.mp4',
    )..initialize().then((_) {
        setState(() {
          _controller.play();
          _controller.setLooping(true);
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          )
        : const Center(child: CircularProgressIndicator());
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  List<Map<String, dynamic>> tasks = [
    {
      "type": "Installation",
      "status": "Pending",
      "customerName": "Kishore",
      "customerAddress": "VIT Chennai Campus, Vandalur-Kelambakkam Road",
      "latitude": 12.84081,
      "longitude": 80.15334,
      "startTime": null,
      "endTime": null,
      "reachedLocation": false,
    },
  ];

  List<Map<String, dynamic>> completedTasks = [];

  void updateTaskStatus(String status, int index) {
    setState(() {
      final task = tasks[index];
      task['status'] = status;
      if (status == "Completed") {
        task['endTime'] = DateTime.now();
        completedTasks.add(task);
        tasks.removeAt(index);
      }
    });
  }

  late final List<Widget> screens = [
    ParentPage(
      tasks: tasks,
      updateTaskStatus: updateTaskStatus,
    ),
    PreviousTasksPage(
      completedTasks: completedTasks,
    ),
    const EmployeeInfoPage(),
  ];

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 6),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color.fromARGB(255, 14, 43, 97),
                      Color.fromARGB(255, 32, 52, 66),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _currentPage == 0
                      ? "Assigned Tasks"
                      : _currentPage == 1
                          ? "Previous Tasks"
                          : "Employee Info",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 14, 43, 97),
                Color.fromARGB(255, 219, 223, 226),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: const Text("Kishore Kumar M"),
                accountEmail: const Text("Kishore@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  child: ClipOval(
                    child: Image.asset(
                      "assets/12.jpg",
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.assignment, color: Colors.white),
                title: const Text("Assigned Tasks",
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  setState(() {
                    _currentPage = 0;
                    _pageController.jumpToPage(_currentPage);
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.history, color: Colors.white),
                title: const Text("Previous Tasks",
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  setState(() {
                    _currentPage = 1;
                    _pageController.jumpToPage(_currentPage);
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.business, color: Colors.white),
                title: const Text("Employee Info",
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  setState(() {
                    _currentPage = 2;
                    _pageController.jumpToPage(_currentPage);
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 14, 43, 97),
              Color.fromARGB(255, 198, 231, 231),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: PageView(
          controller: _pageController,
          onPageChanged: _onPageChanged,
          children: screens,
        ),
      ),
    );
  }
}

class ParentPage extends StatefulWidget {
  final List<Map<String, dynamic>> tasks;
  final Function(String, int) updateTaskStatus;

  const ParentPage({
    Key? key,
    required this.tasks,
    required this.updateTaskStatus,
  }) : super(key: key);

  @override
  _ParentPageState createState() => _ParentPageState();
}

class _ParentPageState extends State<ParentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 14, 43, 97),
              Color.fromARGB(255, 198, 231, 231),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: widget.tasks.isEmpty
            ? Center(
                child: Text(
                  "No tasks assigned yet.",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : ListView.builder(
                itemCount: widget.tasks.length,
                itemBuilder: (context, index) {
                  final task = widget.tasks[index];
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      title: Text(
                        task['type'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("Status: ${task['status']}"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.grey[600],
                      ),
                      onTap: () async {
                        final updatedTask = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TaskDetailsPage(
                              task: task,
                              onStatusUpdate: (status) {
                                setState(() {
                                  widget.tasks[index]['status'] = status;
                                });
                                widget.updateTaskStatus(status, index);
                              },
                              onReachedLocation: () {
                                setState(() {
                                  widget.tasks[index]['reachedLocation'] = true;
                                });
                              },
                            ),
                          ),
                        );
                        if (updatedTask != null) {
                          setState(() {
                            widget.tasks[index] = updatedTask;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class PreviousTasksPage extends StatelessWidget {
  final List<Map<String, dynamic>> completedTasks;

  const PreviousTasksPage({Key? key, required this.completedTasks})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 14, 43, 97),
                  Color.fromARGB(255, 198, 231, 231)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          if (completedTasks.isEmpty)
            Center(
              child: Text(
                "Updates once a task gets completed",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            )
          else
            ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              itemCount: completedTasks.length,
              itemBuilder: (context, index) {
                final task = completedTasks[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Card(
                        elevation: 5,
                        color: Colors.white.withOpacity(0.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          title: Text(
                            task['type'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 6),
                              Text(
                                "Completed at: ${task['endTime'] != null ? DateFormat('yyyy-MM-dd HH:mm:ss').format(task['endTime']) : 'Not Available'}",
                                style: const TextStyle(color: Colors.white70),
                              ),
                              Text(
                                "Customer Name: ${task['customerName']}",
                                style: const TextStyle(color: Colors.white70),
                              ),
                              Text(
                                "Customer Address: ${task['customerAddress']}",
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white70,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TaskDetailsPage(
                                  task: task,
                                  onStatusUpdate: (status) {},
                                  onReachedLocation: () {},
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class TaskDetailsPage extends StatefulWidget {
  final Map<String, dynamic> task;
  final Function(String) onStatusUpdate;
  final VoidCallback onReachedLocation;

  const TaskDetailsPage({
    Key? key,
    required this.task,
    required this.onStatusUpdate,
    required this.onReachedLocation,
  }) : super(key: key);

  @override
  _TaskDetailsPageState createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage> {
  double _sliderValue = 15.0;
  String otp = "";

  @override
  void initState() {
    super.initState();
    otp = "";
  }

  void _updateStatus(String status) {
    setState(() {
      widget.task['status'] = status;
      if (status == "Completed") {
        widget.task['endTime'] = DateTime.now();
      }
    });
    widget.onStatusUpdate(status);
  }

  Future<void> _verifyOtp(String expectedOtp, String newStatus) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Enter OTP"),
              content: TextField(
                decoration: const InputDecoration(labelText: "OTP"),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setDialogState(() {
                    otp = value;
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (otp == expectedOtp) {
                      Navigator.pop(context);
                      _updateStatus(newStatus);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("Task $newStatus Successfully!")),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Invalid OTP")),
                      );
                    }
                  },
                  child: const Text("Verify"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task['type']),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {});
            },
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 14, 43, 97),
              Color.fromARGB(255, 198, 231, 231),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 5,
            color: Colors.white.withOpacity(0.6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Customer: ${widget.task['customerName']}",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Address: ${widget.task['customerAddress']}",
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final url = Uri.parse(
                            'https://www.google.com/maps/dir/?api=1&destination=${widget.task['latitude']},${widget.task['longitude']}&travelmode=driving');
                        if (await canLaunch(url.toString())) {
                          await launch(url.toString());
                          setState(() {
                            widget.task['reachedLocation'] = true;
                          });
                          widget.onReachedLocation();
                        } else {
                          throw 'Could not launch $url';
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 10, 51, 128),
                        foregroundColor: Color.fromARGB(255, 22, 134, 134),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Show in Maps",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  if (widget.task['status'] != "Completed" &&
                      widget.task['reachedLocation']) ...[
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 0),
                                width: _sliderValue,
                                height: 50,
                                decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 96, 136, 168),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: _sliderValue - 35,
                            child: GestureDetector(
                              onHorizontalDragUpdate: (details) {
                                setState(() {
                                  _sliderValue = details.localPosition.dx
                                      .clamp(35.0, 320.0);
                                });
                              },
                              onHorizontalDragEnd: (details) {
                                if (_sliderValue >= 320.0) {
                                  if (widget.task['status'] == "Pending") {
                                    _verifyOtp("1234", "On Progress");
                                  } else if (widget.task['status'] ==
                                      "On Progress") {
                                    _verifyOtp("5678", "Completed");
                                  }
                                  setState(() {
                                    _sliderValue = 35.0;
                                  });
                                }
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                      color: const Color.fromARGB(
                                          255, 42, 107, 160),
                                      width: 2),
                                ),
                                child: const Icon(Icons.arrow_forward,
                                    color: Color.fromARGB(255, 11, 99, 172)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (widget.task['status'] == "Completed") ...[
                    Text(
                      "Task Completed at: ${widget.task['endTime'] != null ? DateFormat('yyyy-MM-dd HH:mm:ss').format(widget.task['endTime']) : 'Not Available'}",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EmployeeInfoPage extends StatelessWidget {
  const EmployeeInfoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0E2B61),
                  Color(0xFFC6E7E7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Card(
                  elevation: 8,
                  color: Colors.white.withOpacity(0.15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: SizedBox(
                    width: 300,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 60, horizontal: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircleAvatar(
                            radius: 65,
                            backgroundImage: AssetImage("assets/12.jpg"),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            "Kishore Kumar M",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildInfoTile(Icons.badge, "Employee ID", "12345"),
                          _buildInfoTile(
                              Icons.work, "Role", "Field Technician"),
                          _buildInfoTile(
                              Icons.phone, "Phone", "+91 6369058060"),
                          _buildInfoTile(
                              Icons.email, "Email", "kishore@gmail.com"),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "$title: $value",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
