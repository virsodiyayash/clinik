import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/receptionist_controller.dart';

class QueuePage extends StatelessWidget {
  final ReceptionistController controller = Get.put(ReceptionistController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daily Queue")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              controller: controller.dateController,
              decoration: InputDecoration(
                labelText: "Enter date (YYYY-MM-DD)",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () => controller.fetchQueue(controller.dateController.text),
                ),
              ),
            ),
          ),
          Obx(() {
            if (controller.isLoading.value) {
              return Expanded(child: Center(child: CircularProgressIndicator()));
            }

            if (controller.queueList.isEmpty) {
              return Expanded(child: Center(child: Text("No queue found")));
            }

            return Expanded(
              child: ListView.builder(
                itemCount: controller.queueList.length,
                itemBuilder: (context, index) {
                  final queue = controller.queueList[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: ListTile(
                      title: Text("${queue.tokenNumber} - ${queue.patient?.name ?? "Unknown"}"),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Status: ${queue.status}"),
                          Text("Phone: ${queue.patient?.phone ?? "-"}"),
                          if (queue.prescription != null)
                            Text("Prescription: ${queue.prescription}"),
                          if (queue.report != null)
                            Text("Report: ${queue.report}"),
                        ],
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (status) => controller.updateStatus(queue.id!, status),
                        itemBuilder: (_) => [
                          PopupMenuItem(value: "in-progress", child: Text("In Progress")),
                          PopupMenuItem(value: "done", child: Text("Done")),
                          PopupMenuItem(value: "skipped", child: Text("Skipped")),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}