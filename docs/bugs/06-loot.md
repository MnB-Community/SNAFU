# Loot

## Intel turns into an alarm kit when an AI soldier picks it up
- Where: `includes/urb_engine.lua`, line 7515, in `aiLootage`
- Problem code:
```lua
dude.alarmKit = dude.alarmKit+1
```
- Fixed code:
```lua
dude.actionableIntel = dude.actionableIntel+1
```
- Why it's a bug: Copied from the alarm kit. Might be intended.

## AI soldiers can't fire a Leuchtpistole they pick up
- Where: `includes/urb_engine.lua`, line 7486, in `aiLootage`
- Problem code:
```lua
dude.leuchtPistole = lootage.argument
```
- Fixed code:
```lua
dude.leuchtPistoleShot = lootage.argument
```
- Why it's a bug: The shots are saved as the number of pistols.

## A crate next to other loot stays shut, comes out empty or takes another crate with it
- Where: `includes/urb_engine.lua`, new code above line 7583
- Problem code: missing
- Fixed code:
```lua
function getNearestCrate(name, x, y)
  local tempDist = 99999
  local tempID = -999
  for i=1, #player.lootables, 1 do
    if(player.lootables[i].name == name and player.lootables[i].flagged > 0) then
      if(distanceCheck(x, y, player.lootables[i].x, player.lootables[i].y) < tempDist) then
        tempDist = distanceCheck(x, y, player.lootables[i].x, player.lootables[i].y)
        tempID = i
      end
    end
  end
  return tempID
end

```
- Where: `includes/urb_engine.lua`, new code above line 7590
- Problem code: missing
- Fixed code:
```lua
local crate = getNearestCrate("supplyCrate", love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)
```
- Where: `includes/urb_engine.lua`, line 7593, in `supplyCratezButton`
- Problem code:
```lua
if(getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y) ~= -999) then
  if(distanceCheck2(player.deployedTroops[ii], player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)]) < 200 and player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].name == "supplyCrate") then
...
    lootagex = player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].x
    lootagey = player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].y
    -- destroy lootable
    if(player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].faction ~= nil and player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].faction ~= "allied" and player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].faction ~= "axis") then
...
      extraStuff = extraStuff + player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].faction
    end
    table.remove(player.lootables, getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y))
```
- Fixed code:
```lua
if(crate ~= -999) then
  if(distanceCheck2(player.deployedTroops[ii], player.lootables[crate]) < 200) then
...
    lootagex = player.lootables[crate].x
    lootagey = player.lootables[crate].y
    -- destroy lootable
    if(player.lootables[crate].faction ~= nil and player.lootables[crate].faction ~= "allied" and player.lootables[crate].faction ~= "axis") then
...
      extraStuff = extraStuff + player.lootables[crate].faction
    end
    table.remove(player.lootables, crate)
```
- Where: `includes/urb_engine.lua`, new code above line 7769
- Problem code: missing
- Fixed code:
```lua
local crate = getNearestCrate("cargoCrate", love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)
```
- Where: `includes/urb_engine.lua`, line 7772, in `cargoCratezButton`
- Problem code:
```lua
if(getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y) ~= -999) then
  if(distanceCheck2(player.deployedTroops[ii], player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)]) < 200 and player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].name == "cargoCrate") then
...
    amount = player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].argument
    lootagex = player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].x
    lootagey = player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].y
    -- destroy lootable
    table.remove(player.lootables, getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y))
```
- Fixed code:
```lua
if(crate ~= -999) then
  if(distanceCheck2(player.deployedTroops[ii], player.lootables[crate]) < 200) then
...
    amount = player.lootables[crate].argument
    lootagex = player.lootables[crate].x
    lootagey = player.lootables[crate].y
    -- destroy lootable
    table.remove(player.lootables, crate)
```
- Why it's a bug: It uses the loot nearest to the soldier and to the mouse, not the crate you clicked.

## German crates vanish after 16 minutes
- Where: `includes/urb_engine.lua`, line 6245, in `buttonUpdate`
- Problem code:
```lua
player.lootables[i].life = player.lootables[i].life - 1
```
- Fixed code:
```lua
if(player.lootables[i].life ~= 999) then
  player.lootables[i].life = player.lootables[i].life - 1
end
```
- Why it's a bug: 999 means forever everywhere else, but it counts down here.

