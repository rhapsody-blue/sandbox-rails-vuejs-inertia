<script setup lang="ts">
import type { TaskStatus } from '@/types/task'

defineProps<{ status: TaskStatus; label: string }>()

const COLORS: Record<TaskStatus, string> = {
  todo: 'bg-secondary text-secondary-foreground',
  in_progress: 'bg-orange-50 text-orange-700',
  done: 'bg-emerald-50 text-emerald-700',
}
</script>

<template>
  <span
    :class="[
      'inline-flex h-5 w-fit shrink-0 items-center justify-center rounded-4xl px-2 py-1 text-[10px] font-medium whitespace-nowrap',
      COLORS[status],
    ]"
    >{{ label }}</span
  >
</template>
