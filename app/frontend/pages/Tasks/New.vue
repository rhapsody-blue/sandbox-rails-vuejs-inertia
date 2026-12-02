<script setup lang="ts">
import { Head } from '@inertiajs/vue3'
import BackLink from '@/components/layout/BackLink.vue'
import PageContent from '@/components/layout/PageContent.vue'
import PageHeader from '@/components/layout/PageHeader.vue'
import TaskForm from '@/components/tasks/TaskForm.vue'
import { tasksPath } from '@/lib/routes'
import { cardClasses } from '@/lib/ui'
</script>

<template>
  <Head title="New task" />
  <PageContent narrow>
    <BackLink :href="tasksPath()" label="Back to tasks" />
    <PageHeader title="Create a task" subtitle="Write it down, then make it happen." />

    <div :class="cardClasses('rounded-xl p-6 max-md:p-4')">
      <TaskForm submit-label="Create task" :cancel-href="tasksPath()" />
    </div>
  </PageContent>
</template>
