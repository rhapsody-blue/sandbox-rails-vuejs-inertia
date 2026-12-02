<script setup lang="ts">
import { Link, usePage } from '@inertiajs/vue3'
import { Check, ListTodo } from '@lucide/vue'
import UserMenu from '@/components/layout/UserMenu.vue'
import ConfirmDialog from '@/components/ui/ConfirmDialog.vue'
import { tasksPath } from '@/lib/routes'

// Persistent layout (see entrypoints/inertia.ts): the sidebar and the shared
// confirmation dialog stay mounted across page visits.
const page = usePage()
</script>

<template>
  <div class="min-h-screen">
    <aside
      class="relative border-b bg-sidebar px-4 py-3 md:fixed md:inset-y-0 md:left-0 md:w-56 md:border-r md:border-b-0 md:p-5"
    >
      <Link
        :href="tasksPath()"
        class="inline-flex items-center gap-2.5 text-lg font-bold tracking-tight text-foreground"
      >
        <span class="grid size-7 place-items-center rounded-lg bg-brand text-brand-foreground">
          <Check :size="18" :stroke-width="3" aria-hidden="true" />
        </span>
        <span>Task Manager</span>
      </Link>

      <nav class="mt-8 max-md:absolute max-md:top-2.5 max-md:right-4 max-md:mt-0">
        <Link
          :href="tasksPath()"
          class="inline-flex items-center gap-2 rounded-md px-2.5 py-2 text-sm font-medium text-secondary-foreground hover:bg-secondary"
        >
          <ListTodo :size="17" aria-hidden="true" />
          Tasks
        </Link>
      </nav>

      <UserMenu v-if="page.props.currentUser" :user="page.props.currentUser" />
    </aside>
    <main class="min-h-screen md:ml-56">
      <slot />
    </main>
  </div>

  <ConfirmDialog />
</template>
