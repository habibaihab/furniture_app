import 'package:flutter/material.dart';
import 'package:furniture_app/widgets/custom_Text.dart';

import '../data/notifications_data.dart';
import '../models/notification_model.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  IconData getIcon(String type){
   switch(type){
     case "discount" :
       return  Icons.local_offer;
     case "new":
       return Icons.fiber_new;
     case "offer":
       return Icons.card_giftcard;
     default:
       return Icons.notifications;

   }
  }
  List<NotificationModel> get today {
    final now = DateTime.now();

    return notifications.where((n) =>
    n.date.day == now.day &&
        n.date.month == now.month &&
        n.date.year == now.year).toList();
  }

  List<NotificationModel> get older {
    final now = DateTime.now();

    return notifications.where((n) =>
    !(n.date.day == now.day &&
        n.date.month == now.month &&
        n.date.year == now.year)).toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shadowColor: Colors.black45,
        title:CustomText(text: "Notifications", fontSize: 26, fontWeight: FontWeight.bold, color: 0xff2C4939),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.notifications_active,size: 25,color: Colors.red,),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          CustomText(text: "Today", fontSize: 20, fontWeight: FontWeight.bold, color: 0xff000000),
          const SizedBox(height: 10),

          ...today.map((e) => buildNotificationCard(e),),

          const SizedBox(height: 20),

           CustomText(text: "Earlier", fontSize: 20, fontWeight: FontWeight.bold, color: 0xff000000),

          const SizedBox(height: 10),

          ...older.map((item) => buildNotificationCard(item)),
        ],
      ),
    );
  }
  Widget buildNotificationCard(NotificationModel item) {
    return Dismissible(
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        notifications.remove(item);
      },
      confirmDismiss: (direction) async {
        return await showModalBottomSheet<bool>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.delete_outline,
                    size: 40,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Delete Notification?",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "This action cannot be undone.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context, false);
                          },
                          child: const Text("Cancel",style: TextStyle(color: Colors.black45),),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          onPressed: () {
                            Navigator.pop(context, true);
                          },
                          child: const Text("Delete",style: TextStyle(color: Colors.white),),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        );
      },
      key: UniqueKey(),
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.only(right: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            item.isRead = true;
          });
        },
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: item.isRead
                ? Colors.white
                : const Color(0xffF2F7F4),
            borderRadius: BorderRadius.circular(15),
            boxShadow: item.isRead
                ? []
                : [
              const BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 3),
              )
            ],
          ),
          child: Row(
            children: [

              CircleAvatar(
                backgroundColor: Colors.green.shade100,
                child: Icon(
                  getIcon(item.type),
                  color: Colors.green,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: item.isRead
                                ? FontWeight.normal
                                : FontWeight.bold,
                          ),
                        ),

                        if (!item.isRead) ...[
                          const SizedBox(width: 6),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          )
                        ]
                      ],
                    ),

                    Text(item.subtitle),
                  ],
                ),
              ),

              Text(
                item.time,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

