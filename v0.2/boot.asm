[org 0x7C00]
[bits 16]

start:
    jmp main_loop

main_loop:
    mov si, prompt
    call print_string
    call read_line
    call execute
    jmp main_loop

; ============ 打印字符串 ============
print_string:
    mov ah, 0x0E
.loop:
    lodsb
    or al, al
    jz .done
    int 0x10
    jmp .loop
.done:
    ret

; ============ 换行 ============
newline:
    mov ah, 0x0E
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10
    ret

; ============ 读取一行输入 ============
read_line:
    mov di, buffer
    mov cx, 0
.read:
    mov ah, 0x00
    int 0x16
    cmp al, 0x0D        ; 回车
    je .done
    cmp al, 0x08        ; 退格
    je .backspace
    cmp cx, 63
    jae .read
    stosb
    inc cx
    mov ah, 0x0E
    int 0x10
    jmp .read
.backspace:
    test cx, cx
    jz .read
    dec cx
    dec di
    mov ah, 0x0E
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    jmp .read
.done:
    mov al, 0
    stosb
    call newline
    ret

; ============ 执行命令 ============
execute:
    ; 检查 ver
    mov si, buffer
    mov di, cmd_ver
    call strcmp
    jc .is_ver
    ; 检查 help
    mov si, buffer
    mov di, cmd_help
    call strcmp
    jc .is_help
    ; 检查 clear
    mov si, buffer
    mov di, cmd_clear
    call strcmp
    jc .is_clear
    ; 检查 echo
    mov si, buffer
    mov di, cmd_echo
    call strcmp_prefix
    jc .is_echo
    ; 未知命令
    mov si, bad_cmd
    call print_string
    call newline
    ret

.is_ver:
    mov si, sys_name
    call print_string
    mov si, ver_hex
    call print_string
    mov si, close_paren
    call print_string
    call newline
    ret

.is_help:
    mov si, help_text
    call print_string
    call newline
    ret

.is_clear:
    mov ah, 0x00
    mov al, 0x03
    int 0x10
    ret

.is_echo:
    mov si, buffer
    add si, 5          ; 跳过 "echo "
    call print_string
    call newline
    ret

; ============ 字符串比较（完全匹配） ============
strcmp:
.loop:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .ne
    test al, al
    jz .eq
    inc si
    inc di
    jmp .loop
.ne:
    clc
    ret
.eq:
    stc
    ret

; ============ 字符串比较（前缀匹配） ============
strcmp_prefix:
.loop:
    mov al, [di]
    test al, al
    jz .eq
    mov bl, [si]
    cmp al, bl
    jne .ne
    inc si
    inc di
    jmp .loop
.ne:
    clc
    ret
.eq:
    stc
    ret

; ============ 数据 ============
prompt      db 0x0D, 0x0A, 'D:\>', 0
sys_name    db 'Dindows v0.2(', 0
ver_hex     db '0102', 0
close_paren db ')', 0
bad_cmd     db 'Bad command or file name', 0
cmd_ver     db 'ver', 0
cmd_help    db 'help', 0
cmd_clear   db 'clear', 0
cmd_echo    db 'echo ', 0
help_text   db 'Commands: ver, help, clear, echo', 0
buffer      times 64 db 0

times 510-($-$$) db 0
dw 0xAA55