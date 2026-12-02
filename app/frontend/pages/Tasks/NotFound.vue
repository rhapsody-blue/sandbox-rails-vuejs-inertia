<script setup lang="ts">
import { Head } from '@inertiajs/vue3'
import BackLink from '@/components/layout/BackLink.vue'
import PageContent from '@/components/layout/PageContent.vue'
import AlertMessage from '@/components/ui/AlertMessage.vue'
import { tasksPath } from '@/lib/routes'
</script>

<template>
  <Head title="Task not found" />
  <PageContent narrow>
    <BackLink :href="tasksPath()" label="Back to tasks" />
    <AlertMessage>Task not found.</AlertMessage>
  </PageContent>
</template>
