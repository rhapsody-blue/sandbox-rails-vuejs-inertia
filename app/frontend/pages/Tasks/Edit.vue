<script setup lang="ts">
import { Head } from '@inertiajs/vue3'
import BackLink from '@/components/layout/BackLink.vue'
import PageContent from '@/components/layout/PageContent.vue'
import PageHeader from '@/components/layout/PageHeader.vue'
import TaskForm from '@/components/tasks/TaskForm.vue'
import { taskPath } from '@/lib/routes'
import { cardClasses } from '@/lib/ui'
import type { StatusOption, Task } from '@/types/task'

defineProps<{ task: Task; statusOptions: StatusOption[] }>()
</script>

<template>
  <Head title="Edit task" />
  <PageContent narrow>
    <BackLink :href="taskPath(task.id)" label="Back to task" />
    <PageHeader title="Edit task" subtitle="Make changes to keep things up to date." />

    <div :class="cardClasses('rounded-xl p-6 max-md:p-4')">
      <TaskForm
        :task="task"
        :status-options="statusOptions"
        submit-label="Save changes"
        :cancel-href="taskPath(task.id)"
      />
    </div>
  </PageContent>
</template>
