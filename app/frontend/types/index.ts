// Rails flash messages exposed to the pages (inertia_rails flash_keys).
export type FlashData = {
  notice?: string
  alert?: string
}

// Mirrors InertiaController's inertia_share.
export type CurrentUser = {
  emailAddress: string
  admin: boolean
}

// Props shared with every page.
export type SharedProps = {
  currentUser: CurrentUser | null
}
