# Crashes and freezes

## Promoting Sarge crashes the game
- Where: `includes/urb_engine.lua`, line 2596, in `iconClick`
- Problem code:
```lua
if(player.deployedTroops[convertedId(idz)].spec == "") then
```
- Fixed code:
```lua
local spec = player.deployedTroops[convertedId(idz)].spec
if(spec == "" or not _G[spec.."_skill_1"]) then
```
- Why it's a bug: Sarge's class has no skills or weapons to pick.

## Sarge crashes the game when he fires a flare, a Leuchtpistole or a mortar
- Where: `main.lua`, line 1085, in `love.load`
- Problem code:
```lua
sarge_smoking2 = love.graphics.newImage("sprites/sarge_smoke2.png")
```
- Fixed code:
```lua
sarge_smoking2 = love.graphics.newImage("sprites/sarge_smoke2.png")
for z=1, 7, 1 do
  _G["sarge_flare"..z] = love.graphics.newImage("sprites/sarge_flare"..z..".png")
end
for z=1, 4, 1 do
  _G["sarge_mortar"..z] = love.graphics.newImage("sprites/sarge_mortar"..z..".png")
end
```
- Why it's a bug: The pictures are never loaded.

## A howitzer or Land Mattress can freeze the game
- Where: `includes/urb_engine.lua`, line 19202, in `howitzerArtyIncoming`
- Problem code:
```lua
while(blasty < 0 or blasty > 720 and tries  < 30) do
```
- Fixed code:
```lua
while((blasty < 0 or blasty > 720) and tries < 30) do
```
- Where: `includes/urb_engine.lua`, line 46943, in `rocketing`
- Problem code:
```lua
while(blasty < 0 or blasty > 720 and tries < 30) do
```
- Fixed code:
```lua
while((blasty < 0 or blasty > 720) and tries < 30) do
```
- Why it's a bug: Missing brackets. The limit of 30 tries only works for the bottom edge.

## The game crashes when a toolbox breaks while a sapper sets a booby trap
- Where: `includes/urb_engine.lua`, lines 42286, 42289 and 42292, in `boobyTrapping`
- Problem code:
```lua
addParticle(newPart, "tractor_debris7", soldier.x, soldier.y, math.rad(randNbr(360)))
```
- Fixed code:
```lua
addParticle(newPart, "tractorDebris7", soldier.x, soldier.y, math.rad(randNbr(360)))
```
- Where: `includes/urb_engine.lua`, line 42297, in `boobyTrapping`
- Problem code:
```lua
addParticle(newPart, "imo_debris"..randNbr(4), soldier.x, soldier.y, math.rad(randNbr(360)))
```
- Fixed code:
```lua
addParticle(newPart, "imoDebris", soldier.x, soldier.y, math.rad(randNbr(360)))
```
- Why it's a bug: No particles have those names.

## The game crashes when a German who changed sides reads a leaflet or fires a rocket launcher
- Where: `includes/drawFiles.lua`, line 549, in `drawState0`
- Problem code:
```lua
frame = frame or _G[soldier.tag.."_"..soldier.state]
```
- Fixed code:
```lua
frame = frame or _G[soldier.tag.."_"..soldier.state] or _G[soldier.tag.."_idle"]
```
- Why it's a bug: There are no German pictures for those states.

## The game crashes when an anti-tank round hits an armored cannon emplacement
- Where: `includes/vehicleEngine.lua`, line 70, in `mobilityHit`
- Problem code:
```lua
if(target.wheel > 0) then
```
- Fixed code:
```lua
if((target.wheel or 0) > 0) then
```
- Where: `includes/vehicleEngine.lua`, line 80, in `mobilityHit`
- Problem code:
```lua
if(target.track > 0 ) then
```
- Fixed code:
```lua
if((target.track or 0) > 0) then
```
- Why it's a bug: This gun has no `wheel` or `track` value.

## Field directives from an older version crash the game when used
- Where: `includes/directives.lua`, new code above line 281
- Problem code: missing
- Fixed code:
```lua
for _, base in ipairs(directivesList) do
  if base.name == d.name then d.effect = base.generate(d.tier).effect end
end
```
- Why it's a bug: Functions saved by an older version don't work after loading.

## A skill picked for a man who then dies can crash the game
- Where: `main.lua`, new code above line 4551
- Problem code: missing
- Fixed code:
```lua
if(mousePrompt <= 16) then
  local promptMan = player.deployedTroops[convertedId(mousePrompter)]
  if(not promptMan or promptMan.health <= 10) then
    mousePrompt = 0
    mousePrompter = 0
    buttoned = 1
  end
end
```
- Why it's a bug: The skill stays on the mouse and later looks for a man who is gone.

