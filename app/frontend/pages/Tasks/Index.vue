<script setup lang="ts">
import { Head, Link } from '@inertiajs/vue3'
import { ListTodo, Plus } from '@lucide/vue'
import PageContent from '@/components/layout/PageContent.vue'
import TaskRow from '@/components/tasks/TaskRow.vue'
import { newTaskPath } from '@/lib/routes'
import { buttonClasses, cardClasses } from '@/lib/ui'
import type { Task } from '@/types/task'

defineProps<{ tasks: Task[] }>()
</script>

<template>
  <Head title="" />
  <PageContent>
    <div class="mb-6 flex items-center justify-between gap-4">
      <div>
        <h1 class="mb-1 text-2xl font-bold text-foreground">Tasks</h1>
        <p class="m-0 text-sm text-muted-foreground">Create and manage your tasks.</p>
      </div>
      <Link :href="newTaskPath()" :class="buttonClasses()">
        <Plus :size="17" aria-hidden="true" />
        New task
      </Link>
    </div>

    <div :class="cardClasses('rounded-lg')">
      <div v-if="tasks.length > 0" class="relative w-full overflow-x-auto">
        <table class="w-full text-sm">
          <thead>
            <tr class="border-b bg-muted/30">
              <th
                class="h-10 py-0 pr-2 pl-5 text-left align-middle font-medium whitespace-nowrap text-foreground"
              >
                Task
              </th>
              <th
                class="h-10 px-2 text-left align-middle font-medium whitespace-nowrap text-foreground"
              >
                Status
              </th>
              <th class="h-10 py-0 pr-4 pl-2 text-right align-middle">
                <span class="sr-only">Actions</span>
              </th>
            </tr>
          </thead>
          <tbody id="tasks" class="[&_tr:last-child]:border-0">
            <TaskRow v-for="task in tasks" :key="task.id" :task="task" />
          </tbody>
        </table>
      </div>
      <div v-else class="flex min-h-56 flex-col items-center justify-center p-8 text-center">
        <ListTodo :size="32" class="mb-3 text-muted-foreground" aria-hidden="true" />
        <h2 class="mb-1 text-base font-semibold">No tasks yet</h2>
        <p class="mb-4 text-sm text-muted-foreground">Create a task to get started.</p>
        <Link :href="newTaskPath()" :class="buttonClasses({ variant: 'outline' })"
          >Create task</Link
        >
      </div>
    </div>
  </PageContent>
</template>
