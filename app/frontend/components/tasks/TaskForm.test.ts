import { mount } from '@vue/test-utils'
import { describe, expect, it } from 'vitest'
import TaskForm from './TaskForm.vue'
import type { StatusOption, Task } from '@/types/task'

const task: Task = {
  id: '00000000-0000-0000-0000-000000000001',
  title: 'Write specs',
  description: null,
  status: 'todo',
  statusLabel: 'To do',
}

const statusOptions: StatusOption[] = [
  { value: 'todo', label: 'To do' },
  { value: 'in_progress', label: 'In progress' },
  { value: 'done', label: 'Done' },
]

describe('TaskForm', () => {
  it('hides the status select when creating a task', () => {
    const wrapper = mount(TaskForm, { props: { submitLabel: 'Create task', cancelHref: '/' } })

    expect(wrapper.find('#task_status').exists()).toBe(false)
    expect(wrapper.find('button[type=submit]').text()).toBe('Create task')
  })

  it('shows the status select filled with the task when editing', () => {
    const wrapper = mount(TaskForm, {
      props: { task, statusOptions, submitLabel: 'Save changes', cancelHref: '/' },
    })

    expect((wrapper.find('#task_title').element as HTMLInputElement).value).toBe('Write specs')
    const select = wrapper.find('#task_status').element as HTMLSelectElement
    expect(select.value).toBe('todo')
    expect([...select.options].map((option) => option.text)).toEqual([
      'To do',
      'In progress',
      'Done',
    ])
  })

  it('links a field to its server error message', async () => {
    const wrapper = mount(TaskForm, { props: { submitLabel: 'Create task', cancelHref: '/' } })
    const vm = wrapper.vm as unknown as {
      form: { setError: (field: string, message: string) => void }
    }

    vm.form.setError('title', 'Title is required')
    await wrapper.vm.$nextTick()

    const input = wrapper.find('#task_title')
    expect(input.attributes('aria-invalid')).toBe('true')
    expect(input.attributes('aria-describedby')).toBe('task_title_error')
    expect(wrapper.find('#task_title_error').text()).toBe('Title is required')
  })
})
