"""Read the PE resource table and match the seven icon payloads to the ICO."""
import ctypes as c
from pathlib import Path
import struct
import sys

kernel = c.WinDLL("kernel32", use_last_error=True)
ptr = c.c_void_p
for name, args, result in [
    ("LoadLibraryExW", [c.c_wchar_p, ptr, c.c_uint], ptr),
    ("FindResourceW", [ptr, ptr, ptr], ptr),
    ("LoadResource", [ptr, ptr], ptr),
    ("LockResource", [ptr], ptr),
    ("SizeofResource", [ptr, ptr], c.c_uint),
    ("FreeLibrary", [ptr], c.c_int),
]:
    method = getattr(kernel, name)
    method.argtypes, method.restype = args, result


def resource(handle, kind, ident):
    ref = kernel.FindResourceW(handle, ident, kind)
    data = ref and kernel.LoadResource(handle, ref)
    address = data and kernel.LockResource(data)
    if not address:
        raise c.WinError(c.get_last_error())
    return c.string_at(address, kernel.SizeofResource(handle, ref))


def verify(executable):
    # LOAD_LIBRARY_AS_DATAFILE avoids executing any code from the program.
    handle = kernel.LoadLibraryExW(str(executable.resolve()), None, 2)
    if not handle:
        raise c.WinError(c.get_last_error())
    try:
        ico = Path("windows/runner/resources/app_icon.ico").read_bytes()
        group = resource(handle, 14, 101)
        if not group[:6] == ico[:6] == struct.pack("<HHH", 0, 1, 7):
            raise ValueError("Unexpected group icon directory")
        frames = set()
        for index in range(7):
            ident = struct.unpack_from("<H", group, 18 + 14 * index)[0]
            frames.add(resource(handle, 3, ident))
        for index, side in enumerate([16, 24, 32, 48, 64, 128, 256]):
            size, start = struct.unpack_from("<II", ico, 14 + 16 * index)
            frame = ico[start:start + size]
            if frame not in frames or struct.unpack_from(">II", frame, 16) != (side, side):
                raise ValueError(f"EXE missing approved {side}px icon")
            print(f"Windows icon {side}px matches the approved ICO")
    finally:
        kernel.FreeLibrary(handle)


if __name__ == "__main__":
    verify(Path(sys.argv[1]))
