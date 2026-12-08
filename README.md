# LidClose-Control

> **Guide & Preview:** [amarnl.github.io/guides/lidclose-control.html](https://amarnl.github.io/guides/lidclose-control.html) · **Hub:** [amarnl.github.io](https://amarnl.github.io/)

Simple Windows batch utility (`LidClose_Control.bat`) using `powercfg` to quickly switch between **Keep Laptop ON when lid is closed** and **Normal sleep mode** (on AC and battery).

## Features

- Displays current Lid Close Action (`LIDACTION`) and Idle Sleep Timeout (`STANDBYIDLE`) for both AC and DC power
- **[1] Keep laptop ON when lid is closed:** sets Lid Action = `Do nothing` (`0`) and Idle Sleep = `Never` (`0`)
- **[2] Normal sleep mode:** restores Lid Action = `Sleep` (`1`) and Idle Sleep = `5m AC / 3m DC`
- Verifies and prints the applied `powercfg` settings immediately

## Usage

Run `LidClose_Control.bat` on Windows 10/11 and choose option `1`, `2`, or `3`.
