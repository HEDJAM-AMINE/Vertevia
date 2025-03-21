import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  final List<String> notifications;

  NotificationsPage({required this.notifications});

  @override
  _NotificationsPageState createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  List<String> displayedNotifications = [];

  @override
  void initState() {
    super.initState();
    displayedNotifications = List.from(widget.notifications);
  }

  void _clearNotifications() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirm"),
          content: Text("Are you sure you want to delete all notifications?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: Colors.brown[700])),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  displayedNotifications.clear();
                });
                Navigator.pop(context);
              },
              child: Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _deleteNotification(int index) {
    setState(() {
      displayedNotifications.removeAt(index);
    });
  }

  String _getRelativeTime(String timeString) {
    DateTime notificationTime = DateTime.parse(timeString);
    DateTime now = DateTime.now();
    Duration difference = now.difference(notificationTime);

    if (difference.inMinutes < 60) {
      return " ${difference.inMinutes} min";
    } else if (difference.inHours < 24) {
      return " ${difference.inHours} Hours";
    } else {
      return " ${difference.inDays} Day";
    }
  }

  void _deleteNotificationsByTime(String option) {
    DateTime now = DateTime.now();
    setState(() {
      displayedNotifications.removeWhere((notification) {
        DateTime notificationTime = DateTime.parse(
          notification.split("] ")[0].replaceFirst("[", ""),
        );
        Duration difference = now.difference(notificationTime);

        switch (option) {
          case "15 minutes":
            return difference.inMinutes >= 15;
          case "1 day":
            return difference.inDays >= 1;
          case "All":
            return true;
          default:
            return false;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notifications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF184A45),
        elevation: 4,
        shadowColor: Colors.brown[300],
        actions: [
          if (displayedNotifications.isNotEmpty)
            PopupMenuButton<String>(
              icon: Icon(Icons.delete, color: Colors.white),
              onSelected: _deleteNotificationsByTime,
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem(
                    value: "15 minutes",
                    child: Text("Delete older than 15 minutes"),
                  ),
                  PopupMenuItem(
                    value: "1 day",
                    child: Text("Delete older than 1 day"),
                  ),
                  PopupMenuItem(value: "All", child: Text("Delete All")),
                ];
              },
            ),
        ],
      ),
      body:
          displayedNotifications.isEmpty
              ? Center(
                child: Text(
                  "No notifications yet!",
                  style: TextStyle(fontSize: 18, color: Colors.brown[600]),
                ),
              )
              : Padding(
                padding: EdgeInsets.all(10),
                child: ListView.builder(
                  itemCount: displayedNotifications.length,
                  itemBuilder: (context, index) {
                    String notification = displayedNotifications[index];

                    List<String> parts = notification.split("] ");
                    String time = parts[0].replaceFirst("[", "");
                    String message = parts.length > 1 ? parts[1] : notification;

                    bool isWarning =
                        message.toLowerCase().contains("high") ||
                        message.toLowerCase().contains("low");

                    return Dismissible(
                      key: UniqueKey(),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        color: Colors.red,
                        child: Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      onDismissed: (direction) {
                        _deleteNotification(index);
                      },
                      child: Card(
                        elevation: 4,
                        margin: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        color:
                            isWarning
                                ? const Color.fromARGB(255, 255, 255, 255)
                                : Color(0xFFCCFCFF),
                        child: ListTile(
                          contentPadding: EdgeInsets.all(15),
                          leading: Icon(
                            isWarning
                                ? Icons.warning_amber_rounded
                                : Icons.notifications_active,
                            color:
                                isWarning ? Colors.red[700] : Colors.brown[700],
                            size: 30,
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getRelativeTime(time),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.brown[500],
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                message,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      isWarning
                                          ? Colors.red[900]
                                          : Colors.brown[800],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
    );
  }
}