## The game crashes when a German engineer disarms your satchel charge
- Where: `includes/ai.lua`, line 6759, in `soldierAI`
- Problem code:
```lua
local tempy = explosive.y
```
- Fixed code:
```lua
local tempy = explosive.y
local clone_sfx14 = mineDisarmSound:clone()
```
- Why it's a bug: `clone_sfx14` is only made for Allied engineers.

## The armor on Omaha can crash the game or change the wrong vehicle
- Where: `includes/urb_engine.lua`, line 39495, in `spawnBeachArmorz`
- Problem code:
```lua
local dicer = randNbr(7)
```
- Fixed code:
```lua
local dicer = randNbr(7)
local before = #player.deployedVehicles
```
- Where: `includes/urb_engine.lua`, line 39511, in `spawnBeachArmorz`
- Problem code:
```lua
player.deployedVehicles[#player.deployedVehicles].operationalTimer = 999
```
- Fixed code:
```lua
if(#player.deployedVehicles > before) then
  player.deployedVehicles[#player.deployedVehicles].operationalTimer = 999
end
```
- Why it's a bug: The Stug and Tiger refuse to spawn here, so the line changes whatever vehicle is last in the list.

## Fortifying a barn or a Magdeburg house crashes the game
- Where: `main.lua`, line 589, in `love.load`
- Problem code:
```lua
magdeburgHouse_roof = love.graphics.newImage("sprites/magdeburgHouse_roof.png")
```
- Fixed code:
```lua
magdeburgHouse_roof = love.graphics.newImage("sprites/magdeburgHouse_roof.png")
fortified_magdeburgHouse_floor = magdeburgHouse_floor
```
- Where: `main.lua`, line 1500, in `love.load`
- Problem code:
```lua
workshop_floor = love.graphics.newImage("sprites/workshop.png")
```
- Fixed code:
```lua
workshop_floor = love.graphics.newImage("sprites/workshop.png")
fortified_workshop_floor = love.graphics.newImage("sprites/fortified_workshop.png")
```
- Where: `main.lua`, line 2314, in `love.load`
- Problem code:
```lua
barn_floor = love.graphics.newImage ("sprites/barn_floor.png")
```
- Fixed code:
```lua
barn_floor = love.graphics.newImage ("sprites/barn_floor.png")
fortified_barn_floor = barn_floor
```
- Why it's a bug: No fortified picture is loaded for the barn, the workshop and the Magdeburg house.

## Without Steam the game closes without a message
- Where: `main.lua`, line 68, in `love.load`
- Problem code:
```lua
Steam.init()
```
- Fixed code:
```lua
if not Steam.init() then
  love.window.showMessageBox("Mud and Blood cannot start", "Steam is not running, or this Steam account does not own the game.", "error")
  os.exit(1)
end
```
- Why it's a bug: The result of `Steam.init()` is never checked.

## A machine gunner who has lost all his targets can crash the game
- Where: `includes/urb_engine.lua`, line 9099, in `weaponFiring`
- Problem code:
```lua
local tempTarget = player.deployedTroops[idz].targetOpportunities[randNbr(#player.deployedTroops[idz].targetOpportunities)]
```
- Fixed code:
```lua
local list = player.deployedTroops[idz].targetOpportunities
local tempTarget = player.deployedTroops[idz].targetPointer
if(#list > 0) then
  tempTarget = list[randNbr(#list)]
end
```
- Where: `includes/urb_engine.lua`, line 22039, in `infantryVsInfantry`
- Problem code:
```lua
dude.targetPointer = dude.targetOpportunities[tempSpot]
```
- Fixed code:
```lua
dude.targetPointer = dude.targetOpportunities[tempSpot] or dude.targetPointer
```
- Why it's a bug: With an empty list `targetPointer` becomes nil. We have only seen it with mods.

## Smoke grenades and molotovs can crash the game on a map without craters or wrecks
- Where: `includes/urb_engine.lua`, lines 14164, 14261, 14290, 14324, 14667, 14698, 14762, 14859, 14951, 15003 and 15055
- Problem code:
```lua
clone_sfx:setVolume(exploScale(player.deco[#player.deco]))
```
- Fixed code:
```lua
clone_sfx:setVolume(exploScale({x=x, y=y}))
```
- Where: `includes/urb_engine.lua`, line 14328, in `molotovBlast`
- Problem code:
```lua
clone_sfx1:setVolume(exploScale(player.deco[#player.deco]))
```
- Fixed code:
```lua
clone_sfx1:setVolume(exploScale({x=x, y=y}))
```
- Why it's a bug: It uses the last `deco` for the loudness. Without any, `exploScale` gets nil.
