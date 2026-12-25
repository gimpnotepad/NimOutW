when defined(windows):
  proc GetStdHandle(nStdHandle: uint32): pointer {.stdcall, dynlib: "kernel32", importc.}
  proc WriteConsoleW(
    hConsoleOutput: pointer,
    lpBuffer: WideCString,
    nNumberOfCharsToWrite: uint32,
    lpNumberOfCharsWritten: ptr uint32,
    lpReserved: pointer
  ): int32 {.stdcall, dynlib: "kernel32", importc.}
  proc print*(str: string) =
    var written: uint32
    let wstr = newWideCString(str)
    discard WriteConsoleW(GetStdHandle(0xFFFFFFF5'u32),wstr,uint32(wstr.len),addr written,nil)
else:
  proc print*(str: string) =
    stdout.write(str)
