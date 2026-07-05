# zn-carmode

A FiveM resource that adds a drift mode to vehicles, allowing players to toggle between normal and drift driving styles.

## Features

- Toggle drift mode with `/carmode` command (only available when driving)
- Interactive NUI interface to switch between normal and drift mode
- Visual feedback when drift mode is active
- Customizable drift force (currently hardcoded, but can be adjusted in the script)

## Installation

1. Download the latest release or copy this folder into your FiveM server's `resources` directory.
2. Ensure the folder name is `zn-carmode`.
3. Add the following line to your `server.cfg`:

   ```
   ensure zn-carmode
   ```

4. Restart your server.

## Usage

- While driving a vehicle, type `/carmode` in the chat to open the drift mode toggle interface.
- Use the NUI buttons to switch between "Normal" and "Drift" mode.
- When in drift mode, holding the steering (A/D) while accelerating (SHIFT) will apply drift physics to the vehicle.

## Configuration

The drift force and activation conditions can be adjusted in `client.lua`:

- Look for the `driftForce` calculation on line 78: `local driftForce = 0.65 * speed`
- Adjust the multiplier (0.65) to change the intensity of the drift effect.
- The control keys are defined as:
  - SHIFT (21) to activate drift force
  - A (34) and D (35) for steering

## Files

- `client.lua`: Main client-side script handling the drift logic and NUI callbacks.
- `html/index.html`: The user interface for toggling drift mode.
- `html/style.css`: Styling for the NUI.
- `html/script.js`: Frontend logic for the NUI.
- `fxmanifest.lua`: Manifest file for FiveM.

## Credits

Created by Zerion Development.

## License

This project is licensed under the MIT License - see the LICENSE file for details 
