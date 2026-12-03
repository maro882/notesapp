import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../widgets/custom_text_field.dart';
import '../Providers/profile_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileAppProvider profileObject = Provider.of(context, listen: true);
    final profile = profileObject.profileModel;

    final formKey = GlobalKey<FormState>();

    final nameController = TextEditingController(text: profile?.name);
    final emailController = TextEditingController(text: profile?.email);
    final phoneController = TextEditingController(text: profile?.phone);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(height: 30),

                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xffD5D8ED),
                  child: Icon(Icons.person, size: 60, color: Colors.grey),
                ),

                const SizedBox(height: 30),

                CustomTextField(
                  controller: nameController,
                  label: "Name",
                  prefixIcon: Icons.person_outline,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: emailController,
                  label: "Email",
                  prefixIcon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: phoneController,
                  label: "Phone",
                  prefixIcon: Icons.phone_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your phone";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 35),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xff6D4AAE),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        // PUT, then the provider calls GET to reload the data
                        final success = await profileObject
                            .updateProfileProvider(
                              name: nameController.text.trim(),
                              email: emailController.text.trim(),
                              phone: phoneController.text.trim(),
                            );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              success
                                  ? "Profile updated successfully"
                                  : "Update Failed",
                            ),
                            backgroundColor: success
                                ? Colors.blueGrey
                                : Colors.redAccent,
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "Update",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
