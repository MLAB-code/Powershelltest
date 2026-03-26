# Detection Test Script - Shellcode Pattern Simulation
# For detection validation only - does not execute
# Repo: MLAB-code/Powershelltest

# Pattern 1 - P/Invoke DllImport declaration (no execution)
$c = '[DllImport("kernel32.dll")]public static extern IntPtr VirtualAlloc(IntPtr lpAddress, uint dwSize, uint flAllocationType, uint flProtect);[DllImport("kernel32.dll")]public static extern IntPtr CreateThread(IntPtr lpThreadAttributes, uint dwStackSize, IntPtr lpStartAddress, IntPtr lpParameter, uint dwCreationFlags, IntPtr lpThreadId);[DllImport("msvcrt.dll")]public static extern IntPtr memset(IntPtr dest, uint src, uint count);'

# Pattern 2 - Byte array shellcode signature (null bytes only - inert)
[Byte[]]$z = 0xfc,0xe8,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00

# Pattern 3 - RWX flag reference (not called)
$rwxFlag = 0x40

# Pattern 4 - VirtualAlloc reference (not called)
$allocType = 0x1000

Write-Host "Detection test complete - no execution occurred"
