# Pictures

Model `nano-banana-3`, size `2K`. The pictures lock the design, so take care here: every later step copies them.

## Character sheet
```
A clean character design sheet for an original 2D Japanese TV anime, wide 16:9, plain light warm-grey background. Hand-drawn anime: clean thin ink linework, crisp two-tone cel shading, glossy detailed eyes, hair in fine pointed strands with one glossy highlight band. Bright, saturated colours.

Left to right, each one full body, standing, facing us, with one larger close-up of the face above:
1. [NAME: age, build, skin, hair, eyes, clothes with colours, one small detail people remember.]
2. [...]
Bottom row, smaller: [the hero's object], [the rival's object], drawn from the side.

[N] characters only. Same drawing style and same light for everyone. Everyone is clearly different in hair shape, hair colour, height and main colour. Completely original designs that resemble no existing anime, game or film character. No text, no letters, no numbers, no logos, no watermark. Not 3D, not realistic, not a Western cartoon.
```

## Storyboard
Give the approved sheet as a reference with the tag `sheet`.
```
A storyboard for an original 2D Japanese TV anime, wide 16:9: six panels in a grid of three by two, thin white gaps, every panel a finished full-colour frame in the same style as @sheet. The characters look exactly like @sheet in every panel: same faces, hair, clothes and colours.

Panel 1: [the opening]
Panel 2: [the rival]
Panel 3: [the challenge]
Panel 4: [the turn: her eyes and smirk, very close]
Panel 5: [the impossible thing]
Panel 6: [the payoff]

Place: [the place, sunny, with its colours]. Bright midday sun, bright azure sky with fluffy white clouds. Faces are large. No text, no letters, no numbers, no speech bubbles, no logos, no watermark.
```

## Opening picture
Give the sheet as a reference with the tag `sheet`, and use the shape of the video.
```
One single full-frame picture, the first frame of an original 2D Japanese TV anime, [wide 16:9 / tall 9:16]. [The opening shot, exactly as in the video prompt at 0.0 seconds.] The character looks exactly like @sheet. [Place, light and colours.] No panels, no border, no text, no letters, no logos, no watermark.
```

## Changing a picture
Pass the picture as `referenceImages[0]` by `taskId` with the tag `frame`: "Edit @frame. Keep everything else exactly the same. Change only this: ..."
If a character changes, change the sheet first, then make the storyboard again from the new sheet.

## Several characters of one kind
Give each one a different hair shape, height and colour. In a crowd of two or more men, never give two of them the same hair or sunglasses.
