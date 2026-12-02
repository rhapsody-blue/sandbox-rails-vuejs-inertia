import { mount } from '@vue/test-utils'
import { describe, expect, it } from 'vitest'
import UserMenu from './UserMenu.vue'

describe('UserMenu', () => {
  it('shows the signed-in user and a Log out button', () => {
    const wrapper = mount(UserMenu, {
      props: { user: { emailAddress: 'alice@example.com', admin: false } },
    })

    expect(wrapper.text()).toContain('Signed in as alice@example.com')
    expect(wrapper.text()).not.toContain('(admin)')
    expect(wrapper.find('button').text()).toBe('Log out')
  })

  it('marks admins', () => {
    const wrapper = mount(UserMenu, {
      props: { user: { emailAddress: 'root@example.com', admin: true } },
    })

    expect(wrapper.text()).toContain('(admin)')
  })
})
