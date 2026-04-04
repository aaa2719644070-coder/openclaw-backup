#!/usr/bin/env python3
"""统计当前目录下所有 .md 文件的行数，按行数降序输出。"""

import os
import glob


def main():
    files = glob.glob("*.md")
    if not files:
        print("当前目录下没有 .md 文件")
        return

    results = []
    for f in files:
        with open(f, encoding="utf-8") as fh:
            lines = sum(1 for _ in fh)
        results.append((lines, f))

    results.sort(reverse=True)

    for lines, name in results:
        print(f"{lines:>6}  {name}")


if __name__ == "__main__":
    main()
