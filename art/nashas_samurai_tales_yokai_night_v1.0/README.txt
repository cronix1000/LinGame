NASHA'S SAMURAI TALES: YOKAI NIGHT
==================================

Hi, and welcome to the village on the night the yokai come out!

Inside you'll find the creatures and spirits of old Japanese tales and
the autumn village they wander through:
641 objects, 214 variants and 59 seamless tiles - 914 sprites in total.

Kappa, tengu, kitsune and tanuki, ghosts and snow women, long-necked
and faceless yokai, umbrella and lantern ghosts, giant spiders, a
nine-tailed fox and other great yokai; the villagers, watchmen, yokai
hunters and festival folk who meet them; an old farmhouse, a bon dance
tower, bridges, ponds and rice fields; tall willows, bamboo and lantern
poles; and three hundred small things - lanterns and candles, fans and
umbrellas, yokai lore items and curios, and 175 tsukumogami: old pots,
umbrellas, sandals and tools that have come alive as little spirits.

The trees also come in four seasons: 27 more trees in blossom,
red and gold autumn leaves and winter snow.

Nothing in the pack carries letters, kanji or numbers, so it fits a
game in any language.


WHERE THINGS ARE
----------------

sprites/        One PNG per object, sorted into folders:
                  yokai                     70  folklore creatures
                  great_yokai               16  giant yokai
                  night_villagers           36  villagers, watchmen,
                                                hunters, festival folk
                  buildings_and_gates        9
                  festival                   3
                  bridges_and_water          7
                  fences_and_walls           2
                  fields_and_nature          7
                  large_props                7
                  trees_and_plants          10
                  tall_structures           17
                  village_props             36
                  lanterns_and_candles      50
                  insects_and_wind_chimes    9
                  fans_and_umbrellas        13
                  festival_clothing          7
                  music_and_noise_makers     9
                  festival_toys_and_prizes  12
                  yokai_lore_items          48
                  scrolls_and_figures       15
                  old_weapons                3
                  treasures_and_jars        14
                  curios                     8
                  yokai_traces               3
                  night_animals              6
                  tsukumogami              175  living object spirits
                  food_spirits              22  living food spirits
                  seasonal_trees            27  blossom, autumn, snow
                Transparent background, trimmed tight.

  .../variants/ 214 colour variants: 10 cloth and paper items (umbrellas,
                fans, cushions, a pouch...) in 4 to 18 colours and
                29 wooden items (chests, tables, carts, a boat...)
                in 1 to 5 wood and paint finishes.

spritesheets/   Each folder on a single sheet with equal-sized cells, handy
                if your engine likes to slice a sheet. The .json next to
                each sheet tells you which cell is which object.

tiles/          Seamless 32x32 tiles. Repeat them as far as you like.

  floors/       8 grounds: a night village road, moonlit grass, a red
                maple leaf path, wet rice paddy mud, a bamboo grove floor,
                festival stone paving, dark pond water and a pampas meadow.

  walls/        3 walls: dark boards, a mossy stone wall and woven
                bamboo.

  transitions/  48 transition tiles for soft, wavy edges between the road
                and the grass, the grass and the pond, the road and the
                maple leaves, the grass and the bamboo floor. Each set has
                12 pieces, named after where the second ground sits:
                  _n _s _e _w       edges (e.g. _n: second ground on top)
                  _nw _ne _sw _se   outer corners
                  _inw _ine _isw _ise
                                    inner corners

manifest.json   A list of every object with its category and size, in case
                you want to load things by name in code.


A FEW TIPS
----------

The sprites are small on purpose (a villager is about 62 pixels tall, a
great yokai about 110 and a candle about 30), so you can scale them to
suit your game. Scale by whole numbers - 2x, 3x, 4x - and turn off
smoothing so the pixels stay crisp:

  Godot       set the texture Filter to Off (or Nearest)
  Unity       Filter Mode: Point, Compression: None
  GameMaker   untick "Interpolate colours between pixels"

Lanterns, candles, torches and ghost flames are drawn flat with no glow
baked in - add a soft light around them in your engine for night scenes.
The pack shares the style and scale of Nasha's Samurai Tales: Village &
Market Town and fits a 32x32 tile grid.


USING THE PACK
--------------

You're welcome to use these sprites in your free and commercial games and
projects, and to edit, recolour and mix them however you like. A credit
is always lovely, but not required.

Please don't resell or share the sprites themselves (as they are or
modified), and don't use them to train AI models. The full terms are in
LICENSE.txt.


Mind the lanterns on the way home!
- Nasha
