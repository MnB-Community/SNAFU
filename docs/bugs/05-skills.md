# Skills

## A sapper's mine detector finds mines on the whole map
- Where: `includes/urb_engine.lua`, line 47309, in `mineDetectorAction`
- Problem code:
```lua
if(soldier.spec == "sapper") then
```
- Fixed code:
```lua
if(soldier.spec == "sapper" and distanceCheck2(soldier, mine) < (500+ tempRange)) then
```
- Why it's a bug: The roll never checks the distance. The circles do, with 500.

## Flamethrowers, camouflage and supply boxes are carried into the next mission
- Where: `includes/bcChecks.lua`, new code above line 1711
- Problem code: missing
- Fixed code:
```lua
removeBuffByTag("flamer", soldier)
removeBuffByTag("stealth", soldier)
removeBuffByTag("camo", soldier)
soldier.supplyBox = 0
```
- Where: `includes/bcChecks.lua`, line 1724, in `soldierBcResetAll`
- Problem code:
```lua
soldier.wireCutter = 0
```
- Fixed code:
```lua
soldier.wireCutter = 0
soldier.supplyBox = 0
```
- Why it's a bug: Nothing ends the skill after the mission.

## The smoke skill uses up a looted smoke grenade
- Where: `includes/urb_engine.lua`, line 26725, in `performSmokeToss`
- Problem code:
```lua
player.deployedTroops[foo].grenadeType = 2
```
- Fixed code:
```lua
player.deployedTroops[foo].grenadeType = 2
player.deployedTroops[foo].skillSmoke = 1
```
- Where: `main.lua`, line 7801, in `love.mousereleased`
- Problem code:
```lua
player.deployedTroops[ii].grenadeType = 2
```
- Fixed code:
```lua
player.deployedTroops[ii].grenadeType = 2
player.deployedTroops[ii].skillSmoke = 0
```
- Where: `includes/urb_engine.lua`, line 12623, in `throwSmoke`
- Problem code:
```lua
if not issuedSmoke and gladbach(player.deployedTroops[dude]) == false then
```
- Fixed code:
```lua
if not issuedSmoke and player.deployedTroops[dude].skillSmoke ~= 1 and gladbach(player.deployedTroops[dude]) == false then
```
- Why it's a bug: The skill uses `throwSmoke`, which always takes a looted one.

## A combat pioneer can't carry more than one HE mine
- Where: `includes/mnb2.lua`, line 4626, in `dropExtraLoot`
- Problem code:
```lua
if(lootName ~= "HEMine") then
```
- Fixed code:
```lua
if(lootname ~= "HEMine") then
```
- Why it's a bug: It says `lootName`, but the parameter is `lootname`.

## Your squad only spots one mine every 10 seconds
- Where: `includes/urb_engine.lua`, line 41218, in `mineDetect`
- Problem code:
```lua
    clone_sfx2:play()
    mine.flagged = 1
...
    if(player.immobility > -180) then
      player.immobility = player.immobility - 30
    end
end
```
- Fixed code:
```lua
    clone_sfx2:play()
end
mine.flagged = 1
...
if(player.immobility > -180) then
  player.immobility = player.immobility - 30
end
```
- Why it's a bug: `mineSpam` is for the voice line, but it blocks the spotting too. Might be intended.

## A sapper can't fortify a workshop
- Where: `main.lua`, line 4889, in `love.mousereleased`
- Problem code:
```lua
if(insideBuilding2(x+player.screenx, y+player.screeny) ~= -1) then
```
- Fixed code:
```lua
if(onFortifiable(x+player.screenx, y+player.screeny)) then
```
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function onFortifiable(x, y)
  if(insideBuilding2(x, y) ~= -1) then
    return true
  end
  for _, ground in ipairs(player.groundType) do
    if(ground.cheeseID ~= nil and ground.radius == 0 and x > ground.x and x < ground.x + ground.width and y > ground.y and y < ground.y + ground.length) then
      for _, place in ipairs(player.buildings) do
        if(place.cheeseID == ground.cheeseID and place.fortifiable == "yes") then
          return true
        end
      end
    end
  end
  return false
end
```
- Why it's a bug: `insideBuilding2` only knows wooden floors. The workshop's is concrete.

## Fortifying a place that can't be fortified uses up the skill
- Where: `main.lua`, line 4889, in `love.mousereleased`
- Problem code:
```lua
if(insideBuilding2(x+player.screenx, y+player.screeny) ~= -1) then
  --take the closest building and make it fortified
  fortify(x+player.screenx,y+player.screeny)
