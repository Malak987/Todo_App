import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/presentation_layer/wigets/empty_state.dart';
import 'package:to_do/presentation_layer/wigets/header.dart';
import 'package:to_do/presentation_layer/wigets/task_input_section.dart';
import '../bussines_logic_layer/task_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final TextEditingController controller = TextEditingController();
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ✨ Header
              TaskHeader(),

              // 📝 Input Section
              TaskInputSection(controller: controller,),

              SizedBox(height: 20),

              // 📋 Tasks List
              Expanded(
                child: BlocBuilder<TaskCubit, TaskState>(
                  builder: (context, state) {
                    if (state.tasksList.isEmpty) {
                      return EmptyState();
                    }
                    return _buildTasksList(state);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }




  // 📋 Tasks List جامدة
  Widget _buildTasksList(TaskState state) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: state.tasksList.length,
        itemBuilder: (context, index) {
          final task = state.tasksList[index];
          return Dismissible(
            key: Key(task.id),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              context.read<TaskCubit>().removeTask(task.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Task deleted! ✅'),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
            background: Container(
              margin: EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.delete_sweep, color: Colors.white, size: 32),
            ),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin: EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                gradient: task.isCompleted
                    ? LinearGradient(colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)])
                    : LinearGradient(colors: [Colors.white, Colors.white]),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: task.isCompleted
                        ? Color(0xFF56CCF2).withOpacity(0.3)
                        : Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
                border: Border.all(
                  color: task.isCompleted ? Colors.transparent : Colors.grey[300]!,
                  width: 1,
                ),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                leading: Transform.scale(
                  scale: 1.3,
                  child: Checkbox(
                    value: task.isCompleted,
                    onChanged: (value) {
                      context.read<TaskCubit>().toggleTask(task.id);
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    activeColor: Colors.white,
                    checkColor: Color(0xFF2F80ED),
                    side: BorderSide(
                      color: task.isCompleted ? Colors.white : Colors.grey,
                      width: 2,
                    ),
                  ),
                ),
                title: Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: task.isCompleted ? Colors.white : Colors.black87,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                trailing: IconButton(
                  onPressed: () {
                    context.read<TaskCubit>().removeTask(task.id);
                  },
                  icon: Icon(
                    Icons.delete_outline,
                    color: task.isCompleted ? Colors.white : Colors.red,
                    size: 28,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

}