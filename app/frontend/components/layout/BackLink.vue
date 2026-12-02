<script setup lang="ts">
import { Link } from '@inertiajs/vue3'
import { ArrowLeft } from '@lucide/vue'

defineProps<{ href: string; label: string }>()
</script>

<template>
  <Link
    :href="href"
    class="mb-6 inline-flex items-center gap-2 text-xs text-muted-foreground hover:text-primary"
  >
    <ArrowLeft :size="16" aria-hidden="true" /> {{ label }}
  </Link>
</template>
