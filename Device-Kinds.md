# Device Kinds

The fourteen kinds of thing that can show up under [[/dev|The dev Directory]],
what each one actually is out in the building, and the box you have to screw
onto it before a computer can reach it.

## The table

| Kind | What it is in the game | Module it needs | What you can read | What you can write |
| --- | --- | --- | --- | --- |
| light | A light worked by a light switch. | Relay | `on` / `off` | `on`, `off` |
| door | A door, mapped or player-built. A double door or a garage door is one `door` however many leaves it has. | Door Operator to move it; a Magnetic Contact alone only lets the machine see it | `open` / `closed` (and the world's own extra words) | `open`, `close` (refused as "operation not supported" with only a contact fitted) |
| lock | The electric lock on a door whose catch already bites. A double door or a garage door has one `lock` for the whole opening. | Electric Strike | `locked` / `unlocked` | `lock`, `unlock` |
| win | A window's own magnetic catch, not the sash. | Magnetic Contact | `locked` / `unlocked` | none, always read-only |
| window | A window's sash. | Window Operator | `open` / `closed` | `open`, `close` |
| curtain | A curtain, or a door's own hung sheet. | Curtain Motor | `open` / `closed` (drawn back or drawn) | `open`, `close` |
| stove | An oven, a microwave, or a coffee machine, one class in this game. | Appliance Switch | `on` / `off` | `on`, `off` |
| washer | A washer, dryer, or washer/dryer combo. | Appliance Switch | `on` / `off` | `on`, `off` |
| gen | A generator. | Generator Switch | `on` / `off`, plus fuel and condition | `on`, `off` |
| tv | A television set. | Tuner Control | `on` / `off`, plus the channel it is tuned to | `on`, `off`, `channel <1-7 digits>` |
| rx | A house radio SET you switch on and tune, an ordinary radio standing in a room. | Tuner Control | `on` / `off`, plus the channel it is tuned to | `on`, `off`, `channel <1-7 digits>` |
| radio | Not a set at all: the machine's own reading of a ham radio's aerial in the room, the ear the TNC (see [[Radio and TNC]]) listens through. | none, and no set to switch on either | whatever the aerial is tuned to | none, always read-only |
| sensor | A sensor head dropped on the floor (a motion sensor, say). | none, it works the moment it is dropped | whatever it detects | none, always read-only |
| floppy | The machine's own disk drive. | none | drive status, see [[Floppy Disks]] | not through a redirect; `newfs` opens it directly |

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:962-1068; 42/media/lua/server/CeroSec/SCeroSecDevices.lua:608-819; 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:132-162 -->

## Doors with several leaves

A double door and a garage door are each one opening made of several leaves (a
leaf is one panel of it). The machine gives the opening one `door`, and one
`lock` if it carries a strike, and every leaf moves together when the door
is worked. Their numbers, `door0` and `lock0` say, do not change when the door
is opened or closed. A leaf's curtain, if it has one, is still its own
`curtain`. See [[Hardware Modules]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:319-336,623-644; 42/media/lua/shared/CeroSec/CeroSecModules.lua:906-958 -->

## Where a generator is reached

Every other kind in the table above can show up because a machine stands in
the same building or close enough outdoors. `gen` never does: cable it
first, exactly like a lamppost, or it never appears at all, however close it
stands. See [[Cables and Wiring]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:686-691 -->

## Where a sensor watches

A motion sensor's field depends on whether it is standing in a room. Dropped
inside one, it watches every tile of that room and nothing past its walls,
however far the room runs. Dropped outdoors, with no room of its own -- a
base you built, a yard, a street -- it watches a plain radius of tiles
around itself instead, and any of those tiles that turns out to belong to a
room is dropped from the field: a sensor set against the outside of a house
wall never picks up the room behind that wall for free.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSensors.lua:257-312 -->

## Two names on one fixture

A window and a door can each carry two different device kinds for two
different jobs, never one kind doing both:

- **win vs. window.** `win` is the catch a Magnetic Contact senses (locked or
  unlocked); `window` is the sash a Window Operator actually moves (open or
  closed). A window with only a contact fitted shows up as `win` and nothing
  moves it; fit the operator too and `window` appears alongside it.
- **door vs. lock.** `door` is what a Door Operator opens and closes; `lock`
  is the electric strike a survivor throws over, on a door whose catch
  already bites.
- **tv / rx vs. radio.** `tv` and `rx` are sets you switch on and tune from
  the terminal, a television and a house radio, each needing its own Tuner
  Control. The plain `radio` kind is unrelated and needs no module at all:
  it is a fixed, read-only reading of a ham radio set's own aerial in the
  room, used by the [[TNC|Radio and TNC]] and never something you turn on
  from here.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:137-152; 42/media/lua/shared/CeroSec/CeroSecModules.lua:1050-1068; 42/media/lua/server/CeroSec/SCeroSecDevices.lua:727-748 -->

## The dial

`tv` and `rx` take one value that is not a bare word: the channel, written
as two words, a name and a number.

```text
echo channel 203 > /dev/tv0
```

The name has to be `channel`, and the digits after it seven or fewer: the
game itself never issues a channel number longer than that. Anything else
is refused the same way a bad word on any other device is:

```text
tv0: invalid value
```

A channel that is the right shape but outside the set's own tuning range is
refused differently, once it reaches the set itself:

```text
tv0: out of range
```

Nothing checks whether a station actually broadcasts on the channel you
asked for: an idle frequency tunes in fine and simply has nothing playing,
the same as a real dial turned past the last station on the band.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:165-213; 42/media/lua/server/CeroSec/SCeroSecDevices.lua:2557-2562 -->

## See Also

- [[The dev Directory]]
- [[Hardware Modules]]
- [[Controlling Devices]]
- [[Glossary]]
