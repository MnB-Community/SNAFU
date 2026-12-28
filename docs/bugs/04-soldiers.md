# Soldiers

## Your squad loses its perks when the Campaign starts over
- Where: `includes/urb_engine.lua`, line 39155, in `preGameAdmin`
- Problem code:
```lua
player.deployedTroops[1].perks = {randNbr(21)}
...
player.deployedTroops[2].perks = {randNbr(21)}
...
player.deployedTroops[3].perks = {randNbr(21)}
...
player.deployedTroops[4].perks = {randNbr(21)}
...
player.deployedTroops[5].perks = {randNbr(21)}
...
player.deployedTroops[6].perks = {randNbr(21)}
```
- Fixed code:
```lua
if(#player.deployedTroops[1].perks == 0) then player.deployedTroops[1].perks = {randNbr(21)} end
...
if(#player.deployedTroops[2].perks == 0) then player.deployedTroops[2].perks = {randNbr(21)} end
...
if(#player.deployedTroops[3].perks == 0) then player.deployedTroops[3].perks = {randNbr(21)} end
...
if(#player.deployedTroops[4].perks == 0) then player.deployedTroops[4].perks = {randNbr(21)} end
...
if(#player.deployedTroops[5].perks == 0) then player.deployedTroops[5].perks = {randNbr(21)} end
...
if(#player.deployedTroops[6].perks == 0) then player.deployedTroops[6].perks = {randNbr(21)} end
```
- Why it's a bug: The landing gives every man one random perk, even if he already has some.

## Commandos from crates and Hasty Defense have no frags
- Where: `includes/mnb2.lua`, line 5782, in `mnb2HastyDefence`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].worth = 5
```
- Fixed code:
```lua
player.deployedTroops[#player.deployedTroops].worth = 5
player.deployedTroops[#player.deployedTroops].frags = 9999
```
- Where: `includes/mnb2.lua`, line 5857, in `mnb2CrateSpawner`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].worth = 5
```
- Fixed code:
```lua
player.deployedTroops[#player.deployedTroops].worth = 5
player.deployedTroops[#player.deployedTroops].frags = 9999
```
- Why it's a bug: All other commandos get 9999.

## A soldier who has just fired a burst can lose the grenade throw he starts
- Where: `includes/urb_engine.lua`, line 9896, in `makeIdle`
- Problem code:
```lua
if(player.deployedTroops[idz].health > 10 or player.deployedTroops[idz].state ~= "dead" or player.deployedTroops[idz].state ~= "pinned" and player.deployedTroops[idz].state == "aiming") then
```
- Fixed code:
```lua
local state = player.deployedTroops[idz].state
local throwing = string.match(state, "^fragThrow") or string.match(state, "^bazooka") or string.match(state, "^faust") or string.match(state, "^flare")
if(player.deployedTroops[idz].health > 10 and not throwing) then
```
- Why it's a bug: With these `or`s the check is always true for a healthy man, so he is set to idle.

## Soldiers behind an anti-tank rifle or a bipod can't throw grenades or fire launchers
- Where: `includes/ai.lua`, line 1597, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].bipod == 1 and player.deployedTroops[i].weapon.jammed == 0 and player.deployedTroops[i].weapon.ammo > 0 and player.deployedTroops[i].pinned == 0) then
  player.deployedTroops[i].state = "proneAim"
end
if(player.deployedTroops[i].primarySwap ~= "" and player.deployedTroops[i].pinned == 0 and player.deployedTroops[i].weapon.jammed == 0) then
```
- Fixed code:
```lua
local throwing = string.match(man.state, "^fragThrow") or string.match(man.state, "^bazooka") or string.match(man.state, "^faust") or string.match(man.state, "^flare")
if(player.deployedTroops[i].bipod == 1 and player.deployedTroops[i].weapon.jammed == 0 and player.deployedTroops[i].weapon.ammo > 0 and player.deployedTroops[i].pinned == 0 and not throwing) then
  player.deployedTroops[i].state = "proneAim"
end
if(player.deployedTroops[i].primarySwap ~= "" and player.deployedTroops[i].pinned == 0 and player.deployedTroops[i].weapon.jammed == 0 and not throwing) then
```
- Why it's a bug: He is put back to `proneAim` every frame.

## A burning soldier still finishes his throw or Panzerfaust shot
- Where: `includes/ai.lua`, line 422, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].stateTimer <= 0) then
```
- Fixed code:
```lua
local throwing = string.match(man.state, "^fragThrow") or string.match(man.state, "^bazooka") or string.match(man.state, "^faust") or string.match(man.state, "^flare")
if(player.deployedTroops[i].stateTimer <= 0 and not (player.deployedTroops[i].onFire > 0 and throwing)) then
```
- Why it's a bug: What he started before he caught fire isn't stopped.

