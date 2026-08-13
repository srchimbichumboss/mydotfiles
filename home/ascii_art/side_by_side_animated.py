#!/usr/bin/env python3
import os, re, sys, subprocess, pty, select, time

def strip_ansi(s):
    return re.sub(r'\x1b\[[0-9;]*[mK]', '', s)

# Directories
ascii_dir = os.path.expanduser("~/.ascii_art")
frames_dir = os.path.join(ascii_dir, "bat_frames")

# Load pre-rendered frames
if not os.path.exists(frames_dir):
    sys.exit(0)

frame_files = sorted([f for f in os.listdir(frames_dir) if f.startswith("frame_") and f.endswith(".txt")])
if not frame_files:
    sys.exit(0)

frames = []
for f in frame_files:
    with open(os.path.join(frames_dir, f)) as file:
        frames.append(file.read().splitlines())

# Run fastfetch to get system specs
env = os.environ.copy()
env["TERM"] = "xterm-256color"
env["COLORTERM"] = "truecolor"
env.pop("NO_COLOR", None)

master, slave = pty.openpty()
proc = subprocess.Popen(
    ["fastfetch"],
    stdout=slave, stderr=slave,
    env=env, close_fds=True
)
os.close(slave)

chunks = []
while True:
    try:
        r, _, _ = select.select([master], [], [], 0.5)
        if not r:
            break
        data = os.read(master, 4096)
        if not data:
            break
        chunks.append(data)
    except OSError:
        break

proc.wait()
os.close(master)

fetch_text = b"".join(chunks).decode("utf-8", errors="replace")
fetch_lines = fetch_text.splitlines()

COL_WIDTH = 62
GAP = "   "

# Play animation
# We run 2 full loops of the 25 frames (50 frames total), taking ~3 seconds
loops = 2
delay = 0.06

# Ensure cursor is visible at the end, but hide during animation
sys.stdout.write("\x1b[?25l")
sys.stdout.flush()

try:
    for loop in range(loops):
        for frame_idx, ascii_lines in enumerate(frames):
            # Combine lines side by side
            n = max(len(ascii_lines), len(fetch_lines))
            padded_ascii = ascii_lines + [""] * (n - len(ascii_lines))
            padded_fetch = fetch_lines + [""] * (n - len(fetch_lines))
            
            output = []
            for a, f in zip(padded_ascii, padded_fetch):
                visual = len(strip_ansi(a))
                pad = max(0, COL_WIDTH - visual)
                output.append(a + " " * pad + GAP + f)
            
            # Print the frame
            sys.stdout.write("\n".join(output) + "\n")
            sys.stdout.flush()
            
            # Sleep
            time.sleep(delay)
            
            # Move cursor back up to overwrite
            sys.stdout.write(f"\x1b[{n}A")
            sys.stdout.flush()

    # Print the final frame statically
    final_ascii = frames[-1]
    n = max(len(final_ascii), len(fetch_lines))
    padded_ascii = final_ascii + [""] * (n - len(final_ascii))
    padded_fetch = fetch_lines + [""] * (n - len(fetch_lines))
    output = []
    for a, f in zip(padded_ascii, padded_fetch):
        visual = len(strip_ansi(a))
        pad = max(0, COL_WIDTH - visual)
        output.append(a + " " * pad + GAP + f)
    sys.stdout.write("\n".join(output) + "\n")
    sys.stdout.flush()

finally:
    # Always restore cursor
    sys.stdout.write("\x1b[?25h")
    sys.stdout.flush()
