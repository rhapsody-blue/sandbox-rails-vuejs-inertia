<script setup lang="ts">
import { Link, useForm } from '@inertiajs/vue3'
import { Check, ChevronDown } from '@lucide/vue'
import { computed } from 'vue'
import AlertMessage from '@/components/ui/AlertMessage.vue'
import { createTaskPath, taskPath } from '@/lib/routes'
import { buttonClasses, fieldClasses } from '@/lib/ui'
import { TITLE_MAX_LENGTH, type StatusOption, type Task, type TaskStatus } from '@/types/task'

// Shared by the new and edit pages. The status select appears only when editing.
const props = defineProps<{
  task?: Task
  statusOptions?: StatusOption[]
  submitLabel: string
  cancelHref: string
}>()

type TaskFormData = { title: string; description: string; status?: TaskStatus }

const form = useForm<TaskFormData>({
  title: props.task?.title ?? '',
  description: props.task?.description ?? '',
  ...(props.task ? { status: props.task.status } : {}),
}).transform((data) => ({ task: data }))

const editing = computed(() => props.task !== undefined)

// Messages for one field, e.g. "Title is required" (TasksController#inertia_errors).
function errorFor(field: keyof TaskFormData | 'base'): string | undefined {
  const messages = (form.errors as Record<string, string[] | string | undefined>)[field]
  if (!messages) return undefined
  return Array.isArray(messages) ? messages.join(', ') : messages
}

// aria attributes linking an invalid field to its messages.
function fieldAria(field: keyof TaskFormData) {
  return errorFor(field)
    ? { 'aria-invalid': true, 'aria-describedby': `task_${field}_error` }
    : { 'aria-invalid': undefined, 'aria-describedby': undefined }
}

function submit() {
  if (props.task) form.patch(taskPath(props.task.id))
  else form.post(createTaskPath())
}
</script>

<template>
  <form class="grid gap-5" @submit.prevent="submit">
    <AlertMessage v-if="errorFor('base')">{{ errorFor('base') }}</AlertMessage>

    <div class="grid gap-2 text-xs font-semibold text-foreground/80">
      <label for="task_title">Task name <span class="text-rose-600">*</span></label>
      <input
        id="task_title"
        v-model="form.title"
        type="text"
        name="task[title]"
        required
        :maxlength="TITLE_MAX_LENGTH"
        placeholder="e.g. Prepare project proposal"
        :class="fieldClasses('h-9 py-1')"
        v-bind="fieldAria('title')"
      />
      <p
        v-if="errorFor('title')"
        id="task_title_error"
        class="text-xs font-normal text-destructive"
      >
        {{ errorFor('title') }}
      </p>
    </div>

    <div class="grid gap-2 text-xs font-semibold text-foreground/80">
      <label for="task_description">
        Description <span class="ml-1 text-[11px] font-normal text-muted-foreground">Optional</span>
      </label>
      <textarea
        id="task_description"
        v-model="form.description"
        name="task[description]"
        rows="5"
        placeholder="Add a few details to help you get started..."
        :class="fieldClasses('min-h-28 resize-y py-2')"
        v-bind="fieldAria('description')"
      />
      <p
        v-if="errorFor('description')"
        id="task_description_error"
        class="text-xs font-normal text-destructive"
      >
        {{ errorFor('description') }}
      </p>
    </div>

    <div v-if="editing" class="grid gap-2 text-xs font-semibold text-foreground/80">
      <label for="task_status">Status</label>
      <div class="relative">
        <select
          id="task_status"
          v-model="form.status"
          name="task[status]"
          :class="fieldClasses('h-9 appearance-none pr-8')"
          v-bind="fieldAria('status')"
        >
          <option v-for="option in statusOptions" :key="option.value" :value="option.value">
            {{ option.label }}
          </option>
        </select>
        <ChevronDown
          :size="16"
          class="pointer-events-none absolute top-1/2 right-2.5 -translate-y-1/2 text-muted-foreground"
          aria-hidden="true"
        />
      </div>
      <p
        v-if="errorFor('status')"
        id="task_status_error"
        class="text-xs font-normal text-destructive"
      >
        {{ errorFor('status') }}
      </p>
    </div>

    <div
      class="flex items-center justify-between gap-4 border-t pt-4 text-[10px] text-muted-foreground max-sm:flex-col max-sm:items-start"
    >
      <span><span class="text-rose-600">*</span> Required field</span>
      <div class="flex items-center gap-2 self-end">
        <Link :href="cancelHref" :class="buttonClasses({ variant: 'outline', size: 'form' })"
          >Cancel</Link
        >
        <button type="submit" :class="buttonClasses({ size: 'form' })" :disabled="form.processing">
          <template v-if="form.processing">Saving…</template>
          <template v-else><Check :size="17" aria-hidden="true" /> {{ submitLabel }}</template>
        </button>
      </div>
    </div>
  </form>
</template>
