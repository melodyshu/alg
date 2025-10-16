#!/bin/bash

# PostgreSQL扩展自动化安装脚本
# 安装 wal2json, age, 和 ip4r 扩展

set -e  # 遇到错误立即退出

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 日志函数
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# 安装 wal2json 扩展
install_wal2json() {
    log_info "开始安装 wal2json..."
    
    local TAR_FILE="wal2json-wal2json_2_6.tar.gz"
    local EXTRACT_DIR="wal2json-wal2json_2_6"
    
    # 检查tar文件是否存在
    if [ ! -f "$TAR_FILE" ]; then
        log_error "找不到文件: $TAR_FILE"
        return 1
    fi
    
    # 解压
    log_info "正在解压 $TAR_FILE..."
    tar -zxf "$TAR_FILE"
    
    # 进入目录并编译安装
    if [ ! -d "$EXTRACT_DIR" ]; then
        log_error "解压后找不到目录: $EXTRACT_DIR"
        return 1
    fi
    
    cd "$EXTRACT_DIR"
    
    log_info "正在编译 wal2json..."
    make
    
    log_info "正在安装 wal2json..."
    make install
    
    cd ..
    
    log_info "wal2json 安装完成!"
    return 0
}

# 安装 age 扩展
install_age() {
    log_info "开始安装 apache-age..."
    
    local TAR_FILE="apache-age-1.5.0-src.tar.gz"
    local EXTRACT_DIR="apache-age-1.5.0"
    
    # 检查tar文件是否存在
    if [ ! -f "$TAR_FILE" ]; then
        log_error "找不到文件: $TAR_FILE"
        return 1
    fi
    
    # 解压
    log_info "正在解压 $TAR_FILE..."
    tar -zxf "$TAR_FILE"
    
    # 进入目录并编译安装
    if [ ! -d "$EXTRACT_DIR" ]; then
        log_error "解压后找不到目录: $EXTRACT_DIR"
        return 1
    fi
    
    cd "$EXTRACT_DIR"
    
    log_info "正在编译 apache-age..."
    make
    
    log_info "正在安装 apache-age..."
    make install
    
    cd ..
    
    log_info "apache-age 安装完成!"
    return 0
}

# 安装 ip4r 扩展
install_ip4r() {
    log_info "开始安装 ip4r..."
    
    local TAR_FILE="ip4r-2.4.2.tar.gz"
    local EXTRACT_DIR="ip4r-2.4.2"
    
    # 检查tar文件是否存在
    if [ ! -f "$TAR_FILE" ]; then
        log_error "找不到文件: $TAR_FILE"
        return 1
    fi
    
    # 解压
    log_info "正在解压 $TAR_FILE..."
    tar -zxf "$TAR_FILE"
    
    # 进入目录并编译安装
    if [ ! -d "$EXTRACT_DIR" ]; then
        log_error "解压后找不到目录: $EXTRACT_DIR"
        return 1
    fi
    
    cd "$EXTRACT_DIR"
    
    log_info "正在编译 ip4r..."
    make
    
    log_info "正在安装 ip4r..."
    make install
    
    cd ..
    
    log_info "ip4r 安装完成!"
    return 0
}

# 主函数
main() {
    log_info "========================================"
    log_info "PostgreSQL 扩展自动化安装脚本"
    log_info "========================================"
    
    # 检查是否有root权限
    if [ "$EUID" -ne 0 ]; then 
        log_warning "建议使用 root 或 sudo 权限运行此脚本"
    fi
    
    # 保存初始目录
    INITIAL_DIR=$(pwd)
    
    # 安装计数器
    SUCCESS_COUNT=0
    FAIL_COUNT=0
    
    # 安装 wal2json
    if install_wal2json; then
        ((SUCCESS_COUNT++))
    else
        log_error "wal2json 安装失败"
        ((FAIL_COUNT++))
    fi
    cd "$INITIAL_DIR"
    
    echo ""
    
    # 安装 age
    if install_age; then
        ((SUCCESS_COUNT++))
    else
        log_error "apache-age 安装失败"
        ((FAIL_COUNT++))
    fi
    cd "$INITIAL_DIR"
    
    echo ""
    
    # 安装 ip4r
    if install_ip4r; then
        ((SUCCESS_COUNT++))
    else
        log_error "ip4r 安装失败"
        ((FAIL_COUNT++))
    fi
    cd "$INITIAL_DIR"
    
    # 输出总结
    echo ""
    log_info "========================================"
    log_info "安装总结"
    log_info "========================================"
    log_info "成功安装: $SUCCESS_COUNT 个扩展"
    if [ $FAIL_COUNT -gt 0 ]; then
        log_error "失败: $FAIL_COUNT 个扩展"
        exit 1
    else
        log_info "所有扩展安装成功!"
        exit 0
    fi
}

# 执行主函数
main
