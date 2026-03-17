import 'package:clinik/controller/user_controller.dart';
import 'package:clinik/view/admin_pages/add_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDashboard extends StatelessWidget {

  AdminDashboard({super.key});

  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.blue,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Get.to(AddUserPage());
        },
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Welcome Admin",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            Obx(() {
              if (controller.clinicInfo.isEmpty) {
                return const SizedBox();
              }

              return Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        controller.clinicInfo["name"] ?? "",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text("Code: ${controller.clinicInfo["code"]}"),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          ListTile(
                            title: Text("Users"),
                            subtitle: Text("${controller.clinicInfo["userCount"].toString()}"),
                          ),

                          ListTile(
                            title: Text("Appointments"),
                            subtitle: Text("${controller.clinicInfo["appointmentCount"].toString()}"),
                          ),

                          ListTile(
                            title: Text("Queue"),
                            subtitle: Text("${controller.clinicInfo["queueCount"].toString()}"),
                          )

                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 20,),

            const Text(
              "Users",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: Obx(() {

                if (controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (controller.users.isEmpty) {
                  return const Center(
                    child: Text("No Users Found"),
                  );
                }

                return ListView.builder(

                  itemCount: controller.users.length,

                  itemBuilder: (context, index) {

                    final user = controller.users[index];

                    print(user.name);

                    return Card(

                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 8),

                      child: ListTile(

                        leading: CircleAvatar(
                          backgroundColor: Colors.blue,
                          child: Text(
                            user.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),

                        title: Text(user.name),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(user.email),

                            const SizedBox(height: 3),

                            Text(user.phone),

                          ],
                        ),

                        trailing: Container(

                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),

                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: Text(
                            user.role,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            )
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 4),
        Text(title),
      ],
    );
  }
}