## Supply drops can land outside the map
- Where: `includes/urb_engine.lua`, line 15791, in `createParachute`
- Problem code:
```lua
addParticle(newPart, "parachute", alliedFrontLine() + 800 - (randNbr(1600)), 100+randNbr(500), 0)
```
- Fixed code:
```lua
addParticle(newPart, "parachute", alliedFrontLine() + 800 - (randNbr(1600)), 100+randNbr(500), 0)
screenSanity(newPart)
```
- Why it's a bug: The position isn't kept on the map.

## Crates shown by an informant, a prisoner or intel are missing from the debrief
- Where: `includes/urb_engine.lua`, line 1255, in `performInformant`
- Problem code:
```lua
player.lootables[i].flagged = 1
```
- Fixed code:
```lua
player.lootables[i].flagged = 1
player.secretFound = player.secretFound + 1
```
- Where: `includes/urb_engine.lua`, line 42209, in `interogation`
- Problem code:
```lua
player.lootables[ii].flagged = 1
```
- Fixed code:
```lua
player.lootables[ii].flagged = 1
player.secretFound = player.secretFound + 1
```
- Where: `includes/urb_engine.lua`, line 48325, in `reconReveal`
- Problem code:
```lua
player.lootables[ii].flagged = 1
```
- Fixed code:
```lua
player.lootables[ii].flagged = 1
player.secretFound = player.secretFound + 1
```
- Why it's a bug: `secretFound` only goes up when a soldier spots one.

## The crate from Captured Weapons can land outside the map
- Where: `includes/directives.lua`, line 94, in `effect`
- Problem code:
```lua
x = alliedFrontLine() - randNbr(500),
y = randNbr(720),
```
- Fixed code:
```lua
x = math.max(50, alliedFrontLine() - randNbr(500)),
y = 30 + randNbr(660),
```
- Why it's a bug: The position isn't kept on the map.

## A looted Fliegerfaust or contact frag is gone when its owner dies
- Where: `includes/urb_engine.lua`, new code above line 44250
- Problem code: missing
- Fixed code:
```lua
if(dude.fliegerfaust > 0) then
  createLootByName("loot_fliegerfaust", dude.x + (randNbr(100)-50), dude.y + (randNbr(100)-50))
  dude.fliegerfaust = 0
end
```
- Where: `includes/urb_engine.lua`, line 44274, in `dropLoot`
- Problem code:
```lua
dude.contactFrag = 0
```
- Fixed code:
```lua
if(dude.faction == "allied") then
  dude.lootContactFrag = dude.contactFrag
end
dude.contactFrag = 0
```
- Why it's a bug: The Fliegerfaust isn't in the list of drops, and `lootContactFrag` is never set.

## AI soldiers swap two items on the ground back and forth without a pause
- Where: `includes/ai.lua`, line 1747, in `infantryUpdate`
- Problem code:
```lua
if(distanceCheck2(player.lootables[ii], player.deployedTroops[i])<minDist) then
```
- Fixed code:
```lua
if(distanceCheck2(player.lootables[ii], player.deployedTroops[i])<minDist and player.deployedTroops[i].lootSpam <= 0) then
```
- Why it's a bug: `lootSpam` is set but never checked.

## Dead and downed soldiers can open crates and take guns
- Where: `includes/urb_engine.lua`, lines 7014, 7540, 7591, 7770 and 38813
- Problem code:
```lua
if(player.deployedTroops[ii].selected and opener == 0) then
```
- Fixed code:
```lua
if(player.deployedTroops[ii].selected and player.deployedTroops[ii].health > 10 and opener == 0) then
```
- Where: `includes/urb_engine.lua`, line 7083, in `lootClickButton`
- Problem code:
```lua
if(player.deployedTroops[ii].selected) then
```
- Fixed code:
```lua
if(player.deployedTroops[ii].selected and player.deployedTroops[ii].health > 10) then
```
- Why it's a bug: It only checks if he is selected.

## A med kit or toolbox still works after it was put down
- Where: `includes/urb_engine.lua`, line 3722, in `troopClick`
- Problem code:
```lua
if(player.deployedTroops[convertedId(mousePrompter)].health > 10) then
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(mousePrompter)].health > 10 and player.deployedTroops[convertedId(mousePrompter)].medicBag > 0) then
```
- Where: `main.lua`, line 6049, in `love.mousereleased`
- Problem code:
```lua
if(distanceCheck2(player.deployedTroops[convertedId(mousePrompter)], player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)]) < 200) then
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(mousePrompter)].toolBox > 0 and distanceCheck2(player.deployedTroops[convertedId(mousePrompter)], player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)]) < 200) then
```
- Why it's a bug: It never checks if he still has it.

## A soldier can drop a grenade and throw it at the same time
- Where: `includes/ai.lua`, line 1608, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].grab == 1) then
  grabNearbyLoot(player.deployedTroops[i])
  player.deployedTroops[i].grab = 0
