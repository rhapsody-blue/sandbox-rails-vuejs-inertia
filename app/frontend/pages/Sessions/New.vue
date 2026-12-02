<script setup lang="ts">
import { Head, useForm, usePage } from '@inertiajs/vue3'
import { Check } from '@lucide/vue'
import AlertMessage from '@/components/ui/AlertMessage.vue'
import { sessionPath } from '@/lib/routes'
import { buttonClasses, fieldClasses } from '@/lib/ui'

// Login page (SessionsController#new), rendered without the sidebar.
// Wrong credentials and rate limiting come back as flash.alert.
const page = usePage()

const form = useForm({ email_address: '', password: '' })

function submit() {
  form.post(sessionPath(), { onFinish: () => form.reset('password') })
}
</script>

<template>
  <Head title="Log in" />
  <main class="grid min-h-screen place-items-center px-6 py-12">
    <section class="w-full max-w-sm rounded-xl border bg-card p-8 text-card-foreground shadow-sm">
      <div class="mb-6 grid size-11 place-items-center rounded-xl bg-brand text-brand-foreground">
        <Check :size="22" :stroke-width="3" aria-hidden="true" />
      </div>
      <h1 class="text-2xl font-bold">Welcome to Task Manager</h1>
      <p class="mt-2 text-sm leading-6 text-muted-foreground">
        Sign in to create and manage your tasks.
      </p>

      <div v-if="page.flash.alert" class="mt-4">
        <AlertMessage>{{ page.flash.alert }}</AlertMessage>
      </div>

      <form class="mt-6 grid gap-4" @submit.prevent="submit">
        <div class="grid gap-2 text-xs font-semibold text-foreground/80">
          <label for="email_address">Email address</label>
          <input
            id="email_address"
            v-model="form.email_address"
            type="email"
            name="email_address"
            required
            autofocus
            autocomplete="username"
            :class="fieldClasses('h-9 py-1')"
          />
        </div>

        <div class="grid gap-2 text-xs font-semibold text-foreground/80">
          <label for="password">Password</label>
          <input
            id="password"
            v-model="form.password"
            type="password"
            name="password"
            required
            autocomplete="current-password"
            maxlength="72"
            :class="fieldClasses('h-9 py-1')"
          />
        </div>

        <button
          type="submit"
          :class="[buttonClasses({ size: 'form' }), 'mt-2 w-full']"
          :disabled="form.processing"
        >
          {{ form.processing ? 'Logging in…' : 'Log in' }}
        </button>
      </form>
    </section>
  </main>
</template>
