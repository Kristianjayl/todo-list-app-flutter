import 'package:flutter/material.dart';
import 'package:todo_list_app/screens/add_list.dart';
import 'package:todo_list_app/screens/profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Todo List App'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Home'),
              Tab(text: 'Profile'),
            ],
          ),
        ),
        // Add the TabBarView to display the content for each tab
        body: TabBarView(
          // Add your tab content here
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('todos')
                  .snapshots(),
              builder: (context, snapshot) {
                // loading
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                // error
                if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong!'));
                }

                final todos = snapshot.data!.docs;

                // empty
                if (todos.isEmpty) {
                  return Center(child: Text('No todos yet! Add one! 😊'));
                }

                // display todos
                return ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];
                    return ListTile(
                      leading: Icon(Icons.check_box_outline_blank),
                      title: Text(todo['title']),
                      subtitle: Text(todo['isDone'] ? 'Done ✅' : 'Pending ⏳'),
                    );
                  },
                );
              },
            ),
            Center(child: ProfileScreen()),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            // 👈 add async
            final result = await Navigator.push(
              // 👈 await the result
              context,
              MaterialPageRoute(builder: (context) => AddListScreen()),
            );

            if (result != null) {
              print(result); // 👈 this is the todo text!
            }
          },
          shape: const CircleBorder(),
          child: Icon(Icons.add),
        ),

        // Add a bottom navigation bar with a notch for the floating action button
        bottomNavigationBar: BottomAppBar(
          shape: CircularNotchedRectangle(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(Icons.home),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        // Adjust the position of the floating action button
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      ),
    );
  }
}
