import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './tests',

  timeout: 30_000,

  expect: {
    timeout: 10_000,
  },

  fullyParallel: false,

  forbidOnly: !!process.env.CI,

  retries: process.env.CI ? 2 : 0,

  workers: process.env.CI ? 1 : undefined,

  reporter: [
    ['list'],

    [
      'html',
      {
        outputFolder: 'reports/playwright',
        open: 'never'
      }
    ],

    [
      'junit',
      {
        outputFile: 'reports/junit/results.xml'
      }
    ]
  ],

  use: {
    baseURL: process.env.MYDOT_BASE_URL,

    headless: true,

    screenshot: 'only-on-failure',

    video: 'retain-on-failure',

    trace: 'retain-on-failure',

    actionTimeout: 10_000,

    navigationTimeout: 30_000
  },

  projects: [
    {
      name: 'chromium',
      use: {
        ...devices['Desktop Chrome']
      }
    },

    {
      name: 'iphone-13',
      use: {
        ...devices['iPhone 13']
      }
    },

    {
      name: 'android',
      use: {
        ...devices['Galaxy S9+']
      }
    }
  ]
});