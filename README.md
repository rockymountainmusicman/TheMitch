# TheMitch

A micro pitch-shift doubler VST3 and standalone app. The left voice is shifted up and the right voice down by a few cents, each with its
own short delay, which thickens and widens a mono or stereo source without a swirling chorus sound.

This is an independent design built from general knowledge of how micro pitch-shift doublers work. It is not a model of, and is not
affiliated with or endorsed by, any hardware or software maker.

## Controls
* **Detune** 0 to 50 cents, **Delay** 0 to 40 ms (the right voice uses 1.25x the delay), **Width** (0% = both voices centred, 100% = hard L/R),
  **Mix**, **Tone** (wet low-pass), **Output**.
* The shifter is a two-tap crossfading delay line, so the wet signal has a fixed delay (the Delay knob) and keeps unity gain; the dry
  signal is not delayed. Mix 0 is bit-for-bit the input. Mono in is copied to both sides. 12 presets. The window is resizable.

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / Umberfield Presets / TheMitch` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the TheMitch built into The Workshop.

## Build
Push to GitHub; Actions builds the VST3 and standalone app with JUCE 8, runs the DSP test and builds a Windows installer.
Manufacturer: Umberfield Audio (`uFx1`), plugin code `Mtch`.

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **TheMitch-Windows** (from *Build*): run `TheMitch-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **TheMitch-Mac** (from *Build Mac*): open `TheMitch-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **TheMitch-Linux** (from *Build*): unpack `TheMitch-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. **Match** takes off afterwards what Volume added, so the
knob brings warmth without a jump in loudness; it is off by default. Factory presets leave the strip as it is, except the three named
after it: Bookends Off, Bookends On and Bookends Pushed.
