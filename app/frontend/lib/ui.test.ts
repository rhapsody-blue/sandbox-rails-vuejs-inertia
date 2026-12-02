import { describe, expect, it } from 'vitest'
import { BUTTON_SIZES, BUTTON_VARIANTS, buttonClasses, cardClasses, fieldClasses } from './ui'

describe('buttonClasses', () => {
  it('uses the default variant and size', () => {
    const classes = buttonClasses()

    expect(classes).toContain(BUTTON_VARIANTS.default)
    expect(classes).toContain(BUTTON_SIZES.default)
  })

  it('combines the requested variant and size', () => {
    const classes = buttonClasses({ variant: 'destructiveOutline', size: 'icon' })

    expect(classes).toContain(BUTTON_VARIANTS.destructiveOutline)
    expect(classes).toContain(BUTTON_SIZES.icon)
    expect(classes).not.toContain(BUTTON_VARIANTS.default)
  })
})

describe('fieldClasses and cardClasses', () => {
  it('append extra classes', () => {
    expect(fieldClasses('h-9 py-1')).toMatch(/ h-9 py-1$/)
    expect(cardClasses('rounded-lg')).toMatch(/ rounded-lg$/)
  })

  it('do not add a trailing space without extras', () => {
    expect(fieldClasses()).not.toMatch(/\s$/)
  })
})
