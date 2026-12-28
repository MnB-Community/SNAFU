# Maps

## Men along two walls of a workshop have no cover
- Where: `includes/mapBuild.lua`, line 4711, in `createWorkshop`
- Problem code:
```lua
player.groundType[#player.groundType].y = player.buildings[#player.buildings].y - 90
player.groundType[#player.groundType].radius = 0
player.groundType[#player.groundType].width = 260
player.groundType[#player.groundType].length =180
```
- Fixed code:
```lua
player.groundType[#player.groundType].y = player.buildings[#player.buildings].y - 110
player.groundType[#player.groundType].radius = 0
player.groundType[#player.groundType].width = 260
player.groundType[#player.groundType].length = 220
```
- Why it's a bug: The floor gives the cover, and it ends 20 pixels before the walls.

## Aachen has no ruins near the finish when Hail Mary makes the map longer
- Where: `includes/mapBuild.lua`, line 185, in `createAachen`
- Problem code:
```lua
for i=1, 25, 1 do
```
- Fixed code:
```lua
for i=1, math.max(25, math.floor(player.endLine/500)), 1 do
```
- Why it's a bug: It's always 25 rows, which only fits a length of 12600.

## A German gun can stand right at the ramp of the landing craft
- Where: `includes/urb_engine.lua`, line 34533, in `spawnZB60`
- Problem code:
```lua
player.deployedVehicles[#player.deployedVehicles].x = randNbr(10000)+1500
```
- Fixed code:
```lua
if(player.gainz == 1) then
  player.deployedVehicles[#player.deployedVehicles].x = randNbr(9000)+3000
else
  player.deployedVehicles[#player.deployedVehicles].x = randNbr(10000)+1500
end
```
- Where: `includes/mapBuild.lua`, line 58, in `createBeach`
- Problem code:
```lua
buildTobruk(randNbr(2500 + randNbr(player.endLine-2800)), randNbr(500)+100)
```
- Fixed code:
```lua
buildTobruk(2500 + randNbr(player.endLine-2800), randNbr(500)+100)
```
- Why it's a bug: The other beach guns stay 3000 away. The tobruk has one `randNbr` too many.

## Ambushes and barbed wire can be on the start line
- Where: `includes/mapBuild.lua`, line 9377, in `createAmbush`
- Problem code:
```lua
player.placeables[#player.placeables].x = randNbr(player.endLine + 200)
```
- Fixed code:
```lua
player.placeables[#player.placeables].x = randNbr(player.endLine-1280)+1280
```
- Where: `includes/mapBuild.lua`, line 9380, in `createAmbush`
- Problem code:
```lua
player.placeables[#player.placeables].x = 1500 + randNbr(1000)
```
- Fixed code:
```lua
player.placeables[#player.placeables].x = randNbr(9000)+3000
```
- Where: `includes/mapBuild.lua`, lines 9229 and 9277
- Problem code:
```lua
player.placeables[#player.placeables].x = randNbr(player.endLine + 200)
```
- Fixed code:
```lua
player.placeables[#player.placeables].x = 3000 + randNbr(player.endLine-3000)
```
- Where: `includes/mapBuild.lua`, lines 9232 and 9280
- Problem code:
```lua
player.placeables[#player.placeables].x = 1500 + randNbr(1000)
```
- Fixed code:
```lua
player.placeables[#player.placeables].x = 3000 + randNbr(player.endLine-3000)
```
- Why it's a bug: Only the first try keeps the distance, the retries don't.

## A German bunker can stand among your squad when the battle starts
- Where: `includes/mapBuild.lua`, lines 5307, 5366, 5416, 5441, 5566, 5581 and 12093
- Problem code:
```lua
player.buildings[#player.buildings].x = randNbr(player.endLine + 200)
```
- Fixed code:
```lua
player.buildings[#player.buildings].x = 1280 + randNbr(player.endLine - 1080)
```
- Why it's a bug: The position can be anywhere from 0. Ambushes stay 1280 away. Might be intended.

## The concrete bunker in Hard Case falls at the first hit and doesn't block sight
- Where: `includes/mapBuild.lua`, line 11737, in `createLastStand`
- Problem code:
```lua
player.buildings[#player.buildings].name = "bunker2"
```
- Fixed code:
```lua
player.buildings[#player.buildings].name = "bunker2a"
```
- Where: `includes/mapBuild.lua`, line 11774, in `createLastStand`
- Problem code:
```lua
player.groundType[#player.groundType].cover = 75
```
- Fixed code:
```lua
player.groundType[#player.groundType].name = "concrete"
player.groundType[#player.groundType].cover = 75
```
- Why it's a bug: The damage code only knows `bunker2a` and `bunker2b`. The floor is also `dirt` instead of `concrete`.

