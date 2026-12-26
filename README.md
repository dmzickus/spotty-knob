# Spotty Knob

A no-wiring smart dimmer knob for [Home Assistant](https://www.home-assistant.io/). Stick it next to a light switch or put it on your nightstand, then turn to dim, press to toggle. Good for renters: nothing gets wired into the wall.

Runs [ESPHome](https://esphome.io/), stays 100% local, and has no cloud or app.

![Case preview](docs/preview.png)

## New: light switch version (prototype)

![3D render of the light switch version](docs/spotty-knob-render.jpg)

*3D render. The prototype hasn't been built yet.*

A smaller version that fits over a light switch. It uses a Seeed XIAO ESP32-C3 and one rotary encoder, with four wires, no circuit board and no sensors. It's powered by a USB-C cable.

**Status:** the firmware compiles and the blueprint passes simulated tests, but nothing here has run on a real unit yet. The print files haven't been printed either, so start with the fit test.

- Print files: [`case/light-switch/`](case/light-switch/)
- Firmware: [`firmware/spotty-knob-c3.yaml`](firmware/spotty-knob-c3.yaml)
- Blueprint for lights, fans, speakers and blinds: [`blueprints/spotty-knob.yaml`](blueprints/spotty-knob.yaml)

| Encoder pin | XIAO ESP32-C3 pin |
|---|---|
| A | D1 |
| B | D2 |
| Push button | D3 |
| C, and the button's other pin | GND |

It can control up to three things. Set **Modes** to 2 or 3 on the knob's device page, then double press to move to the next one. It returns to the first after 30 seconds.

[![Import the blueprint](https://my.home-assistant.io/badges/blueprint_import.svg)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fgithub.com%2Fdmzickus%2Fspotty-knob%2Fblob%2Fmain%2Fblueprints%2Fspotty-knob.yaml)

The rest of this page covers the original version.

## What you need

- Home Assistant with smart lights already set up in it
- A USB power adapter (any phone charger works)

## Setup

1. **Plug it in** with the USB cable.
2. **Join it to Wi-Fi.** Two ways to do this:
   - Home Assistant's mobile app or the ESPHome dashboard may offer to set it up over Bluetooth, or
   - On your phone, join the Wi-Fi network called **`spotty-knob-xxxxxx`** and pick your home Wi-Fi in the page that opens.
3. **Add it to Home Assistant.** It shows up under **Settings → Devices & services** as a discovered ESPHome device. Click **Configure**.
4. **Install the blueprint:**

   [![Open your Home Assistant instance and show the blueprint import dialog.](https://my.home-assistant.io/badges/blueprint_import.svg)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fgithub.com%2Fdmzickus%2Fspotty-knob%2Fblob%2Fmain%2Fblueprints%2Fspotty-knob-light.yaml)

5. **Create an automation from the blueprint.** Pick the knob's **Rotation** sensor, its **Button** event, and the light you want to control.

## What the knob sends

| Entity | What it does |
|---|---|
| `sensor.spotty_knob_…_rotation` | Clicks turned since the last report, + for clockwise and − for counter-clockwise. Reports every 150 ms at most and returns to 0 after each report. |
| `event.spotty_knob_…_button` | `press`, `double_press`, `long_press` (held for 1 s) |
| `sensor.spotty_knob_…_temperature` / `_humidity` | Climate version only, reported every 30 s |

The blueprint covers the usual light setup. You can also use these entities in your own automations to control anything: volume, fan speed, scenes, and so on.

## Updates and customizing

The firmware is in [`firmware/spotty-knob.yaml`](firmware/spotty-knob.yaml). In the ESPHome dashboard, click **Adopt** on the knob to take over its config and update it wirelessly from then on.

## Repo layout

```
firmware/     ESPHome config
blueprints/   Home Assistant blueprint
case/         OpenSCAD source and printable STLs (base, lid, knob)
docs/         images
```

### Build it yourself

These are the parts in the current version: an ESP32 DevKit (30-pin), a KY-040 rotary encoder and an optional DHT11.

| Part | Pin |
|---|---|
| Encoder CLK | GPIO14 |
| Encoder DT | GPIO27 |
| Encoder SW | GPIO26 |
| DHT11 data | GPIO4 |

The case is parametric. Measure your parts and change the numbers at the top of `case/spotty-knob-case.scad`.

## License

[MIT](LICENSE). Made by [Dylan Zickus](https://dylanzickus.com) under Spotty Connection Labs.