```
- Fixed code:
```lua
if(insideBuilding2(x+player.screenx, y+player.screeny) ~= -1 and fortify(x+player.screenx,y+player.screeny)) then
```
- Where: `includes/urb_engine.lua`, new code above line 12261
- Problem code: missing
- Fixed code:
```lua
return fortID ~= -99
```
- Why it's a bug: It never checks if `fortify` found something. Together with the fix above, the first check is `onFortifiable`.

## Assassination does nothing
- Where: `includes/urb_engine.lua`, new code above line 26859
- Problem code: missing
- Fixed code:
```lua
elseif(buffType == "assassination") then
  dude.buff[#dude.buff].buffType = buffType
  dude.buff[#dude.buff].buffTimer = 999
```
- Where: `includes/urb_engine.lua`, line 16253, in `cqc`
- Problem code:
```lua
if(attacker.assassination > 0) then
```
- Fixed code:
```lua
if(hasBuffByTag("assassination", attacker)) then
  removeBuffByTag("assassination", attacker)
```
- Where: `includes/bcChecks.lua`, line 587, in `menu_goButton`
- Problem code:
```lua
removeBuffByTag("head shot", player.deployedTroops[i])
```
- Fixed code:
```lua
removeBuffByTag("head shot", player.deployedTroops[i])
removeBuffByTag("assassination", player.deployedTroops[i])
```
- Why it's a bug: `buffer` doesn't know this buff.

## A scout who is observing can't fire his flare or throw anything
- Where: `includes/ai.lua`, line 1603, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].observing > 0 and player.deployedTroops[i].state ~= "proneAim" and player.deployedTroops[i].primarySwap == "") then
```
- Fixed code:
```lua
local state = player.deployedTroops[i].state
if(player.deployedTroops[i].observing > 0 and state ~= "proneAim" and player.deployedTroops[i].primarySwap == ""
  and not (string.match(state, "^flare") or string.match(state, "^fragThrow") or string.match(state, "^bazooka") or string.match(state, "^faust"))) then
```
- Why it's a bug: He is put back to `observe` every frame.

## A radioman's bomb and artillery can be called twice
- Where: `includes/urb_engine.lua`, line 2266, in `skillClick`
- Problem code:
```lua
if(player.deployedTroops[convertedId(specID)].skill2Timer <= 0 ) then
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(specID)].skill2Timer <= 0 and player.deployedTroops[convertedId(specID)].callID == 0) then
```
- Where: `includes/urb_engine.lua`, line 2292, in `skillClick`
- Problem code:
```lua
if(player.deployedTroops[convertedId(specID)].skill3Timer <= 0 ) then
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(specID)].skill3Timer <= 0 and player.deployedTroops[convertedId(specID)].callID == 0) then
```
- Why it's a bug: The cooldown only starts when the call goes through. The strafe checks `callID`, these don't.

## Calling a second Stuart or jeep fails but still costs the cooldown
- Where: `includes/urb_engine.lua`, line 1829, in `skillClick`
- Problem code:
```lua
player.deployedTroops[convertedId(specID)].skill3Timer = 300
if(axisEw() == false) then
  if(noOtherStuart()) then
```
- Fixed code:
```lua
if(noOtherStuart()) then
  player.deployedTroops[convertedId(specID)].skill3Timer = 300
  if(axisEw() == false) then
```
- Where: `includes/urb_engine.lua`, line 1910, in `skillClick`
- Problem code:
```lua
player.deployedTroops[convertedId(specID)].skill3Timer = 300
if(axisEw() == false) then
  if(noOtherJeep()) then
```
- Fixed code:
```lua
if(noOtherJeep()) then
  player.deployedTroops[convertedId(specID)].skill3Timer = 300
  if(axisEw() == false) then
```
- Why it's a bug: The cooldown starts before the check for another one.

## Building a defensive position in Classic doesn't use up the shovel
- Where: `includes/urb_engine.lua`, line 17601, in `engyWithShovelNearby`
- Problem code:
```lua
return true
```
- Fixed code:
```lua
return true, player.deployedTroops[i]
```
- Where: `main.lua`, line 6788, in `love.mousereleased`
- Problem code:
```lua
if(engyWithShovelNearby(x+player.screenx, y+player.screeny) ) then
  createDefensivePosition(x+player.screenx, y+player.screeny)
```
- Fixed code:
```lua
local canDig, digger = engyWithShovelNearby(x+player.screenx, y+player.screeny)
if(canDig) then
  createDefensivePosition(x+player.screenx, y+player.screeny)
  if(player.mnb2SubGame ~= 8 and gladbach(digger) == false) then
    digger.shovel = 0
  end
```
- Why it's a bug: It checks for a shovel but never takes it.

## A downed man healed by Spirit of the 29th or morphine stays on the ground
- Where: `includes/urb_engine.lua`, lines 2797 and 2868, in `troopClick`
- Problem code:
```lua
player.deployedTroops[convertedId(idz)].morale = player.deployedTroops[convertedId(idz)].maxMorale
```
- Fixed code:
```lua
player.deployedTroops[convertedId(idz)].morale = player.deployedTroops[convertedId(idz)].maxMorale
if(player.deployedTroops[convertedId(idz)].state == "dead") then
  player.deployedTroops[convertedId(idz)].state = "idle"
end
```
- Where: `includes/urb_engine.lua`, line 2758, in `troopClick`
- Problem code:
```lua
patient.health = patient.maxHealth
```
- Fixed code:
```lua
patient.health = patient.maxHealth
if(patient.state == "dead") then
  patient.state = "idle"
end
```
- Why it's a bug: Only his health is filled. His state stays `dead`.

## Mark Target costs its cooldown even when no target is marked
- Where: `includes/urb_engine.lua`, line 1992, in `skillClick`
- Problem code:
```lua
player.deployedTroops[convertedId(specID)].skill1Timer = 300
```
- Fixed code: remove these lines
- Why it's a bug: The cooldown starts with the button. Marking a target already sets its own.

## One Electronic Warfare station never reveals the enemies
- Where: `includes/mnb2.lua`, line 934, in `spawnMNB2Wave`
- Problem code:
```lua
if(numberOfPlaceablesByName("radarBase") > 1) then
```
- Fixed code:
```lua
if(numberOfPlaceablesByName("radarBase") > 0) then
```
- Why it's a bug: The text says one is enough, the code needs two.

## Counter Intelligence doesn't drop the support call on the Germans who made it
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function counterCallSpot(x, y, callerID)
  local caller = player.deployedTroops[convertedId(callerID)]
  if(caller == nil or caller.faction ~= "axis" or caller.health <= 0) then
    -- the caller is gone, take the nearest German
    caller = nil
    local nearest = 999999
    for i, soldier in ipairs(player.deployedTroops) do
      local distance = distanceCheck(soldier.x, soldier.y, x, y)
      if(soldier.faction == "axis" and soldier.health > 0 and distance < nearest) then
        caller = soldier
        nearest = distance
      end
    end
  end
  if(caller == nil) then
    return x + 1200, y
  end
  return caller.x, caller.y
end
```
- Where: `includes/urb_engine.lua`, lines 14957, 15009 and 15061
- Problem code:
```lua
x = x + 1200
```
- Fixed code:
```lua
x, y = counterCallSpot(x, y, counterCallerID)
```
- Where: `includes/ai.lua`, new code above line 617
- Problem code: missing
- Fixed code:
```lua
player.particles[#player.particles].callerID = player.deployedTroops[i].id
```
- Where: `includes/particlesSystem.lua`, new code above line 6948
- Problem code: missing
- Fixed code:
```lua
counterCallerID = ticle.callerID
```
- Where: `includes/urb_engine.lua`, line 14738, in `redSmokeBlast`
- Problem code:
```lua
player.delayedAction[#player.delayedAction].arg2 = 0
```
- Fixed code:
```lua
player.delayedAction[#player.delayedAction].arg2 = counterCallerID
```
- Where: `includes/urb_engine.lua`, line 14802, in `pinkSmokeBlast`
- Problem code:
```lua
player.delayedAction[#player.delayedAction].arg2 = 0
```
- Fixed code:
```lua
player.delayedAction[#player.delayedAction].arg2 = counterCallerID
```
- Where: `includes/urb_engine.lua`, line 15235, in `axisStrafe`
- Problem code:
```lua
function axisStrafe(foo)
```
- Fixed code:
```lua
function axisStrafe(foo, callerID)
```
- Where: `includes/urb_engine.lua`, line 15240, in `axisStrafe`
- Problem code:
```lua
tempx = tempx + 2050
```
- Fixed code:
```lua
tempx = counterCallSpot(foo, 360, callerID) + 950
```
- Where: `includes/urb_engine.lua`, line 15298, in `stukaStrafe`
- Problem code:
```lua
function stukaStrafe(foo)
```
- Fixed code:
```lua
function stukaStrafe(foo, callerID)
```
- Where: `includes/urb_engine.lua`, line 15303, in `stukaStrafe`
- Problem code:
```lua
tempx = tempx + 2050
```
- Fixed code:
```lua
tempx = counterCallSpot(foo, 360, callerID) + 95
```
- Where: `includes/urb_engine.lua`, new code above line 12553
- Problem code: missing
- Fixed code:
```lua
player.particles[#player.particles].callerID = player.deployedTroops[dude].id
```
- Where: `includes/particlesSystem.lua`, line 7000, in `updateParticle`
- Problem code:
```lua
ticle.x = ticle.x + 1200
me262Strike(ticle.x, ticle.y)
```
- Fixed code:
```lua
ticle.x, ticle.y = counterCallSpot(ticle.x, ticle.y, ticle.callerID)
me262Strike(ticle.x + 200, ticle.y)
```
- Why it's a bug: The call is only moved to the right by a fixed distance.
