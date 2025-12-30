//
// import 'package:flutter/material.dart';
// import 'package:task_manager/user_flow/add_task/presentation/add_task_screen.dart';
// import 'package:task_manager/user_flow/my_tasks/presentation/my_tasks_screen.dart';
// import 'package:task_manager/user_flow/profile/presentation/profile_screen.dart';
//
// class BottomnavigationBar extends StatefulWidget {
//   const BottomnavigationBar({super.key});
//
//   @override
//   State<BottomnavigationBar> createState() => _BottomnavigationBarState();
// }
//
// class _BottomnavigationBarState extends State<BottomnavigationBar> {
//   int currentIndex = 0;
//
//   final List<Widget> screens = const [
//     MyTasksScreen(),
//     AddTaskScreen(),
//     ProfileScreen(),
//   ];
//
//   Widget navItem({
//     required int index,
//     required String activeImg,
//     required String inactiveImg,
//     required String label,
//   }) {
//     final bool isActive = currentIndex == index;
//
//     return Expanded(
//       child: GestureDetector(
//         behavior: HitTestBehavior.opaque,
//         onTap: () {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             /// 🔵 ICON WITH CIRCLE + BORDER
//             Container(
//               width: 48,
//               height: 48,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: isActive
//                     ? const Color(0XFF84C000)
//                     : Colors.transparent,
//                 border: isActive
//                     ? Border.all(
//                   color: Colors.white, // ✅ white border
//                   width: 3,             // ✅ border width 3
//                 )
//                     : null,
//               ),
//               child: Image.asset(
//                 isActive ? activeImg : inactiveImg,
//                 width: 24,
//                 height: 24,
//                 fit: BoxFit.contain,
//               ),
//             ),
//
//             const SizedBox(height: 6),
//
//             /// 🔤 LABEL
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: isActive ? Colors.green : Colors.transparent,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: screens[currentIndex],
//
//       bottomNavigationBar: Container(
//         height: 80,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(20),  // ✅ শুধু top left
//             topRight: Radius.circular(20), // ✅ শুধু top right
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 10,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             navItem(
//               index: 0,
//               activeImg: 'assets/images/Frame (1).png',
//               inactiveImg: 'assets/images/homeimageactive.png',
//               label: 'Home',
//             ),
//             navItem(
//               index: 1,
//               activeImg: 'assets/images/Group.png',
//               inactiveImg: 'assets/images/pluseUnactive.png',
//               label: 'Search',
//             ),
//             navItem(
//               index: 2,
//               activeImg: 'assets/images/Profile.png',
//               inactiveImg: 'assets/images/Vector.png',
//               label: 'Profile',
//             ),
//           ],
//         ),
//       ),
//
//     );
//   }
// }


//===========================================//


import 'package:flutter/material.dart';
import 'package:task_manager/user_flow/add_task/presentation/add_task_screen.dart';
import 'package:task_manager/user_flow/my_tasks/presentation/my_tasks_screen.dart';
import 'package:task_manager/user_flow/profile/presentation/profile_screen.dart';

class BottomnavigationBar extends StatefulWidget {
  const BottomnavigationBar({super.key});

  @override
  State<BottomnavigationBar> createState() => _BottomnavigationBarState();
}

class _BottomnavigationBarState extends State<BottomnavigationBar> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    MyTasksScreen(),
    AddTaskScreen(),
    ProfileScreen(),
  ];

  Widget navItem({
    required int index,
    required String activeImg,
    required String inactiveImg,
    required String label,
  }) {
    final bool isActive = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            currentIndex = index;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// 🔵 ICON WITH CIRCLE + BORDER
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? const Color(0XFF84C000)
                    : Colors.transparent,
                border: isActive
                    ? Border.all(
                  color: Colors.white,
                  width: 3,
                )
                    : null,
              ),
              child: Image.asset(
                isActive ? activeImg : inactiveImg,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 6),

            /// 🔤 LABEL
            // ✅ Active হলে লুকাবে, অন্য সব Text দেখাবে grey
            if (!isActive)
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            navItem(
              index: 0,
              activeImg: 'assets/images/Frame (1).png',
              inactiveImg: 'assets/images/homeimageactive.png',
              label: 'Home',
            ),
            navItem(
              index: 1,
              activeImg: 'assets/images/Group.png',
              inactiveImg: 'assets/images/pluseUnactive.png',
              label: 'Add Task',
            ),
            navItem(
              index: 2,
              activeImg: 'assets/images/Profile.png',
              inactiveImg: 'assets/images/Vector.png',
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
