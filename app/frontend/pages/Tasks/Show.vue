<script setup lang="ts">
import { Head, Link } from '@inertiajs/vue3'
import BackLink from '@/components/layout/BackLink.vue'
import PageContent from '@/components/layout/PageContent.vue'
import DeleteTaskButton from '@/components/tasks/DeleteTaskButton.vue'
import StatusBadge from '@/components/tasks/StatusBadge.vue'
import { editTaskPath, tasksPath } from '@/lib/routes'
import { buttonClasses, cardClasses } from '@/lib/ui'
import type { Task } from '@/types/task'

defineProps<{ task: Task }>()
</script>

<template>
  <Head :title="task.title" />
  <PageContent narrow>
    <BackLink :href="tasksPath()" label="Back to tasks" />

    <div :class="cardClasses('rounded-xl p-7 max-md:p-5')">
      <div class="mb-5 flex items-center gap-3">
        <StatusBadge :status="task.status" :label="task.statusLabel" />
      </div>
      <h1
        class="mb-3 text-[28px] font-bold tracking-tight break-words text-foreground max-md:text-2xl"
      >
        {{ task.title }}
      </h1>
      <p class="mb-6 min-h-10 text-sm leading-relaxed whitespace-pre-wrap text-muted-foreground">
        {{ task.description ?? 'No description has been added.' }}
      </p>
      <div class="flex justify-end gap-2 border-t pt-5">
        <DeleteTaskButton :task="task" />
        <Link :href="editTaskPath(task.id)" :class="buttonClasses()">Edit task</Link>
      </div>
    </div>
  </PageContent>
</template>
