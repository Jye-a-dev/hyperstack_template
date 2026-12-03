# Hyperstack SPA Template (`hyperstack_template`)

Template khởi tạo ứng dụng **Single Page Application (CSR)** viết bằng **Ruby Hyperstack (`HyperComponent`)** biên dịch sang JavaScript qua **Opal**, kết hợp **Vite**, **TypeScript** và **Tailwind CSS v4**, tổ chức theo kiến trúc **Thin Pages + Feature-Based Hybrid**.

## 1. Tech Stack & Phiên bản đã cài đặt

| Thành phần         | Công nghệ / Gói                                                                                | Phiên bản                                  | Vai trò                                                         |
| ------------------ | ---------------------------------------------------------------------------------------------- | ------------------------------------------ | --------------------------------------------------------------- |
| Ngôn ngữ Client    | Ruby + `opal`                                                                                  | `3.3.13` / `1.8.3`                         | Viết logic & UI bằng Ruby, biên dịch sang JS                    |
| Component DSL      | `hyper-component` (`hyper-state`, `hyperstack-config`)                                         | `1.0.alpha1.8`                             | Reactive UI (`HyperComponent`, `Hyperstack::State::Observable`) |
| Opal Support       | `opal-activesupport` / `opal-browser`                                                          | `0.3.3` / `0.2.0`                          | ActiveSupport & Browser DOM wrappers cho Opal                   |
| Ruby Validation    | `dry-validation` (`dry-schema`)                                                                | `1.11.1` (`1.17.0`)                        | Kiểm tra schema/contract domain phía Ruby                       |
| Ruby Type Check    | `steep` / `rbs`                                                                                | `2.1.0` / `4.2.0`                          | Kiểm tra kiểu tĩnh cho `app/hyperstack/**` qua `sig/*.rbs`      |
| Ruby Linter        | `rubocop`                                                                                      | `1.93.0`                                   | Chuẩn hoá mã nguồn Ruby 3.3                                     |
| Build & Dev Server | `vite`                                                                                         | `^8.4.1`                                   | Dev server HMR, bundling & preview                              |
| Styling            | `tailwindcss` + `@tailwindcss/vite`                                                            | `^4.3.5`                                   | Tailwind CSS v4 (CSS-first, không dùng `tailwind.config.js`)    |
| Bridge & Utils     | `typescript`, `zod`, `dotenv`, `lucide`, `clsx`, `tailwind-merge`                              | `^6.0.3`, `^4.6.7`, `^18.0.10`, `^1.87.0`  | Bridge JS/TS, validate `.env`, class helpers                    |
| Quality Gates      | `eslint`, `prettier`, `prettier-plugin-tailwindcss`, `husky`, `lint-staged`, `@commitlint/cli` | `^10.16.0`, `^3.10.2`, `^9.1.7`, `^21.3.0` | Lint, format, pre-commit & Conventional Commits                 |

## 2. Yêu cầu hệ thống

- **Ruby** `>= 3.3` (đã cấu hình với `Ruby 3.3.13` + `Bundler 2.5.22`)
- **Node.js** `>= 22` (xem `.nvmrc`) và **npm** `>= 10`
- **Git** (bắt buộc cho `husky` hooks)

## 3. Khởi chạy nhanh (Quick Start)

```bash
# 1. Cài đặt gem cô lập trong vendor/bundle
bundle config set --local path vendor/bundle
bundle install

# 2. Cài đặt gói npm và kích hoạt git hooks
npm install

# 3. Tạo file môi trường từ mẫu
cp .env.example .env

# 4. Chạy dev server (Opal compiler + watch + Vite tại http://localhost:5000)
npm run dev
```

Mở trình duyệt tại **http://localhost:5000**.

## 4. Biến môi trường (`.env`)

Mọi biến môi trường được khai báo trong `.env.example`, đọc qua `dotenv` trong `vite.config.ts` và validate bằng **Zod** trong `src/config/env.ts`. Có thể ghi đè trực tiếp bằng biến môi trường hệ thống (ví dụ `PORT=5003 npm run dev`) mà không cần sửa `.env`.