## Men who burn to death don't count as kills or casualties
- Where: `includes/ai.lua`, line 6088, in `soldierAI`
- Problem code:
```lua
soldier.dead = 1
```
- Fixed code:
```lua
soldier.dead = 1
countBurntMan(soldier)
```
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function countBurntMan(dude)
  if(dude.faction == "axis") then
    if(player.gameType == 0) then
      player.kills = player.kills + 1
    end
  elseif(dude.faction == "allied") then
    if(hasPerk(dude, 5) and randNbr(100) > player.bcModAlliesNoAir) then
      player.delayedAction[#player.delayedAction+1] = {action="alliedAirborneDrop", timer=randNbr(10)+9, arg1=dude.x, arg2=0, arg3=0, arg4=0, arg5=0}
      playAlliedCargoSound()
      floatyIcon(dude, "perk_5")
    end
    if(dude.playerControlled == 1 or player.mnb2SubGame == 8) then
      demoralizeTroops(dude, 350, math.floor(dude.xp/2))
    end
    if(player.mnb2SubGame == 8) then
      recordTrenchCasualty()
    end
    if(dude.playerControlled == 1) then
      if(player.gameType == 0) then
        player.casualty = player.casualty + 1
        player.currentCasualty = player.currentCasualty + 1
        player.noCasWin = 0
      else
        player.mnb2Casualty = player.mnb2Casualty + 1
        player.mnb2TotalCasualty = BattleRecords.addCareer(player, player.mnb2TotalCasualty, 1)
        player.mnb2lifeTimeSum = player.mnb2lifeTimeSum + dude.combatTime
      end
      if(hasRib(37) and randNbr(100) <= 1) then
        ribReplacement()
      end
      if(hasRib(38) and randNbr(100) <= 5) then
        ribReplacement()
      end
      if(hasRib(39) and randNbr(100) <= 10) then
        ribReplacement()
      end
      bcReplacement()
    end
  end
end
```
- Why it's a bug: The fire sets `dead` itself, so `death` skips everything.

## A German aiming a Panzerfaust also has it on his back
- Where: `includes/drawFiles.lua`, line 772, in `drawState0`
- Problem code:
```lua
if(not pionier and (soldier.lootFaust > 0 or soldier.faust > 0 and soldier.onFire == 0))then
```
- Fixed code:
```lua
if(not pionier and (soldier.lootFaust > 0 or soldier.faust > 0 and soldier.onFire == 0 and soldier.state ~= "bazooka1"))then
```
- Where: `includes/drawFiles.lua`, line 678, in `drawState0`
- Problem code:
```lua
if(not pionier and soldier.improvedFaust > 0 and soldier.onFire == 0)then
```
- Fixed code:
```lua
if(not pionier and soldier.improvedFaust > 0 and soldier.onFire == 0 and soldier.state ~= "bazooka1")then
```
- Why it's a bug: It's only removed after the shot.

## Your men never comment on enemies set on fire by a flamethrower
- Where: `includes/ai.lua`, line 240, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[o].faction == "axis" and player.deployedTroops[i] == "allied") then
```
- Fixed code:
```lua
if(player.deployedTroops[o].faction == "axis" and player.deployedTroops[i].faction == "allied") then
```
- Why it's a bug: `.faction` is missing.

## In Classic your men throw looted contact frags without your order
- Where: `includes/ai.lua`, line 7464, in `combatDecision`
- Problem code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.fragTimer <= 0 and dude.contactFrag > 0 and randNbr(100) < (30+dude.xp/10)and distanceCheck2(dude, target) < 800) then
```
- Fixed code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.playerControlled == 0 and dude.fragTimer <= 0 and dude.contactFrag > 0 and randNbr(100) < (30+dude.xp/10)and distanceCheck2(dude, target) < 800) then
```
- Why it's a bug: The text says "right click to deploy". Might be intended.

