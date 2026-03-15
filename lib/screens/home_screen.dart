import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskhub/blocs/home/home_bloc.dart';
import 'package:taskhub/blocs/home/home_state.dart';
import 'package:taskhub/utils/home_widgets.dart';
import 'package:taskhub/utils/helper.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HomeError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            );
          }

          if (state is HomeLoaded) {
            final completedTasks = state.tasks.where((t) => t.isCompleted).toList();
            final ongoingTasks = state.tasks.where((t) => !t.isCompleted).toList();

            return CustomScrollView(
              slivers: [
                const HomeSliverAppBar(),
                
                if (state.tasks.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyTaskState(),
                  )
                else ...[
                  if (completedTasks.isNotEmpty) ...[
                    const SliverToBoxAdapter(
                      child: SectionHeader(
                        title: 'Completed',
                        icon: Icons.check_circle_rounded,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: CompletedTasksCarousel(completedTasks: completedTasks),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 32)),
                  ],
                  
                  SliverToBoxAdapter(
                    child: ongoingTasks.isNotEmpty
                        ? const SectionHeader(
                            title: 'Ongoing',
                            icon: Icons.list_alt_rounded,
                          )
                        : const SizedBox.shrink(),
                  ),
                  
                  if (ongoingTasks.isEmpty && completedTasks.isNotEmpty)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(top: 40),
                        child: AllCaughtUpState(),
                      ),
                    )
                  else
                    OngoingTasksSliverList(ongoingTasks: ongoingTasks),

                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        elevation: 3,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onPressed: () => showAddTaskSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'New Task',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.2),
        ),
      ),
    );
  }
}