| Biến                | Mặc định (`.env.example`)   | Mô tả                                      |
| ------------------- | --------------------------- | ------------------------------------------ |
| `PORT`              | `5000`                      | Cổng chạy Vite dev server & preview server |
| `VITE_APP_URL`      | `http://localhost:5000`     | URL công khai của ứng dụng client          |
| `VITE_API_BASE_URL` | `http://localhost:8000/api` | Base URL gọi backend API                   |

## 5. Cấu trúc thư mục

```text
hyperstack_template/
├── app/
│   └── hyperstack/
│       ├── application.rb                    # Entrypoint Opal & mount Pages::HomePage
│       ├── config/env.rb                     # Đọc runtime env từ window.__APP_ENV__
│       ├── components/
│       │   ├── hyper_component.rb            # Base class HyperComponent / Hyperstack::Component::Base
│       │   └── ui/                           # UI primitives (Badge, Button, Card)
│       ├── features/
│       │   └── example/
│       │       ├── api/                      # Gọi API & seed dữ liệu
│       │       ├── components/               # Feature components (ExampleWidget)
│       │       ├── schemas/                  # Dry::Validation::Contract & Opal validator
│       │       ├── services/                 # Nghiệp vụ & điều phối store
│       │       └── types/                    # Domain models & constants
│       ├── pages/                            # Thin pages (HomePage)
│       └── stores/                           # Reactive stores (Hyperstack::State::Observable)
├── scripts/
│   ├── compile_opal.rb                       # Biên dịch Opal + đóng gói react-runtime
│   ├── opal-build.mjs                        # Runner Node an toàn PATH trên Windows
│   ├── dev.mjs                               # Watch *.rb + chạy Vite dev server
│   ├── build.mjs                             # Build Opal + tsc + Vite production
│   ├── run-ruby-tool.mjs                     # Chạy steep/rubocop/ruby qua bundle exec
│   └── verify_contracts.rb                   # Kiểm thử Dry::Validation contract
├── sig/                                      # Chữ ký RBS cho Steep type-check
├── src/
│   ├── config/env.ts                         # Zod schema cho server & client env
│   ├── styles/main.css                       # Tailwind CSS v4 (@import 'tailwindcss')
│   ├── utils/cn.ts                           # clsx + tailwind-merge
│   ├── main.ts                               # Bootstrapper TS nạp Opal & CSS
│   └── vite-env.d.ts                         # Type declarations cho Vite & generated JS
├── .env.example
├── .rubocop.yml
├── AGENTS.md
├── CLAUDE.md
├── Gemfile
├── Steepfile
├── index.html
├── package.json
├── tsconfig.json
└── vite.config.ts
```

## 6. Danh sách npm scripts

| Lệnh                       | Tác dụng                                                                           |
| -------------------------- | ---------------------------------------------------------------------------------- |
| `npm run dev`              | Biên dịch Opal, theo dõi thay đổi `app/hyperstack/**/*.rb` và chạy Vite dev server |
| `npm run build`            | Biên dịch Opal production, kiểm tra `tsc --noEmit` và build `dist/` bằng Vite      |
| `npm run preview`          | Chạy Vite preview server từ thư mục `dist/`                                        |
| `npm run type-check`       | Chạy `bundle exec steep check` và `npx tsc --noEmit`                               |
| `npm run lint`             | Chạy `bundle exec rubocop` và `npx eslint .`                                       |
| `npm run format`           | Tự động sửa format bằng `rubocop -A` và `prettier --write .`                       |
| `npm run verify:contracts` | Chạy kiểm thử `Dry::Validation::Contract` phía Ruby                                |

## 7. Quy ước Commit (Conventional Commits)

Repository sử dụng `husky` + `commitlint` + `lint-staged`. Mọi commit message phải tuân thủ định dạng:

```text
<type>(<scope>): <mô tả ngắn gọn>
```

Các `type` hợp lệ: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.

Ví dụ:

```bash
git commit -m "feat(example): add filter controls to ExampleWidget"
```
