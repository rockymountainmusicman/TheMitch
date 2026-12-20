# TheMitch

A micro pitch-shift doubler VST3 and standalone app. The left voice is shifted up and the right voice down by a few cents, each with its
own short delay, which thickens and widens a mono or stereo source without a swirling chorus sound.

This is an independent design built from general knowledge of how micro pitch-shift doublers work. It is not a model of, and is not
affiliated with or endorsed by, any hardware or software maker.

## Controls
* **Detune** 0 to 50 cents, **Delay** 0 to 40 ms (the right voice uses 1.25x the delay), **Width** (0% = both voices centred, 100% = hard L/R),
  **Mix**, **Tone** (wet low-pass), **Output**.
* The shifter is a two-tap crossfading delay line, so the wet signal has a fixed delay (the Delay knob) and keeps unity gain; the dry
  signal is not delayed. Mix 0 is bit-for-bit the input. Mono in is copied to both sides. 9 presets. The window is resizable.

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / uFx Presets / TheMitch` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the TheMitch built into The Workshop.

## Build
Push to GitHub; Actions builds the VST3 and standalone app with JUCE 8, runs the DSP test and builds a Windows installer.
Manufacturer: uFx (`uFx1`), plugin code `Mtch`.
