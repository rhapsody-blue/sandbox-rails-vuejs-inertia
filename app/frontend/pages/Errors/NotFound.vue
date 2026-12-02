<script setup lang="ts">
import { Head, Link } from '@inertiajs/vue3'
import { ListTodo } from '@lucide/vue'
import { tasksPath } from '@/lib/routes'
import { buttonClasses } from '@/lib/ui'

// Rendered without the sidebar (see entrypoints/inertia.ts).
</script>

<template>
  <Head title="Page not found" />
  <section class="flex min-h-[50vh] flex-col items-center justify-center px-6 text-center">
    <div class="mb-3 grid size-[46px] place-items-center rounded-2xl bg-violet-50 text-violet-600">
      <ListTodo :size="22" aria-hidden="true" />
    </div>
    <h1 class="mb-2 text-2xl font-bold">Page not found</h1>
    <p class="mb-4 text-xs text-muted-foreground">
      We couldn’t find the page you were looking for.
    </p>
    <Link :href="tasksPath()" :class="buttonClasses({ size: 'form' })">Return to tasks</Link>
  </section>
</template>
