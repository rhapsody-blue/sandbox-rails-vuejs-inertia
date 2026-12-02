<script setup lang="ts">
import { Link } from '@inertiajs/vue3'
import { LogOut } from '@lucide/vue'
import { sessionPath } from '@/lib/routes'
import { buttonClasses } from '@/lib/ui'
import type { CurrentUser } from '@/types'

// Sidebar footer: who is signed in, and the Log out button.
defineProps<{ user: CurrentUser }>()
</script>

<template>
  <div class="mt-8 border-t pt-4 md:absolute md:inset-x-5 md:bottom-5">
    <p class="mb-2 truncate text-xs text-muted-foreground">
      Signed in as <span class="font-medium">{{ user.emailAddress }}</span>
      <template v-if="user.admin"> (admin)</template>
    </p>
    <Link
      :href="sessionPath()"
      method="delete"
      as="button"
      :class="buttonClasses({ variant: 'ghost', size: 'menu' })"
    >
      <LogOut :size="14" aria-hidden="true" />
      Log out
    </Link>
  </div>
</template>
