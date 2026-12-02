<script setup lang="ts">
import { Link } from '@inertiajs/vue3'
import DeleteTaskButton from '@/components/tasks/DeleteTaskButton.vue'
import StatusBadge from '@/components/tasks/StatusBadge.vue'
import { taskPath } from '@/lib/routes'
import type { Task } from '@/types/task'

defineProps<{ task: Task }>()
</script>

<template>
  <tr :id="`task_${task.id}`" class="border-b transition-colors hover:bg-muted/50">
    <td class="max-w-0 py-2 pr-2 pl-5 align-middle">
      <Link :href="taskPath(task.id)" class="grid gap-1">
        <strong class="truncate font-medium text-foreground hover:text-primary">{{
          task.title
        }}</strong>
        <span v-if="task.description" class="truncate text-xs text-muted-foreground">{{
          task.description
        }}</span>
      </Link>
    </td>
    <td class="p-2 align-middle whitespace-nowrap">
      <StatusBadge :status="task.status" :label="task.statusLabel" />
    </td>
    <td class="py-2 pr-4 pl-2 text-right align-middle whitespace-nowrap">
      <DeleteTaskButton :task="task" variant="icon" />
    </td>
  </tr>
</template>
