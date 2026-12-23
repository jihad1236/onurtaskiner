import '../../../../core/constants/app_strings.dart';

enum TaskFilter {
  all(AppStrings.taskFilterAll),
  pending(AppStrings.taskFilterPending),
  done(AppStrings.taskFilterDone);

  const TaskFilter(this.label);

  final String label;
}

enum TaskSort {
  date(AppStrings.taskSortDate),
  name(AppStrings.taskSortName);

  const TaskSort(this.label);

  final String label;
}
