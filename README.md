# DMI UV-indeks — KDE Plasma Widget

A minimal KDE Plasma 6 widget that displays the current UV index fetched directly
from the Danish Meteorological Institute (DMI).

## Screenshot

![Widget showing UV index in the panel](screenshot.png)

## Features

- Updates every 30 minutes
- Fetches live data from DMI's NinJo API
- Displays UV index with a sun icon ☀
- Uses decimal comma format (Danish style)

## Installation

    git clone https://github.com/tyxak/dmi-uv-plasmoid
    cd dmi-uv-plasmoid
    kpackagetool6 --install .

Then right-click your panel → Add Widgets → search for "DMI UV-indeks".

## Changing location

The widget is configured for Copenhagen (station ID 2618425) by default.
To use a different location:

1. Go to https://www.dmi.dk/vejr/
2. Search for your city
3. Open browser DevTools (F12) → Network tab
4. Look for a request to `ninjo2dmidk?cmd=llj&id=XXXXXXX`
5. Copy the `id` value
6. Edit `contents/ui/main.qml` and replace `2618425` with your station ID

## Requirements

- KDE Plasma 6
- Internet access to dmi.dk

## License

MIT
