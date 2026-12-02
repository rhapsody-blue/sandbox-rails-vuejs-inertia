<script setup lang="ts">
import { Head, Link } from '@inertiajs/vue3'
import PageContent from '@/components/layout/PageContent.vue'
import AlertMessage from '@/components/ui/AlertMessage.vue'
import { tasksPath } from '@/lib/routes'
import { buttonClasses } from '@/lib/ui'

// retryPath: the failed GET request's path (ErrorsController#retry_path).
defineProps<{ retryPath: string | null }>()
</script>

<template>
  <Head title="Error" />
  <PageContent>
    <AlertMessage>
      <div class="flex flex-wrap items-center justify-between gap-3">
        <span>An unexpected error occurred. Please try again.</span>
        <!-- A full page load, so a stale client cannot repeat the failure. -->
        <a
          v-if="retryPath"
          :href="retryPath"
          :class="buttonClasses({ variant: 'outline', size: 'form' })"
          >Retry</a
        >
        <Link
          v-else
          :href="tasksPath()"
          :class="buttonClasses({ variant: 'outline', size: 'form' })"
          >Return to tasks</Link
        >
      </div>
    </AlertMessage>
  </PageContent>
</template>
