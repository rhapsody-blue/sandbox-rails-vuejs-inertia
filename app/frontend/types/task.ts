// Mirrors TasksController#task_props and Task.status_options.
export type TaskStatus = 'todo' | 'in_progress' | 'done'

export type Task = {
  id: string
  title: string
  description: string | null
  status: TaskStatus
  statusLabel: string
}

export type StatusOption = {
  value: TaskStatus
  label: string
}

export const TITLE_MAX_LENGTH = 200
