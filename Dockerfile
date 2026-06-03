# =============================================================================
# WeChat MCP Server — Dockerfile
# =============================================================================
# 注意: WeChat-mcp 核心依赖 macOS cua-driver 桌面自动化。
# Docker 容器无法直接运行 WeChat 自动化。
#
# 这个 Dockerfile 提供:
#   1. 辅助层容器 — MCP 协议转发/代理
#   2. 构建测试 — 验证打包和安装
#   3. 文档参考 — 架构说明
#
# 完整的 WeChat 自动化必须在 macOS 宿主机运行。
# =============================================================================

FROM python:3.11-slim

LABEL maintainer="Lozzi"
LABEL description="WeChat MCP Server — macOS desktop automation for WeChat"
LABEL doc="核心功能依赖 macOS cua-driver，此容器仅提供辅助层"

WORKDIR /app
COPY pyproject.toml README.md ./
COPY wechat_mcp/ ./wechat_mcp/

RUN pip install --no-cache-dir -e .

EXPOSE 6790

# 注意: 此容器仅提供 MCP 协议代理层
# 完整 WeChat 自动化需要在 macOS 上通过 cua-driver 运行
CMD ["python", "-m", "wechat_mcp.server"]
