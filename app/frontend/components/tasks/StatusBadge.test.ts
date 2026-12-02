import { mount } from '@vue/test-utils'
import { describe, expect, it } from 'vitest'
import StatusBadge from './StatusBadge.vue'

describe('StatusBadge', () => {
  it('shows the label with the color of its status', () => {
    const wrapper = mount(StatusBadge, { props: { status: 'in_progress', label: 'In progress' } })

    expect(wrapper.text()).toBe('In progress')
    expect(wrapper.classes()).toContain('text-orange-700')
  })

  it('uses a different color for done tasks', () => {
    const wrapper = mount(StatusBadge, { props: { status: 'done', label: 'Done' } })

    expect(wrapper.classes()).toContain('text-emerald-700')
  })
})