end
```
- Fixed code:
```lua
if(player.deployedTroops[i].grab == 1) then
  local state = player.deployedTroops[i].state
  if(not (string.match(state, "^fragThrow") or string.match(state, "^bazooka") or string.match(state, "^faust") or string.match(state, "^flare"))) then
    grabNearbyLoot(player.deployedTroops[i])
    player.deployedTroops[i].grab = 0
  end
end
```
- Why it's a bug: Stopping to throw counts as arriving at the item.

## Intel about hidden supply crates always says 0
- Where: `includes/urb_engine.lua`, line 37830, in `totalLoot`
- Problem code:
```lua
if(player.lootables[ii].name == "lootCrate") then
```
- Fixed code:
```lua
if(player.lootables[ii].name == "supplyCrate") then
```
- Why it's a bug: It's `supplyCrate`. There is no `lootCrate`.

## Some Boys rifles are empty when you find them
- Where: `includes/urb_engine.lua`, line 44975, in `grabNearbyLoot`
- Problem code:
```lua
-- floatyText(dude, "At rifle has no shots?")
```
- Fixed code:
```lua
dude.atRifleShot = 10
```
- Why it's a bug: They have no rounds set. A full one has 10.

## A new fire extinguisher disappears while the last one still sprays
- Where: `includes/ai.lua`, line 350, in `infantryUpdate`
- Problem code:
```lua
player.deployedTroops[i].extinguisher = 0
```
- Fixed code: remove these lines
- Where: `includes/ai.lua`, line 6393, in `soldierAI`
- Problem code:
```lua
player.deployedTroops[i].extinguisher = 0
```
- Fixed code: remove these lines
- Why it's a bug: `fireExtinguisher` already takes it at the start. These lines take it again.

## A click on a gun on the ground does nothing or takes another gun
- Where: `includes/urb_engine.lua`, line 6958, in `getNearestGun`
- Problem code:
```lua
if(string.match(player.lootables[i].name, "side_")) then
```
- Fixed code:
```lua
if(player.lootables[i].flagged >= 1 and string.match(player.lootables[i].name, "side_")) then
```
- Where: `includes/urb_engine.lua`, new code above line 7538
- Problem code: missing
- Fixed code:
```lua
local gun = getNearestGun(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)
```
- Where: `includes/urb_engine.lua`, line 7542, in `lootCratezButton`
- Problem code:
```lua
if(getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y) ~= -999) then
  if(distanceCheck2(player.deployedTroops[ii], player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)]) < 200 and string.match(player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].name, "side_")) then
    local foo = player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].argument
    if(foo ~= nil) then
      if(foo ~= "" and foo > 0) then
        player.deployedTroops[ii].scrounging = foo
        if(player.deployedTroops[ii].preScroungeGun == "") then
          player.deployedTroops[ii].preScroungeGun = player.deployedTroops[ii].weapon.tag
        end
      end
    end
...
    weaponCreator(player.deployedTroops[ii].weapon, player.lootables[getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y)].name:sub(6))
    -- destroy lootable
    table.remove(player.lootables, getNearestLootable(player.deployedTroops[ii].x, player.deployedTroops[ii].y))
```
- Fixed code:
```lua
if(gun ~= -999) then
  if(distanceCheck2(player.deployedTroops[ii], player.lootables[gun]) < 200) then
    if(player.deployedTroops[ii].primarySwap ~= "") then
      weaponCreator(player.deployedTroops[ii].weapon, player.deployedTroops[ii].primarySwap)
      player.deployedTroops[ii].primarySwap = ""
      player.deployedTroops[ii].state = "idle"
    end
    local foo = tonumber(player.lootables[gun].argument) or 0
    if(foo > 0) then
      player.deployedTroops[ii].scrounging = foo
      if(player.deployedTroops[ii].preScroungeGun == "") then
        player.deployedTroops[ii].preScroungeGun = player.deployedTroops[ii].weapon.tag
      end
    else
      player.deployedTroops[ii].scrounging = 0
      player.deployedTroops[ii].preScroungeGun = ""
    end
...
    weaponCreator(player.deployedTroops[ii].weapon, player.lootables[gun].name:sub(6))
    -- destroy lootable
    table.remove(player.lootables, gun)
```
- Where: `includes/urb_engine.lua`, new code above line 7568
- Problem code: missing
- Fixed code:
```lua
--too far away, so the click sends them there
if(opener == 0) then
  for ii=1, #player.deployedTroops, 1 do
    if(player.deployedTroops[ii].selected) then
      opener = 2
      buttoned = 0
    end
  end
