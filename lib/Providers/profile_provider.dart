// Providers/profile_provider.dart
import 'package:material_ui/material_ui.dart';
import 'package:notesapp/Models/profile_model.dart';

import '../Services/profile_services.dart';

class ProfileAppProvider extends ChangeNotifier {
  ProfileModel? profileModel;
  bool isLoading = false;

  Future<bool> fetchProfile() async {
    isLoading = true;
    notifyListeners();
    try {
      profileModel = await ProfileServices.getProfile();

      return true;
    } catch (e) {
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfileProvider({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      await ProfileServices.updateProfile(
        name: name,
        email: email,
        phone: phone,
      );
      // reload the real data from the server after the update
      await fetchProfile();
      return true;
    } catch (e) {
      return false;
    }
  }
}
