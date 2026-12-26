# Frutiger Aero: a Spicetify theme

A theme for [Spicetify](https://spicetify.app) inspired by the **Frutiger Aero** aesthetic (2005–2010): clear blue glass in the style of Windows Vista / 7 Aero, glossy highlights, and a wallpaper of blue sky, grass and water droplets. Accents in green.

![Home page](screenshots/home.jpg)

![Lyrics screen with the full wallpaper showing through](screenshots/letra.jpg)

## What the theme does

**Visuals**
- Wallpaper across the whole window, visible between the panels and almost uncovered in the main area
- **Clear blue glass** panels with glossy reflections, bright borders and soft shadows
- White text with a soft blue shadow, readable over both sky and grass
- **Home / Search / Your Library** menu at the top of the sidebar, with the library in its own glass box below
- Menus, tooltips and selections in translucent blue glass
- Play buttons as **glass spheres**: green on pages, white in the player; primary buttons as glossy pills
- Green progress and volume bars with a white knob
- **Multi-layer lens flare** that sweeps across cover art on hover: starburst, anamorphic streak, rainbow halo and coloured "ghosts"
- White lyrics over the wallpaper, with an aqua glow on the current line
- Blue glass behind the window buttons (minimize / maximize / close)

**Animations** (`theme.js`)
- **Water ripples** on every click

The following are off by default. Set `DECORACAO` to `true` to turn them on:
- **Floating bubbles** that drift around the window and **pop into droplets** when the mouse passes over them
- Iridescent bubbles rising behind the glass
- Sun rays, lens reflections, "aurora" bands and twinkling sparkles
- A goldfish and an aqua butterfly that wander by now and then

Decorative animations pause while Spotify is minimized.

## Installation

Requires [Spicetify](https://spicetify.app/docs/getting-started).

### From the Marketplace (easiest)

Open the **Marketplace** in Spotify, go to the **Themes** tab, search for **Frutiger Aero** and click **Install**.

### Manually, from the terminal

**Windows (PowerShell):**

```powershell
git clone https://github.com/aoi1231/spicetify-theme-frutigeraero "$env:APPDATA\spicetify\Themes\FrutigerAero"
spicetify config current_theme FrutigerAero color_scheme Branco inject_css 1 replace_colors 1 inject_theme_js 1
spicetify apply
```

**Linux / macOS:**

```bash
git clone https://github.com/aoi1231/spicetify-theme-frutigeraero ~/.config/spicetify/Themes/FrutigerAero
spicetify config current_theme FrutigerAero color_scheme Branco inject_css 1 replace_colors 1 inject_theme_js 1
spicetify apply
```

## Structure

| File | Purpose |
|---|---|
| `color.ini` | Colour palette (the `Branco` scheme) |
| `user.base.css` | The theme's styling. **Edit this one.** |
| `user.css` | Generated from `user.base.css`, with the wallpaper embedded. Do not edit by hand. |
| `theme.js` | Sidebar menu, click ripples and the optional decorations (bubbles, fish, butterfly) |
| `assets/wallpaper.jpg` | The wallpaper |
| `gerar.ps1` | Generates `user.css` |

The wallpaper is embedded in `user.css` (as a base64 JPEG) because Spicetify does not copy the `assets` folder into Spotify.

## Customizing

At the top of `user.base.css`:
- `--fa-vidro-centro`: how much the main area's glass covers the wallpaper (0 = fully clear)

In the "LETRAS" (lyrics) section of `user.base.css`:
- `--lyrics-color-background`: strength of the blue veil behind the lyrics

At the top of `theme.js`:
- `DECORACAO`: `true` turns on the sun rays, bubbles, fish and butterfly (off by default)
- `BOLHAS_FRENTE` / `BOLHAS_FUNDO`: number of bubbles in front of / behind the panels (only when `DECORACAO` is on)
- `ONDAS_NO_CLIQUE`: turns the click ripples on or off
- `RESPEITAR_MENOS_MOVIMENTO`: `true` disables the animations when "Show animations" is turned off in Windows

After editing the CSS or replacing the wallpaper (keep it to about 750 KB so `user.css` stays light):

```powershell
powershell -ExecutionPolicy Bypass -File gerar.ps1
spicetify apply
```

## After a Spotify update

When Spotify updates, the theme disappears. Usually all you need to run is:

```
spicetify backup apply
```

If you get an error about the version not matching the backup, reinstall Spotify and run the same command again.

Some rules rely on Spotify's internal class names (built for versions 1.3.12 to 1.3.14). If an update changes those names, the corresponding effect may disappear, but the rest of the theme keeps working.
