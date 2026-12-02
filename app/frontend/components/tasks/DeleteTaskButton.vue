<script setup lang="ts">
import { router } from '@inertiajs/vue3'
import { Trash } from '@lucide/vue'
import { confirm } from '@/lib/confirm'
import { taskPath } from '@/lib/routes'
import { buttonClasses } from '@/lib/ui'
import type { Task } from '@/types/task'

// `icon`: the list row's trash button. `button`: "Delete" on the detail page.
const props = withDefaults(
  defineProps<{ task: Pick<Task, 'id' | 'title'>; variant?: 'icon' | 'button' }>(),
  {
    variant: 'button',
  },
)

async function onClick() {
  const confirmed = await confirm({
    message: `Delete “${props.task.title}”? This action cannot be undone.`,
  })
  // The server redirects to the list; keep the scroll position when already there.
  if (confirmed) router.delete(taskPath(props.task.id), { preserveScroll: true })
}
</script>

<template>
  <button
    v-if="variant === 'icon'"
    type="button"
    :class="buttonClasses({ variant: 'ghost', size: 'icon' })"
    :aria-label="`Delete ${task.title}`"
    @click="onClick"
  >
    <Trash :size="16" aria-hidden="true" />
  </button>
  <button
    v-else
    type="button"
    :class="buttonClasses({ variant: 'destructiveOutline' })"
    :aria-label="`Delete ${task.title}`"
    @click="onClick"
  >
    <Trash :size="16" aria-hidden="true" /> Delete
  </button>
</template>
