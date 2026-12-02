import js from '@eslint/js'
import prettier from 'eslint-config-prettier'
import vue from 'eslint-plugin-vue'
import globals from 'globals'
import tseslint from 'typescript-eslint'

export default tseslint.config(
  {
    ignores: ['node_modules/', 'public/', 'tmp/', 'vendor/', 'coverage/'],
  },
  js.configs.recommended,
  ...tseslint.configs.recommended,
  ...vue.configs['flat/recommended'],
  {
    files: ['**/*.vue'],
    languageOptions: {
      parserOptions: { parser: tseslint.parser },
    },
  },
  {
    languageOptions: {
      globals: { ...globals.browser },
    },
  },
  // Inertia pages are named after controller actions (Tasks/Index.vue, Errors/Error.vue).
  {
    files: ['app/frontend/pages/**/*.vue'],
    rules: { 'vue/multi-word-component-names': 'off' },
  },
  // Formatting is Prettier's job; turn off the rules that conflict with it.
  prettier,
)
