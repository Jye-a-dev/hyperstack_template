## Mô tả thay đổi

- Mô tả ngắn gọn mục đích của PR và các thay đổi chính.

## Loại thay đổi

- [ ] `feat`: Tính năng mới
- [ ] `fix`: Sửa lỗi
- [ ] `refactor`: Tái cấu trúc mã nguồn
- [ ] `docs`: Cập nhật tài liệu
- [ ] `chore`: Cập nhật cấu hình / tooling

## Checklist kiểm tra

- [ ] Đã chạy `npm run type-check` (Steep + TypeScript) không lỗi
- [ ] Đã chạy `npm run lint` (RuboCop + ESLint) không lỗi
- [ ] Đã chạy `npm run build` (Opal + Vite) thành công
- [ ] Không dùng cú pháp legacy `Hyperloop` hoặc cấu hình Tailwind v3
- [ ] Đã cập nhật `.env.example` và `sig/*.rbs` nếu thêm biến môi trường hoặc class Ruby mới