## A naval gun stays behind in the open when a bridge removes its bunker
- Where: `includes/mapBuild.lua`, new code above line 7140
- Problem code: missing
- Fixed code:
```lua
if leaf.name == "brestGun" then
    for v = #player.deployedVehicles, 1, -1 do
        local gun = player.deployedVehicles[v]
        if gun.tag == "brestCannon" and gun.x == leaf.x and gun.y == leaf.y then
            table.remove(player.deployedVehicles, v)
        end
    end
end
```
- Why it's a bug: Only the building is removed, not the gun.

## The cover of a dug position stays after the position is gone
- Where: `includes/mapBuild.lua`, lines 11980 and 12038
- Problem code:
```lua
player.deco[#player.deco].cheeseID = randNbr(9999999999)
```
- Fixed code:
```lua
local coverID = randNbr(9999999999)
player.deco[#player.deco].cheeseID = coverID
```
- Where: `includes/mapBuild.lua`, lines 12022 and 12079
- Problem code:
```lua
player.groundType[#player.groundType].cheeseID = player.deco[#player.deco].cheeseID
```
- Fixed code:
```lua
player.groundType[#player.groundType].cheeseID = coverID
```
- Why it's a bug: The last `deco` is the litter, which has no `cheeseID`.

## An engineer cuts another wire than the one he stands in
- Where: `includes/particlesSystem.lua`, new code above line 9135
- Problem code: missing
- Fixed code:
```lua
function wireUnderfoot(soldier, name)
  for _, floor in ipairs(player.groundType) do
    if(floor.name == name and soldier.x > floor.x and soldier.x < floor.x + floor.width and soldier.y > floor.y and soldier.y < floor.y + floor.length) then
      return floor.cheeseID
    end
  end
end

```
- Where: `includes/particlesSystem.lua`, line 9138, in `destroyClosestWire`
- Problem code:
```lua
local objectAdress = 0
for ii, place in ipairs(player.placeables) do
  if(place.name == "barbWire") then
```
- Fixed code:
```lua
local objectAdress = 0
local underfoot = wireUnderfoot(soldier, "wire")
for ii, place in ipairs(player.placeables) do
  if(place.name == "barbWire" and (not underfoot or place.cheeseID == underfoot)) then
```
- Where: `includes/particlesSystem.lua`, new code above line 9148
- Problem code: missing
- Fixed code:
```lua
--wire that is felt but not drawn
if(objectAdress == 0) then
  deleteRelatedCover(underfoot)
end
```
- Where: `includes/particlesSystem.lua`, line 9173, in `destroyClosestEntanglement`
- Problem code:
```lua
local objectAdress = 0
for ii, place in ipairs(player.placeables) do
  if(place.name == "entanglement") then
```
- Fixed code:
```lua
local objectAdress = 0
local underfoot = wireUnderfoot(soldier, "entanglement")
for ii, place in ipairs(player.placeables) do
  if(place.name == "entanglement" and (not underfoot or place.cheeseID == underfoot)) then
```
- Where: `includes/particlesSystem.lua`, new code above line 9183
- Problem code: missing
- Fixed code:
```lua
--wire that is felt but not drawn
if(objectAdress == 0) then
  deleteRelatedCover(underfoot)
end
```
- Why it's a bug: It takes the wire with the nearest center.

## German explosive charges stay on the ground after they blow up
- Where: `includes/urb_engine.lua`, line 28190, in `tntDetonate`
- Problem code:
```lua
deleteClosestDecoByName("tnt", x, y)
```
- Fixed code:
```lua
for i=#player.deco, 1, -1 do
  local charge = player.deco[i]
  if((charge.name == "tnt" or charge.name == "tnt2") and distanceCheck(charge.x, charge.y, x, y) < 1) then
    table.remove(player.deco, i)
    break
  end
end
```
- Why it's a bug: They are called `tnt2`, but it looks for `tnt`.

