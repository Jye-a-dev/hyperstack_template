import { z } from 'zod';

export const serverEnvSchema = z.object({
  PORT: z.coerce.number().int().min(1).max(65535).default(5000),
  VITE_APP_URL: z.url().default('http://localhost:5000'),
  VITE_API_BASE_URL: z.url().default('http://localhost:8000/api'),
});

export const clientEnvSchema = z.object({
  VITE_APP_URL: z.url().default('http://localhost:5000'),
  VITE_API_BASE_URL: z.url().default('http://localhost:8000/api'),
});

export type ServerEnv = z.infer<typeof serverEnvSchema>;
export type ClientEnv = z.infer<typeof clientEnvSchema>;

export function parseServerEnv(rawEnv: Record<string, string | undefined>): ServerEnv {
  return serverEnvSchema.parse({
    PORT: rawEnv.PORT,
    VITE_APP_URL: rawEnv.VITE_APP_URL,
    VITE_API_BASE_URL: rawEnv.VITE_API_BASE_URL,
  });
}

export function getClientEnv(): ClientEnv {
  const metaEnv = import.meta.env;
  return clientEnvSchema.parse({
    VITE_APP_URL: metaEnv.VITE_APP_URL,
    VITE_API_BASE_URL: metaEnv.VITE_API_BASE_URL,
  });
}
