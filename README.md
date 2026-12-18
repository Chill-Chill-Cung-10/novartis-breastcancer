# Novartis Breast Cancer · GitHub và Kaggle

Bạn có thể yêu cầu Codex trong cuộc trò chuyện kiểm tra dữ liệu, cập nhật mã, chạy notebook Kaggle và đọc kết quả. GitHub lưu lịch sử mã nguồn để mỗi thử nghiệm có thể truy về một commit. Kaggle chạy thử nghiệm trên GPU và giữ dữ liệu cuộc thi.

```mermaid
flowchart LR
    U[Bạn] --> C[ChatGPT / Codex]
    C <-->|MCP đọc mã, issue và PR| G[GitHub]
    C -->|Git push mã đã kiểm tra| G
    C <-->|MCP tra cứu và theo dõi| K[Kaggle]
    C -->|Kaggle CLI chạy script hoặc notebook| K
    K -->|Kết quả, log và chỉ số| C
```

## Kiểm tra quyền truy cập

- GitHub MCP dùng tài khoản `nWind9218` từ GitHub CLI trên máy này. MCP có quyền đọc. Thao tác ghi lên [repo riêng tư](https://github.com/nWind9218/novartis-breastcancer) dùng Git. Mở lại Codex hoặc mở phiên mới để nạp cấu hình MCP.
- Kaggle CLI dùng đăng nhập qua trình duyệt với `uvx --with six kaggle==2.2.5 auth login`. Trên máy này, Kaggle MCP dùng máy chủ chính thức `https://www.kaggle.com/mcp` và lấy thông tin xác thực từ phiên Kaggle CLI qua trình trợ giúp cục bộ của Codex. Giữ thông tin xác thực trên máy và ngoài repo. [Tài liệu Kaggle MCP](https://www.kaggle.com/docs/mcp)
- Mở [trang dữ liệu cuộc thi](https://www.kaggle.com/competitions/novartis-breastcancer/data) để xác nhận quyền tham gia. Kiểm tra danh sách tệp bằng `uvx --with six kaggle==2.2.5 competitions files -c novartis-breastcancer`.

## Chạy thử GPU T4

Chạy từ thư mục repo bằng PowerShell, với `USERNAME` là tên tài khoản Kaggle. Script sẽ tạo một Kaggle kernel riêng tư. Bài kiểm tra dùng tensor nhỏ để xác nhận GPU và CUDA mà không cần dữ liệu cuộc thi.

```powershell
.\scripts\kaggle-t4.ps1 -KaggleUser USERNAME -Action Run
.\scripts\kaggle-t4.ps1 -KaggleUser USERNAME -Action Status
.\scripts\kaggle-t4.ps1 -KaggleUser USERNAME -Action Output
```

Lệnh `Run` yêu cầu `NvidiaTeslaT4`. Xem `artifacts/t4-check/gpu-check.json` để biết tên và số lượng GPU mà Kaggle cấp thực tế. Khi viết notebook phân tích, gắn nguồn cuộc thi `novartis-breastcancer` vào notebook riêng tư và ghi commit, thiết lập chia tập, metric và kết quả vào log thử nghiệm. Codex có thể đối chiếu chất lượng dữ liệu, thiết kế validation và chi phí chạy GPU trước khi đẩy mã lên GitHub. Thư mục `data/`, `artifacts/` và `runs/` nằm ngoài lịch sử Git.