end
```
- Why it's a bug: It uses the loot nearest to the soldier, not the gun you clicked.

## Launchers and anti-tank rifles from Loot Enthusiast come without rounds
- Where: `includes/urb_engine.lua`, line 7338, in `giveExtraLoot`
- Problem code:
```lua
  dropExtraLoot("shrekAmmo", dude)
elseif(loot == 22) then
  dropExtraLoot("shrek", dude)
  dude.shrek = 1
elseif(loot == 23) then
  dropExtraLoot("pz39", dude)
  dude.pz39 = 1
elseif(loot == 24) then
  dropExtraLoot("boysRifle", dude)
  dude.boysRifle = 1
```
- Fixed code:
```lua
  dropExtraLoot("shrekAmmo", dude)
  dude.shrekAmmo = 3
elseif(loot == 22) then
  dropExtraLoot("shrek", dude)
  dude.shrek = 1
  dude.shrekShot = 1
elseif(loot == 23) then
  dropExtraLoot("pz39", dude)
  dude.pz39 = 1
  dude.atRifleShot = 10
elseif(loot == 24) then
  dropExtraLoot("boysRifle", dude)
  dude.boysRifle = 1
  dude.atRifleShot = 10
```
- Where: `includes/urb_engine.lua`, line 7353, in `giveExtraLoot`
- Problem code:
```lua
dude.leuchtPistole = 1
```
- Fixed code:
```lua
dude.leuchtPistole = 1
dude.leuchtPistoleShot = 3
```
- Where: `includes/ai.lua`, line 540, in `infantryUpdate`
- Problem code:
```lua
player.deployedTroops[i].atRifleShot = 0
```
- Fixed code:
```lua
if(player.deployedTroops[i].boysRifle <= 0 and player.deployedTroops[i].pz39 <= 0) then
  player.deployedTroops[i].atRifleShot = 0
end
```
- Why it's a bug: The perk gives the weapon without its rounds.

## A Panzerschreck loses its rocket when an AI soldier picks it up
- Where: `includes/urb_engine.lua`, line 7470, in `aiLootage`
- Problem code:
```lua
dude.shrek = 1
```
- Fixed code:
```lua
dude.shrek = 1
dude.shrekShot = tonumber(lootage.argument) or 0
```
- Why it's a bug: The line that keeps the rounds is missing.

## The Johnson LMG can never be found
- Where: `includes/urb_engine.lua`, new code above line 12379
- Problem code: missing
- Fixed code:
```lua
if(randNbr(200) == 1) then
  return("johnson")
end
```
- Why it's a bug: It isn't in any list of guns. 1 in 200 is our guess. Might be intended.

## Germans at a supply depot only ever take the first five items of the list
- Where: `includes/urb_engine.lua`, line 46271, in `germSupplying`
- Problem code:
```lua
if(player.gainz > 1) then
  dice = randNbr(5)
elseif(player.gainz > 4) then
 dice = randNbr(11)
elseif(player.gainz > 24) then
 dice = randNbr(17)
elseif(player.gainz > 34) then
 dice = randNbr(27)
end
```
- Fixed code:
```lua
if(player.gainz > 34) then
  dice = randNbr(27)
elseif(player.gainz > 24) then
  dice = randNbr(17)
elseif(player.gainz > 4) then
  dice = randNbr(11)
elseif(player.gainz > 1) then
  dice = randNbr(5)
end
```
- Why it's a bug: `player.gainz > 1` comes first, so the other lines are never reached.

## A German who takes an alarm kit from a depot gets a Blendkorper
- Where: `includes/urb_engine.lua`, line 46353, in `germSupplying`
- Problem code:
```lua
soldier.blendkorper = 1
```
- Fixed code:
```lua
soldier.alarmKit = 1
```
- Why it's a bug: The text on the next line says "an alarm kit".

## A soldier sent somewhere else still picks up whatever lies there
- Where: `main.lua`, new code above line 58
- Problem code: missing
- Fixed code:
```lua
-- a click on an item is an order to move too, and that one keeps the pickup
if(soldier.grabClicked ~= 1) then
  soldier.grab = 0
end
soldier.grabClicked = 0
```
- Where: `includes/urb_engine.lua`, line 7085, in `lootClickButton`
- Problem code:
```lua
player.deployedTroops[ii].grab = 1
```
- Fixed code:
```lua
player.deployedTroops[ii].grab = 1
player.deployedTroops[ii].grabClicked = 1
```
- Why it's a bug: A new order doesn't clear `grab`.
