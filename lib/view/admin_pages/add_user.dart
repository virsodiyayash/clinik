import 'package:clinik/controller/user_controller.dart';
import 'package:clinik/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddUserPage extends StatelessWidget {

  AddUserPage({super.key});

  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add User"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [

              TextField(
                controller: controller.UserNameCntroller,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: controller.emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Phone",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: controller.PasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              Obx(() => DropdownButtonFormField<String>(

                value: controller.selectedRole.value,

                decoration: const InputDecoration(
                  labelText: "Role",
                  border: OutlineInputBorder(),
                ),

                items: controller.roles.map((role) {
                  return DropdownMenuItem(
                    value: role,
                    child: Text(role),
                  );
                }).toList(),

                onChanged: (value) {
                  controller.selectedRole.value = value!;
                },
              )),

              const SizedBox(height: 25),

              Obx(() => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(

                  onPressed: () {

                    UserModel user = UserModel(
                      name: controller.UserNameCntroller.text,
                      email: controller.emailController.text,
                      password: controller.PasswordController.text,
                      role: controller.selectedRole.value,
                      phone: controller.phoneController.text,
                    );

                    controller.addUser(user);
                  },

                  child: const Text(
                    "Add User",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}