## A man at an observation post can't reload or clear a jam
- Where: `includes/ai.lua`, line 1603, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].observing > 0 and player.deployedTroops[i].state ~= "proneAim" and player.deployedTroops[i].primarySwap == "") then
```
- Fixed code:
```lua
if(player.deployedTroops[i].observing > 0 and player.deployedTroops[i].weapon.jammed == 0 and player.deployedTroops[i].weapon.ammo > 0 and player.deployedTroops[i].state ~= "proneAim" and player.deployedTroops[i].primarySwap == "") then
```
- Why it's a bug: He is put back to `observe` every frame.

## Snipers in Classic's SS and Fallschirmjager blitzes turn into machine gunners
- Where: `includes/mnb2.lua`, line 4306, in `mnb2CreateSS`
- Problem code:
```lua
if(randNbr(100) < 75) then
```
- Fixed code:
```lua
if(player.deployedTroops[#player.deployedTroops].spec ~= "sniper" and randNbr(100) < 75) then
```
- Where: `includes/mnb2.lua`, line 4247, in `mnb2CreateFJ`
- Problem code:
```lua
if(randNbr(100) < 75) then
```
- Fixed code:
```lua
if(player.deployedTroops[#player.deployedTroops].spec ~= "sniper" and randNbr(100) < 75) then
```
- Why it's a bug: The new gun is given without checking if he is a sniper.

## Machine guns meant for SS men, officers and Volkssturm go to another soldier
- Where: `includes/ai.lua`, lines 2386, 2445 and 2511, in `createSS`, `createVolksSturm` and `createOfficer`
- Problem code:
```lua
  player.deployedTroops[#player.deployedTroops].spec = "gunner"
  weaponCreator(player.deployedTroops[#player.deployedTroops].weapon, "zb26")
else
  if(randNbr(100) < 70) then
    player.deployedTroops[#player.deployedTroops].spec = "gunner"
    weaponCreator(player.deployedTroops[#player.deployedTroops].weapon, "mg42")
  else
    player.deployedTroops[#player.deployedTroops].spec = "gunner"
    weaponCreator(player.deployedTroops[#player.deployedTroops].weapon, "mg34")
```
- Fixed code:
```lua
  player.deployedTroops[i].spec = "gunner"
  weaponCreator(player.deployedTroops[i].weapon, "zb26")
else
  if(randNbr(100) < 70) then
    player.deployedTroops[i].spec = "gunner"
    weaponCreator(player.deployedTroops[i].weapon, "mg42")
  else
    player.deployedTroops[i].spec = "gunner"
    weaponCreator(player.deployedTroops[i].weapon, "mg34")
```
- Where: `includes/ai.lua`, line 2406, in `createSS`
- Problem code:
```lua
  weaponCreator(player.deployedTroops[#player.deployedTroops].weapon, "g98")
else
  weaponCreator(player.deployedTroops[#player.deployedTroops].weapon, "g43")
```
- Fixed code:
```lua
  weaponCreator(player.deployedTroops[i].weapon, "g98")
else
  weaponCreator(player.deployedTroops[i].weapon, "g43")
```
- Why it's a bug: They go to `#player.deployedTroops` instead of `i`.

## A man set on fire while reloading stands in the flames unharmed
- Where: `includes/ai.lua`, line 1686, in `infantryUpdate`
- Problem code:
```lua
player.deployedTroops[i].actionTimer = player.deployedTroops[i].actionTimer - dt
```
- Fixed code:
```lua
player.deployedTroops[i].actionTimer = player.deployedTroops[i].actionTimer - dt
if(player.deployedTroops[i].onFire > 0 and string.match(player.deployedTroops[i].state, "reload")) then
  player.deployedTroops[i].actionTimer = 0
end
```
- Why it's a bug: Burning waits for `actionTimer`, and the reload keeps setting it back to 3.

## A Volkssturm man who changes sides changes another soldier's age
- Where: `includes/urb_engine.lua`, line 48187, in `actionableIntelligence`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].age = 11 + randNbr(54)
```
- Fixed code:
```lua
soldier.age = 11 + randNbr(54)
```
- Why it's a bug: It uses the last man in the list instead of `soldier`.

## A wound from frangible rounds still bleeds in the next mission
- Where: `includes/bcChecks.lua`, line 581, in `menu_goButton`
- Problem code:
```lua
player.deployedTroops[i].onFire = 0
```
- Fixed code:
```lua
player.deployedTroops[i].onFire = 0
player.deployedTroops[i].frangibled = 0
```
- Why it's a bug: `frangibled` isn't cleared with the other wounds.

## Replacements who arrive during a battle have no perk
- Where: `includes/bcChecks.lua`, line 1461, in `bcReplacement`
- Problem code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
```
- Fixed code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
if(player.gameType == 0) then
  player.deployedTroops[deadPeep].perks = {randNbr(21)}
  assignNextPerk(player.deployedTroops[deadPeep])
end
```
- Where: `includes/bcChecks.lua`, line 1493, in `ribReplacement`
- Problem code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
```
- Fixed code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
if(player.gameType == 0) then
  player.deployedTroops[deadPeep].perks = {randNbr(21)}
  assignNextPerk(player.deployedTroops[deadPeep])
end
```
- Where: `includes/bcChecks.lua`, line 1530, in `alarmReplacement`
- Problem code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
```
- Fixed code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
if(player.gameType == 0) then
  player.deployedTroops[deadPeep].perks = {randNbr(21)}
  assignNextPerk(player.deployedTroops[deadPeep])
end
```
- Where: `includes/urb_engine.lua`, line 256, in `performPlayerSkill1`
- Problem code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
```
- Fixed code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
if(player.gameType == 0) then
  player.deployedTroops[deadPeep].perks = {randNbr(21)}
  assignNextPerk(player.deployedTroops[deadPeep])
end
```
- Where: `includes/urb_engine.lua`, line 4397, in `alarmSounding`
- Problem code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
```
- Fixed code:
```lua
createAlliedSoldier(player.deployedTroops[deadPeep])
if(player.gameType == 0) then
  player.deployedTroops[deadPeep].perks = {randNbr(21)}
  assignNextPerk(player.deployedTroops[deadPeep])
end
```
- Where: `includes/urb_engine.lua`, line 6832, in `buttonUpdate`
- Problem code:
```lua
createAlliedSoldier(player.deployedTroops[i])
```
- Fixed code:
```lua
createAlliedSoldier(player.deployedTroops[i])
player.deployedTroops[i].perks = {randNbr(21)}
assignNextPerk(player.deployedTroops[i])
```
- Why it's a bug: Only men who join between maps get one.

## Soldiers stare at an enemy at the edge of a tree and never shoot
- Where: `includes/ai.lua`, line 7770, in `combatDecision`
- Problem code:
```lua
if(stepInTree(target) == false ) then
```
- Fixed code:
```lua
if(stepInTree(target) == false or los2(dude, target)) then
```
- Why it's a bug: He targets a man he can see, but then can't shoot because of the tree.

## Soldiers don't notice a hidden German right next to them
- Where: `includes/ai.lua`, new code above line 6797
- Problem code: missing
- Fixed code:
```lua
--uncovers a hidden enemy next to him
enemyCqc(soldier)
```
- Why it's a bug: `enemyCqc` is never called for an idle man.

## A soldier who was on fire runs at the wrong speed for the rest of the war
- Where: `includes/ai.lua`, line 6082, in `soldierAI`
- Problem code:
```lua
soldier.speed = 100
```
- Fixed code: remove these lines
- Where: `includes/ai.lua`, line 1162, in `infantryUpdate`
- Problem code:
```lua
local currentSpeed = player.deployedTroops[i].speed
if(player.deployedTroops[i].weapon ~= nil) then
  currentSpeed = player.deployedTroops[i].speed  - player.deployedTroops[i].weapon.bulk
end
```
- Fixed code:
```lua
local currentSpeed = player.deployedTroops[i].speed
if(player.deployedTroops[i].onFire > 0) then
  currentSpeed = 100
end
if(player.deployedTroops[i].weapon ~= nil) then
  currentSpeed = currentSpeed - player.deployedTroops[i].weapon.bulk
end
```
- Why it's a bug: The fire overwrites his `speed` and never gives it back.

## Germans waste their fire extinguisher when it can't work
- Where: `includes/ai.lua`, line 378, in `infantryUpdate`
- Problem code:
```lua
if((player.deployedTroops[i].faction == "axis" or player.deployedTroops[i].playerControlled == 0 ) and player.deployedTroops[i].extinguisher == 1) then
```
- Fixed code:
```lua
if((player.deployedTroops[i].faction == "axis" or player.deployedTroops[i].playerControlled == 0 ) and player.deployedTroops[i].extinguisher == 1 and player.deployedTroops[i].health > 10 and player.deployedTroops[i].pinned <= 0 and player.deployedTroops[i].onFire <= 0) then
```
- Where: `includes/ai.lua`, line 389, in `infantryUpdate`
- Problem code:
```lua
if(distanceCheck2(player.deployedTroops[i], player.deployedTroops[o] )< 300) then
```
- Fixed code:
```lua
if(distanceCheck2(player.deployedTroops[i], player.deployedTroops[o] )< 200) then
```
- Why it's a bug: It doesn't work when he is pinned, down, burning or more than 200 away.

## Germans never fire flares at supply depots, and throw grenades at one right beside them
- Where: `includes/ai.lua`, line 8572, in `palisadeDetect`
- Problem code:
```lua
elseif( soldier.faction == "axis" and soldier.pinkSmoke > 0 and randNbr(100) < 10 and  distanceCheck2(dude, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.yellowSmoke > 0 and randNbr(100) < 10 and  distanceCheck2(dude, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.purpleSmoke > 0 and randNbr(100) < 10 and  distanceCheck2(dude, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.frags > 0 and randNbr(100) < 10 and  distanceCheck2(dude, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.contactFrag > 0 and randNbr(100) < 10 and  distanceCheck2(dude, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.atGrenade > 0 and randNbr(100) < 10 and  distanceCheck2(dude, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.flare > 0 and randNbr(100) < 15 and  distanceCheck2(dude, site) > 400 and  distanceCheck2(dude, site) < 1200) then
```
- Fixed code:
```lua
elseif( soldier.faction == "axis" and soldier.pinkSmoke > 0 and randNbr(100) < 10 and  distanceCheck2(soldier, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.yellowSmoke > 0 and randNbr(100) < 10 and  distanceCheck2(soldier, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.purpleSmoke > 0 and randNbr(100) < 10 and  distanceCheck2(soldier, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.frags > 0 and randNbr(100) < 10 and  distanceCheck2(soldier, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.contactFrag > 0 and randNbr(100) < 10 and  distanceCheck2(soldier, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.atGrenade > 0 and randNbr(100) < 10 and  distanceCheck2(soldier, site) > 300) then
...
elseif( soldier.faction == "axis" and soldier.flare > 0 and randNbr(100) < 15 and  distanceCheck2(soldier, site) > 400 and  distanceCheck2(soldier, site) < 1200) then
```
- Why it's a bug: There is no `dude` here, it's `soldier`.

## Men with a bazooka or Panzerfaust stand idle when a tank is near but out of sight
- Where: `includes/ai.lua`, line 7127, in `soldierAI`
- Problem code:
```lua
if(soldier.spec == "gunner" and #soldier.targetOpportunities > 0 or (soldier.targetPointer ~= 0 and (soldier.targetDistance < 1281 or soldier.targetDistance < faustReach or soldier.tag == "zombie" or soldier.spec == "sniper" or (soldier.spec == "mortarMan" and soldier.mortar > 0))) and (fausterAlert(soldier) <= 0 and zookerAlert(soldier) <= 0)) then
```
- Fixed code:
```lua
if(soldier.spec == "gunner" and #soldier.targetOpportunities > 0 or (soldier.targetPointer ~= 0 and (soldier.targetDistance < 1281 or soldier.targetDistance < faustReach or soldier.tag == "zombie" or soldier.spec == "sniper" or (soldier.spec == "mortarMan" and soldier.mortar > 0))) and ((fausterAlert(soldier) <= 0 and zookerAlert(soldier) <= 0) or not vehicleInReach(soldier, math.max(soldier.detectRange, faustReach)))) then
```
- Where: `includes/ai.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function vehicleInReach(soldier, range)
  for _, vehicle in ipairs(player.deployedVehicles) do
    if(vehicle.faction ~= soldier.faction and vehicle.health > 0 and vehicle.dead == 0 and vehicle.y > 0 and vehicle.y < 720
        and vehicle.driver + vehicle.gunner > 0 and distanceCheck2(soldier, vehicle) < range
        and (vehicle.hidden == 0 or soldier.spec == "scout" or soldier.weapon.tag == "irstg44") and visibleVehicle(soldier, vehicle)) then
      return true
    end
  end
  return false
end
```
- Why it's a bug: They drop their target for any vehicle nearby, even one they can't see.

## German snipers don't pick the most experienced soldier
- Where: `includes/ai.lua`, line 6975, in `soldierAI`
- Problem code:
```lua
local targetDistance = distanceCheck(soldier.x, soldier.y, target.x, target.y)
```
- Fixed code:
```lua
local targetDistance = distanceCheck(soldier.x, soldier.y, target.x, target.y)
if soldier.faction == "axis" and soldier.spec == "sniper" then
  targetDistance = 100 - target.xp
end
```
- Why it's a bug: Experience is compared with a distance in pixels, so the first man always wins.

## Zombies fire rifles, grenades and Panzerfausts at vehicles
- Where: `includes/ai.lua`, line 4773, in `infantryVsVehicle`
- Problem code:
```lua
local tgt = convertedId2(dude.targetPointer)
```
- Fixed code:
```lua
local tgt = convertedId2(dude.targetPointer)
if(dude.tag == "zombie" and player.deployedVehicles[tgt] ~= nil) then
  dude.temporaryStop = 0
  dude.targetx = player.deployedVehicles[tgt].x
  dude.targety = player.deployedVehicles[tgt].y
  return
end
```
- Why it's a bug: They fight vehicles like normal Germans. Might be intended.

## Classic waves can appear behind your most forward soldiers
- Where: `includes/mnb2.lua`, new code above line 448
- Problem code: missing
- Fixed code:
```lua
local alliedFrontLine = waveFrontLine
```
- Where: `includes/mnb2.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function waveFrontLine()
  local front = alliedFrontLine()
  if(player.mnb2SubGame ~= 8) then
    for _, man in ipairs(player.deployedTroops) do
      if(man.faction == "allied" and man.health > 10 and man.bridgeSoldier == 0) then
        front = math.max(front, man.x)
      end
    end
  end
  return front
end
```
- Where: `includes/mnb2.lua`, line 6177, in `mnb2CreateSniperBossWave`
- Problem code:
```lua
local position = alliedFrontLine() + 1500 + (randNbr(player.currentWave * 100))
```
- Fixed code:
```lua
local position = waveFrontLine() + 1500 + (randNbr(player.currentWave * 100))
```
- Where: `includes/mnb2.lua`, line 5715, in `sizeControl`
- Problem code:
```lua
frontalAssault(alliedFrontLine(), squadSizer()*2)
```
- Fixed code:
```lua
frontalAssault(waveFrontLine(), squadSizer()*2)
```
- Where: `includes/urb_engine.lua`, line 43673, in `spawnCombinedForce`
- Problem code:
```lua
local position = alliedFrontLine() + 2000
```
- Fixed code:
```lua
local position = waveFrontLine() + 2000
```
- Why it's a bug: `alliedFrontLine` only counts men who were just spotted. Might be intended.

## A German shoots with his melee skill after a fight hand to hand
- Where: `includes/urb_engine.lua`, line 16205, in `cqc`
- Problem code:
```lua
if(attacker.faction == "axis") then
  attacker.skill = 30 + (player.diff * 15)
end
if(defender.faction == "axis") then
  defender.skill = 30 + (player.diff * 15)
end
--
if(attacker.spec == "commando") then
  aSkill = attacker.skill + 10
end
```
- Fixed code:
```lua
if(attacker.faction == "axis") then
  aSkill = 30 + (player.diff * 15)
end
if(defender.faction == "axis") then
  dSkill = 30 + (player.diff * 15)
end
--
if(attacker.spec == "commando") then
  aSkill = aSkill + 10
end
```
- Why it's a bug: The melee skill is written into his real skill, and too late for the first blow. Might be intended.

## A panicking soldier can run toward the enemy
- Where: `includes/ai.lua`, line 5844, in `soldierAI`
- Problem code:
```lua
soldier.targetx = soldier.targetx - 1280
```
- Fixed code:
```lua
soldier.targetx = soldier.x - 1280
```
- Why it's a bug: He runs 1280 back from his destination, not from where he stands.

## Machine gunners don't fire at spotted enemies that everybody else fires at
- Where: `includes/ai.lua`, line 6935, in `soldierAI`
- Problem code:
```lua
if(distanceCheck(soldier.x, soldier.y, player.deployedTroops[u].x, player.deployedTroops[u].y) < detectRange) then
```
- Fixed code:
```lua
if(distanceCheck(soldier.x, soldier.y, player.deployedTroops[u].x, player.deployedTroops[u].y) < detectRange or (player.deployedTroops[u].flagged > 0 and distanceCheck(soldier.x, soldier.y, player.deployedTroops[u].x, player.deployedTroops[u].y) < 1280)) then
```
- Why it's a bug: Everybody else can fire at spotted enemies within 1280.

## A replacement is hit by the burst that killed the man before him
- Where: `includes/bcChecks.lua`, line 1460, in `bcReplacement`
- Problem code:
```lua
player.deployedTroops[deadPeep] = {}
```
- Fixed code:
```lua
forgetSoldier(deadPeep)
player.deployedTroops[deadPeep] = {}
```
- Where: `includes/bcChecks.lua`, line 1492, in `ribReplacement`
- Problem code:
```lua
player.deployedTroops[deadPeep] = {}
```
- Fixed code:
```lua
forgetSoldier(deadPeep)
player.deployedTroops[deadPeep] = {}
```
- Where: `includes/bcChecks.lua`, line 1529, in `alarmReplacement`
- Problem code:
```lua
player.deployedTroops[deadPeep] = {}
```
- Fixed code:
```lua
forgetSoldier(deadPeep)
player.deployedTroops[deadPeep] = {}
```
- Where: `includes/urb_engine.lua`, line 255, in `performPlayerSkill1`
- Problem code:
```lua
player.deployedTroops[deadPeep] = {}
```
- Fixed code:
```lua
forgetSoldier(deadPeep)
player.deployedTroops[deadPeep] = {}
```
- Where: `includes/urb_engine.lua`, line 4396, in `alarmSounding`
- Problem code:
```lua
player.deployedTroops[deadPeep] = {}
```
- Fixed code:
```lua
forgetSoldier(deadPeep)
player.deployedTroops[deadPeep] = {}
```
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function forgetSoldier(place)
  local places = {}
  for z=1, #player.deployedTroops, 1 do
    if(z ~= place) then
      places[z] = z
    end
  end
  require("includes/actorReferences").remap(player, places, {[player.deployedTroops[place].id] = true})
end
```
- Why it's a bug: The gun aims at a place in the list, and the new man takes that place.

## Soldiers fire at the bottom of the map after their target was blown apart
- Where: `includes/ai.lua`, line 6837, in `soldierAI`
- Problem code:
```lua
if(player.deployedTroops[convertedId(soldier.targetPointer)] ~= nil) then
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(soldier.targetPointer)] ~= nil and player.deployedTroops[convertedId(soldier.targetPointer)].health > 0) then
```
- Why it's a bug: The body is moved off the map but stays in the list.

## French soldiers caught in wire shout in English
- Where: `includes/ai.lua`, line 1377, in `infantryUpdate`
- Problem code:
```lua
if(randNbr(100) < 50) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].tag ~= "french" and randNbr(100) < 50) then
```
- Where: `includes/ai.lua`, line 159, in `stepInEntanglement`
- Problem code:
```lua
if randNbr(100) < 50 then
```
- Fixed code:
```lua
if man.tag ~= "french" and randNbr(100) < 50 then
```
- Why it's a bug: The English voice plays before the French check.

## Panicking soldiers stop to read leaflets
- Where: `includes/ai.lua`, line 5833, in `soldierAI`
- Problem code:
```lua
propagandaGathering(soldier)
```
- Fixed code:
```lua
if(soldier.retreating <= 0) then
  propagandaGathering(soldier)
end
```
- Why it's a bug: It never checks `retreating`.

## The H key stops a burning soldier
- Where: `main.lua`, line 8476, in `love.keypressed`
- Problem code:
```lua
if(player.deployedTroops[i].faction == "allied" and player.deployedTroops[i].playerControlled == 1 and player.deployedTroops[i].confused <= 0 and player.deployedTroops[i].retreating <= 0) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].faction == "allied" and player.deployedTroops[i].playerControlled == 1 and player.deployedTroops[i].confused <= 0 and player.deployedTroops[i].retreating <= 0 and player.deployedTroops[i].onFire <= 0) then
```
- Why it's a bug: It never checks `onFire`.

## An order given with Alt turns a panicking or burning soldier around
- Where: `main.lua`, line 8499, in `love.keyreleased`
- Problem code:
```lua
if order and soldier.faction == "allied" then
```
- Fixed code:
```lua
if order and soldier.faction == "allied" and soldier.retreating <= 0 and soldier.onFire <= 0 then
```
- Why it's a bug: It never checks `retreating` and `onFire`.

## A man told to fire a bazooka or rifle grenade fires on the run and walks on
- Where: `main.lua`, line 4739, in `love.mousereleased`
- Problem code:
```lua
zooking(player.deployedTroops[convertedId(mousePrompter)], x+player.screenx, y+player.screeny)
```
- Fixed code:
```lua
gunner.targetx = gunner.x
gunner.targety = gunner.y
zooking(player.deployedTroops[convertedId(mousePrompter)], x+player.screenx, y+player.screeny)
```
- Where: `main.lua`, line 4575, in `love.mousereleased`
- Problem code:
```lua
player.deployedTroops[convertedId(mousePrompter)].state = "aim"
```
- Fixed code:
```lua
player.deployedTroops[convertedId(mousePrompter)].targetx = player.deployedTroops[convertedId(mousePrompter)].x
player.deployedTroops[convertedId(mousePrompter)].targety = player.deployedTroops[convertedId(mousePrompter)].y
player.deployedTroops[convertedId(mousePrompter)].state = "aim"
```
- Why it's a bug: Throwing a frag or firing a mortar stops him first. These don't.

## Zombies pick up loot and use flamethrowers
- Where: `includes/ai.lua`, line 1737, in `infantryUpdate`
- Problem code:
```lua
if((player.deployedTroops[i].faction == "axis" or player.deployedTroops[i].playerControlled == 0) and player.deployedTroops[i].onFire == 0) then
```
- Fixed code:
```lua
if((player.deployedTroops[i].faction == "axis" or player.deployedTroops[i].playerControlled == 0) and player.deployedTroops[i].onFire == 0 and player.deployedTroops[i].tag ~= "zombie") then
```
- Where: `includes/ai.lua`, line 1613, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].faction == "axis" and player.deployedTroops[i].supplied == 0 and player.deployedTroops[i].health > 10 and player.deployedTroops[i].onFire <= 0 ) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].faction == "axis" and player.deployedTroops[i].tag ~= "zombie" and player.deployedTroops[i].supplied == 0 and player.deployedTroops[i].health > 10 and player.deployedTroops[i].onFire <= 0 ) then
```
- Where: `includes/ai.lua`, line 7142, in `soldierAI`
- Problem code:
```lua
if(soldier.flamer > 0) then
```
- Fixed code:
```lua
if(soldier.flamer > 0 and soldier.tag ~= "zombie") then
```
- Why it's a bug: They are made from Germans and keep their gear. Might be intended.

## Fires are put out through walls
- Where: `includes/ai.lua`, line 334, in `infantryUpdate`
- Problem code:
```lua
if(distanceCheck2(player.deployedTroops[i], firez)< 350) then
```
- Fixed code:
```lua
if(distanceCheck2(player.deployedTroops[i], firez)< 350 and los(player.deployedTroops[i].x, firez.x, player.deployedTroops[i].y, firez.y)) then
```
- Where: `includes/ai.lua`, line 301, in `infantryUpdate`
- Problem code:
```lua
if(distanceCheck2(player.deployedTroops[i], player.deployedTroops[o] )< 200) then
```
- Fixed code:
```lua
if(distanceCheck2(player.deployedTroops[i], player.deployedTroops[o] )< 200 and los(player.deployedTroops[i].x, player.deployedTroops[o].x, player.deployedTroops[i].y, player.deployedTroops[o].y)) then
```
- Where: `includes/ai.lua`, line 409, in `infantryUpdate`
- Problem code:
```lua
if(distanceCheck2(player.deployedTroops[i], firez)< 300) then
```
- Fixed code:
```lua
if(distanceCheck2(player.deployedTroops[i], firez)< 300 and los(player.deployedTroops[i].x, firez.x, player.deployedTroops[i].y, firez.y)) then
```
- Where: `includes/ai.lua`, line 389, in `infantryUpdate`
- Problem code:
```lua
if(distanceCheck2(player.deployedTroops[i], player.deployedTroops[o] )< 300) then
```
- Fixed code:
```lua
if(distanceCheck2(player.deployedTroops[i], player.deployedTroops[o] )< 300 and los(player.deployedTroops[i].x, player.deployedTroops[o].x, player.deployedTroops[i].y, player.deployedTroops[o].y)) then
```
- Why it's a bug: The line of sight is never checked.

## A downed man who catches fire gets up and runs
- Where: `includes/ai.lua`, line 1113, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].health > 10 or (player.deployedTroops[i].health > 0 and player.deployedTroops[i].onFire > 0)) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].health > 10 or (player.deployedTroops[i].health > 0 and player.deployedTroops[i].onFire > 0 and string.match(player.deployedTroops[i].state, "^buringMan"))) then
```
- Where: `includes/ai.lua`, line 6066, in `soldierAI`
- Problem code:
```lua
soldier.state = "buringMan"..randNbr(4)
if(randNbr(100)<10) then
  soldier.targetx = randNbr(player.endLine + 200)
  soldier.targety = randNbr(720)
end
```
- Fixed code:
```lua
if(soldier.health <= 10 and not string.match(soldier.state, "^buringMan")) then
  --he was already down
  soldier.state = "dead"
  soldier.targetx = soldier.x
  soldier.targety = soldier.y
else
  soldier.state = "buringMan"..randNbr(4)
  if(randNbr(100)<10) then
    soldier.targetx = randNbr(player.endLine + 200)
    soldier.targety = randNbr(720)
  end
end
```
- Why it's a bug: The check includes men who were already down.

## Mud never gives the Bacon Strips medal, and the medal does nothing
- Where: `includes/ai.lua`, line 1311, in `infantryUpdate`
- Problem code:
```lua
player.deployedTroops[i].onFire = 0
```
- Fixed code:
```lua
player.deployedTroops[i].onFire = 0
if(player.deployedTroops[i].faction == "allied" and hasAward(player.deployedTroops[i], "Bacon Strips") == false) then
  giveAward(player.deployedTroops[i], "Bacon Strips", 12)
  buffer(player.deployedTroops[i], "bacon")
end
```
- Where: `includes/ai.lua`, line 1297, in `infantryUpdate`
- Problem code:
```lua
buffer (player.deployedTroops[i], "baconBuff")
```
- Fixed code:
```lua
buffer (player.deployedTroops[i], "bacon")
```
- Where: `includes/ai.lua`, new code above line 6041
- Problem code: missing
- Fixed code:
```lua
--the medal gives him one try for each fire
if(soldier.onFire <= 0) then
  soldier.baconTried = nil
elseif(not soldier.baconTried and soldier.faction == "allied" and hasAward(soldier, "Bacon Strips")) then
  soldier.baconTried = true
  if(randNbr(100) <= 50) then
    soldier.onFire = 0
    soldier.state = "pinned"
    soldier.pinned = 1
    soldier.targetx = soldier.x
    soldier.targety = soldier.y
    local clone_sfx1 = steamSound:clone()
    clone_sfx1:setVolume(stepScale(soldier))
    clone_sfx1:play()
  end
end
```
- Why it's a bug: `baconBuff` doesn't exist, it's `bacon`. Nothing uses the 50% from the medal's text.

## Men between two fires turn back and forth and get nowhere
- Where: `includes/infantryHazards.lua`, line 4
- Problem code:
```lua
local wireRolls = setmetatable({}, {__mode="k"})
```
- Fixed code:
```lua
local wireRolls = setmetatable({}, {__mode="k"})
local detours = setmetatable({}, {__mode="k"})
local ways = setmetatable({}, {__mode="k"})
```
- Where: `includes/infantryHazards.lua`, line 76, in `escape`
- Problem code:
```lua
local bx, by, best
```
- Fixed code:
```lua
local bx, by
local best = math.huge
for i=1,fires do
  local b = blocks[i]
  best = min(best, sqrt((x-b.x)^2+(y-b.y)^2)-b.radius)
end
```
- Where: `includes/infantryHazards.lua`, line 86, in `escape`
- Problem code:
```lua
if not best or room > best then bx, by, best = cx, cy, room end
```
- Fixed code:
```lua
if room > best then bx, by, best = cx, cy, room end
```
- Where: `includes/infantryHazards.lua`, line 185, in `Hazards.steer`
- Problem code:
```lua
      local ex, ey = escape(x,y,left,right)
      if ex and length < 10 then s.targetx, s.targety = ex, ey end
      return ex, ey
    end
  end
  if length < 10 then return end
```
- Fixed code:
```lua
      -- Go all the way to the place he chose before he looks for a new one.
      local way = ways[s]
      local gone = way and (x-way.x)^2+(y-way.y)^2
      if not gone or gone < 4 or gone > 676 then
        local ex, ey = escape(x,y,left,right)
        way = ex and {x=ex, y=ey}
        ways[s] = way
      end
      if not way then return false end
      if length < 10 then s.targetx, s.targety = way.x, way.y end
      return way.x, way.y
    end
  end
  ways[s] = nil
  if length < 10 then return end
  -- Keep the corner until he is there, it is blocked or his order changes.
  local kept = detours[s]
  if kept then
    if kept.tx == tx and kept.ty == ty and (x-kept.x)^2+(y-kept.y)^2 > 144 and not obstacle(x,y,kept.x,kept.y,1,fires) then
      return kept.x, kept.y
    end
    detours[s] = nil
  end
```
- Where: `includes/infantryHazards.lua`, line 225, in `Hazards.steer`
- Problem code:
```lua
        return bypass(block,x,y,tx,ty,count,left,right)
      end
    end
    return bx,by
```
- Fixed code:
```lua
        bx,by = bypass(block,x,y,tx,ty,count,left,right)
      end
    end
    if bx then detours[s] = {x=bx, y=by, tx=tx, ty=ty} end
    return bx,by
```
- Why it's a bug: The way around the fire is worked out again every frame.

## Soldiers away from the screen fall again and again on a slope
- Where: `includes/ai.lua`, line 1239, in `infantryUpdate`
- Problem code:
```lua
if audible then
```
- Fixed code:
```lua
if not wire then walker.stepTimer = (randNbr(30)+15)/50 end
if audible then
```
- Where: `includes/ai.lua`, line 1502, in `infantryUpdate`
- Problem code:
```lua
if not wire then walker.stepTimer = (randNbr(30)+15)/50 end
```
- Fixed code: remove these lines
- Why it's a bug: `stepTimer` is only set near the screen. Away from it they roll for a fall every frame.
