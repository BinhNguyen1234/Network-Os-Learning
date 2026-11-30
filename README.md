# ComputerNetwork

Dự án học tập dùng ngôn ngữ **C** để thực hành các khái niệm về **hệ điều hành (OS)** và **mạng máy tính (Computer Network)**: quản lý bộ nhớ, process/thread, socket API cấp thấp (Berkeley sockets), v.v.

Viết bằng C thuần (chuẩn **C11**) vì đây là ngôn ngữ gốc của syscall và socket API trên Linux/Unix — giúp hiểu đúng cơ chế hệ thống mà không bị lớp trừu tượng của ngôn ngữ cấp cao che đi.

## Cấu trúc project

```
include/          header public của project
  greet.h
third_party/       header giả lập thư viện ngoài (ví dụ minh hoạ nhiều include path)
  mini_log.h
src/                implementation (.c)
  main.c
  greet.c
Makefile            build đơn giản bằng make, dùng cho Linux/WSL
CMakeLists.txt       build bằng CMake, cross-platform (hiện chỉ cấu hình preset cho Windows)
CMakePresets.json    preset Windows (Debug/Release) dùng với CMake + Ninja
```

## Build & chạy bằng Makefile (khuyến nghị cho Linux/WSL)

```bash
make        # compile từng file .c -> .o trong build/make/, rồi link thành executable
make run    # build rồi chạy luôn
make clean  # xoá build/make/
```

Executable xuất ra tại `build/make/ComputerNetwork`.

### Các flag compile đang dùng (`CFLAGS`)

| Flag | Ý nghĩa |
|---|---|
| `-std=c11` | Dùng chuẩn C11 |
| `-Wall -Wextra` | Bật warning để bắt lỗi sớm |
| `-g` | Nhúng debug info, dùng được với `gdb` |
| `-Iinclude` | Tìm header project trong `include/` |
| `-Ithird_party` | Tìm header thêm trong `third_party/` |

## Build bằng CMake (tuỳ chọn, cross-platform)

```bash
cmake -B build
cmake --build build
```

Trên Windows có thể dùng preset có sẵn:

```bash
cmake --preset windows-debug
cmake --build --preset windows-debug
```

## Mục tiêu học tập

- Nắm vững con trỏ, quản lý bộ nhớ, biên dịch nhiều file `.c`/`.h` trong C
- Hiểu quy trình build 2 pha: **compile** (`.c` → `.o`) và **link** (`.o` → executable)
- Dùng socket API (`socket()`, `bind()`, `connect()`, `send()/recv()`...) để thực hành lập trình mạng
- Thực hành các khái niệm OS: process, thread, memory, file descriptor