## The first two Hürtgen maps have no mud and the first two Ardennes maps no snow
- Where: `includes/bcChecks.lua`, line 986, in `menu_goButton`
- Problem code:
```lua
if(player.gainz > 138 and player.gainz < 163) then
...
elseif((player.gainz > 186 and player.gainz < 216) ) then
```
- Fixed code:
```lua
if(player.gainz > 136 and player.gainz < 163) then
...
elseif((player.gainz > 184 and player.gainz < 216) ) then
```
- Where: `includes/urb_engine.lua`, line 38974, in `preGameAdmin`
- Problem code:
```lua
if(player.gainz > 138 and player.gainz < 163) then
...
elseif((player.gainz > 186 and player.gainz < 216) ) then
```
- Fixed code:
```lua
if(player.gainz > 136 and player.gainz < 163) then
...
elseif((player.gainz > 184 and player.gainz < 216) ) then
```
- Where: `includes/ai.lua`, line 358, in `infantryUpdate`
- Problem code:
```lua
if((player.gainz > 186 and player.gainz < 216) or checkBc(12)) then
```
- Fixed code:
```lua
if((player.gainz > 184 and player.gainz < 216) or checkBc(12)) then
```
- Where: `includes/ai.lua`, line 1241, in `infantryUpdate`
- Problem code:
```lua
if(player.gainz > 138 and player.gainz < 163) then
  clone_sfx4 = _G["hurtgenStep"..randNbr(10)]:clone()
elseif((player.gainz > 186 and player.gainz < 216) or (player.gameType == 1 and specialEvent == "Xmas" and player.mnb2SubGame == 99)) then
```
- Fixed code:
```lua
if(player.gainz > 136 and player.gainz < 163) then
  clone_sfx4 = _G["hurtgenStep"..randNbr(10)]:clone()
elseif((player.gainz > 184 and player.gainz < 216) or (player.gameType == 1 and specialEvent == "Xmas" and player.mnb2SubGame == 99)) then
```
- Where: `includes/ai.lua`, line 1480, in `infantryUpdate`
- Problem code:
```lua
if(player.gainz > 138 and player.gainz < 163) then
  --pine needles and mud?
elseif(player.gainz > 186 and player.gainz < 216) then
```
- Fixed code:
```lua
if(player.gainz > 136 and player.gainz < 163) then
  --pine needles and mud?
elseif(player.gainz > 184 and player.gainz < 216) then
```
- Where: `includes/mazocoreStream.lua`, line 13
- Problem code:
```lua
{68,"brestOutskirts","bgSnow"},{85,"normal","bg"},{139,"forest","mudBg"},
{163,"normal","bg"},{187,"snow","bgSnow"},{216,"normal","bg"},
```
- Fixed code:
```lua
{68,"brestOutskirts","bgSnow"},{85,"normal","bg"},{137,"forest","mudBg"},
{163,"normal","bg"},{185,"snow","bgSnow"},{216,"normal","bg"},
```
- Why it's a bug: The trees and sector names start at 137 and 185, these start two maps later.

## One tank trap on Omaha gives more cover than the others
- Where: `includes/mapBuild.lua`, lines 9647 and 9666, in `createNoobObstacle`
- Problem code:
```lua
player.groundType[#player.groundType].cover = 50
```
- Fixed code:
```lua
player.groundType[#player.groundType].cover = 40
```
- Why it's a bug: The update notes say 40. This copy still has 50.

## Trenches can be dug in water
- Where: `main.lua`, line 5292, in `love.mousereleased`
- Problem code:
```lua
if ClassicDefenses.occupied(player, "trench", x+player.screenx, y+player.screeny) then
```
- Fixed code:
```lua
if(inWater({x = x+player.screenx, y = y+player.screeny})) then
  anounceStuff("No trench can be dug in water!!")
  buttoned = 1
elseif ClassicDefenses.occupied(player, "trench", x+player.screenx, y+player.screeny) then
```
- Where: `main.lua`, line 7705, in `love.mousereleased`
- Problem code:
```lua
if ClassicDefenses.occupied(player, trench and "improvisedTrench" or "shellScrape", x+player.screenx, y+player.screeny) then
```
- Fixed code:
```lua
if(trench and inWater({x = x+player.screenx, y = y+player.screeny})) then
  anounceStuff("No trench can be dug in water!!")
elseif ClassicDefenses.occupied(player, trench and "improvisedTrench" or "shellScrape", x+player.screenx, y+player.screeny) then
```
- Why it's a bug: It never checks for water.

## A single blast can bring down a whole concrete bunker
- Where: `includes/particlesSystem.lua`, line 8857, in `destruction`
- Problem code:
```lua
for ii, place in ipairs(player.buildings) do
```
- Fixed code:
```lua
for ii=#player.buildings, 1, -1 do
  local place = player.buildings[ii]
```
- Why it's a bug: The next stage is added to the list while the loop runs, so the same blast hits it again.

## Restarting a map without scenery wins it at once
- Where: `includes/bcChecks.lua`, line 1033, in `fixVoid`
- Problem code:
```lua
if(player.endLine - lastDeco > 0) then
```
- Fixed code:
```lua
if(lastDeco > 0 and player.endLine - lastDeco > 0) then
```
- Why it's a bug: Without decorations `lastDeco` is 0, so the map ends at -500.

## A fortified box car is drawn beside its wagon
- Where: `includes/drawFiles.lua`, line 108, in `drawState0`
- Problem code:
```lua
love.graphics.draw( _G["fortified_"..player.buildings[n].name.."_floor"], player.buildings[n].x, player.buildings[n].y, player.buildings[n].rotation, 1, 1, _G[player.buildings[n].name.."_floor"]:getWidth( )/2, _G[player.buildings[n].name.."_floor"]:getHeight( )/2)
```
- Fixed code:
```lua
local floor = _G["fortified_"..player.buildings[n].name.."_floor"]
love.graphics.draw( floor, player.buildings[n].x, player.buildings[n].y, player.buildings[n].rotation, 1, 1, floor:getWidth( )/2, floor:getHeight( )/2)
```
- Why it's a bug: It's centered with the size of the normal floor.
