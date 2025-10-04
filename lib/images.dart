import 'dart:math';

class Images {
  static String appLogo = 'assets/logo/study_logo.png';
  static String dashboard = 'assets/dummy/dashboard.png';

  static List<String> avatars =
      List.generate(20, (index) => 'assets/dummy/avatar${index + 1}.png');

  static List<String> courses = List.generate(
      19, (index) => 'assets/dummy/courses/course_${index + 1}.png');

  static List<String> schools = List.generate(
      13, (index) => 'assets/dummy/school/school_${index + 1}.png');

  static String randomImage(List<String> images) {
    return images[Random().nextInt(images.length)];
  }

  static List<String> employees = [
    "https://cdn-icons-png.flaticon.com/128/3135/3135715.png",
    "https://cdn-icons-png.flaticon.com/128/6997/6997662.png",
    "https://cdn-icons-png.flaticon.com/128/1999/1999625.png",
    "https://cdn-icons-png.flaticon.com/128/4333/4333609.png",
    "https://cdn-icons-png.flaticon.com/128/4140/4140037.png",
    "https://cdn-icons-png.flaticon.com/128/1154/1154448.png",
    "https://cdn-icons-png.flaticon.com/128/236/236832.png",
    "https://cdn-icons-png.flaticon.com/128/4140/4140061.png",
    "https://cdn-icons-png.flaticon.com/128/706/706831.png",
    "https://cdn-icons-png.flaticon.com/128/2552/2552801.png",
  ];
}

class Name {
  static List<String> jobTypes = [
    "Caregiver",
    "Nanny",
    "Maid",
    "Caregiver",
    "Nanny",
    "Maid",
    "Caregiver",
    "Nanny",
    "Maid",
    "Caregiver",
    "Nanny",
    "Maid"
  ];
  static List<String> employees = [
    "Alistair",
    "Brielle",
    "Caspian",
    "Dahlia",
    "Elias",
    "Fiona",
    "Graham",
    "Hazel",
    "Isaac",
    "Jocelyn"
  ];
}
