# Ribbons and medals

## Germans blown apart by explosions and anti-tank rifles don't count for Urb Anatomy
- Where: `includes/urb_engine.lua`, line 19258, in `gib`
- Problem code:
```lua
if(dude.faction == "axis" and dude.dead ~= 1) then
  player.currentKills = player.currentKills + 1
```
- Fixed code:
```lua
if(dude.faction == "axis") then
  if(dude.dead ~= 1) then
    player.currentKills = player.currentKills + 1
  end
```
- Why it's a bug: `death` runs first, so he is already dead when `gib` counts.

## The magnum rounds from the Armory Mastery ribbon do nothing
- Where: `includes/mnb2.lua`, line 6213, in `mnb2FreeArmoryCheck`
- Problem code:
```lua
dude.magnum = dude.magnum + 1
```
- Fixed code:
```lua
dude.magnum = dude.magnum + 1
dude.ammoType = 10
```
- Why it's a bug: It only sets `magnum`. The damage comes from `ammoType`.

## The Special Operations ribbon can't be earned
- Where: `includes/mnb2.lua`, line 5227, in `mnb2CallReinfButton`
- Problem code:
```lua
elseif(type == "commando") then
```
- Fixed code:
```lua
elseif(type == "commando") then
  player.mnb2SpecDeployedTotal = BattleRecords.addCareer(player, player.mnb2SpecDeployedTotal, 1)
  checkRibCondition(85)
```
- Why it's a bug: Nothing counts `mnb2SpecDeployedTotal`.

## The ribbons for 500 and 1000 weapon upgrades are never given
- Where: `includes/mnb2.lua`, line 6199, in `mnb2ArmoryCheck`
- Problem code:
```lua
checkRibCondition(71)
```
- Fixed code:
```lua
checkRibCondition(71)
checkRibCondition(72)
checkRibCondition(73)
```
- Why it's a bug: Only the first of the three is checked.

## A Campaign reset takes the Discipline, Moongrave and Remembrance ribbons away
- Where: `includes/urb_engine.lua`, line 8893, in `isMNB2Rib`
- Problem code:
```lua
if(nbr == 107) then
```
- Fixed code:
```lua
if(nbr == 107 or nbr == 109 or nbr == 110 or nbr == 111) then
```
- Why it's a bug: They are missing from the list of Classic ribbons.

## D-Day with Honor can't be earned any more once a man of your career has died
- Where: `includes/urb_engine.lua`, line 38395, in `postMissionAdmin`
- Problem code:
```lua
if(player.casualty == 0) then
```
- Fixed code:
```lua
if(player.casualty == player.aureCas) then
```
- Where: `includes/urb_engine.lua`, lines 1567, 1586, 1605 and 38923
- Problem code:
```lua
player.dayz = 1
```
- Fixed code:
```lua
player.dayz = 1
player.aureCas = player.casualty
```
- Why it's a bug: `player.casualty` counts the whole career.

## The Aachen ribbons save days at the wrong chances, and Aachen with Honor does nothing
- Where: `includes/urb_engine.lua`, line 6790, in `buttonUpdate`
- Problem code:
```lua
if(hasRib(54) and randNbr(100)< 5) then player.dayz = player.dayz - 1 end
if(hasRib(55) and randNbr(100)< 10) then player.dayz = player.dayz - 1 end
if(hasRib(56) and randNbr(100)< 20) then player.dayz = player.dayz - 1 end
```
- Fixed code:
```lua
if(hasRib(55) and randNbr(100)< 5) then player.dayz = player.dayz - 1 end
if(hasRib(56) and randNbr(100)< 10) then player.dayz = player.dayz - 1 end
if(hasRib(57) and randNbr(100)< 20) then player.dayz = player.dayz - 1 end
```
- Why it's a bug: The Aachen ribbons are 55, 56 and 57.

## Ardenne with Merit never brings its Sherman
- Where: `includes/bcChecks.lua`, line 448, in `menu_goButton`
- Problem code:
```lua
if(hasRib(91) and randNbr(100)< 20) then spawnSherman() end
```
- Fixed code:
```lua
if(hasRib(92) and randNbr(100)< 20) then spawnSherman() end
```
- Why it's a bug: It's ribbon 92, the code asks for 91.

## The Brest ribbons do nothing, and the Outskirt Brest ribbons give their damage
- Where: `includes/urb_engine.lua`, line 43895, in `brestRibDamage`
- Problem code:
```lua
if(hasRib(46)) then dam = dam* 1.10 end
if(hasRib(47)) then dam = dam * 1.20 end
if(hasRib(48)) then dam = dam * 1.30 end
```
- Fixed code:
```lua
if(hasRib(49)) then dam = dam* 1.10 end
if(hasRib(50)) then dam = dam * 1.20 end
if(hasRib(51)) then dam = dam * 1.30 end
```
- Why it's a bug: The Brest ribbons are 49 to 51.

## The Roer ribbons give morale to the dead German
- Where: `includes/urb_engine.lua`, line 40818, in `death`
- Problem code:
```lua
if(hasRib(94)and randNbr(100) <= 1) then
    clone_sfx7 = ribProc:clone()
    clone_sfx7:play()
    floatyText(dude, ribMoraleTxt)
    dude.morale = dude.maxMorale
end
if(hasRib(95)and randNbr(100) <= 3) then
    clone_sfx7 = ribProc:clone()
    clone_sfx7:play()
    floatyText(dude, ribMoraleTxt)
    dude.morale = dude.maxMorale
end
if(hasRib(96)and randNbr(100) <= 5) then
    clone_sfx7 = ribProc:clone()
    clone_sfx7:play()
    floatyText(dude, ribMoraleTxt)
    dude.morale = dude.maxMorale
end
```
- Fixed code:
```lua
local killer = killerId and player.deployedTroops[convertedId(killerId)]
if(killer and killer.faction == "allied" and killer.health > 0) then
  if(hasRib(94)and randNbr(100) <= 1) then
      clone_sfx7 = ribProc:clone()
      clone_sfx7:play()
      floatyText(killer, ribMoraleTxt)
      killer.morale = killer.maxMorale
  end
  if(hasRib(95)and randNbr(100) <= 3) then
      clone_sfx7 = ribProc:clone()
      clone_sfx7:play()
      floatyText(killer, ribMoraleTxt)
      killer.morale = killer.maxMorale
  end
  if(hasRib(96)and randNbr(100) <= 5) then
      clone_sfx7 = ribProc:clone()
      clone_sfx7:play()
      floatyText(killer, ribMoraleTxt)
      killer.morale = killer.maxMorale
  end
end
```
- Why it's a bug: `dude` is the dead German, not the killer.

## The Assault Ribbon gives no rifle skill to men called with TP
- Where: `includes/mnb2.lua`, new code above line 5300
- Problem code: missing
- Fixed code:
```lua
if(hasRib(66)) then
  player.deployedTroops[#player.deployedTroops].skill = player.deployedTroops[#player.deployedTroops].skill + 3
end
```
- Why it's a bug: The text says all soldiers.

## Some German officers give +0xp when they die
- Where: `includes/urb_engine.lua`, line 40858, in `death`
- Problem code:
```lua
if(dude.germRank < 0) then
```
- Fixed code:
```lua
if(dude.germRank < 1) then
```
- Why it's a bug: The check only fixes ranks below 0, but theirs is 0.

## An officer shot dead in his staff car gives no experience
- Where: `includes/urb_engine.lua`, line 36262, in `vehicleHitBySmallArms`
- Problem code:
```lua
spawnAxisTroops(dedx, dedy, "dead")
player.deployedTroops[#player.deployedTroops].flagged = 5
player.deployedTroops[#player.deployedTroops].health = 0
player.deployedTroops[#player.deployedTroops].dead = 1
player.deployedTroops[#player.deployedTroops].rotation = math.rad(randNbr(360))
--spawn blood on him
for i=1,10 do
  spawnBlood(player.deployedTroops[#player.deployedTroops])
end
--spawn a deco
player.deco[#player.deco+1] = {}
player.deco[#player.deco].name = "officer_dead"
player.deco[#player.deco].x = player.deployedTroops[#player.deployedTroops].x
player.deco[#player.deco].y = player.deployedTroops[#player.deployedTroops].y
player.deco[#player.deco].size = 5.1
player.deco[#player.deco].rotation = player.deployedTroops[#player.deployedTroops].rotation
```
- Fixed code:
```lua
spawnAxisTroops(dedx, dedy, "")
local officer = player.deployedTroops[#player.deployedTroops]
officify(officer)
if(vehicle.sideRoller > 0) then
  officer.germRank = officer.germRank + 2
end
officer.flagged = 5
officer.health = 0
officer.rotation = math.rad(randNbr(360))
--spawn blood on him
for i=1,10 do
  spawnBlood(officer)
end
--this kill was already counted above, and death() counts it again
if(player.gameType == 0) then
  player.kills = player.kills - 1
end
death(officer)
```
- Why it's a bug: He never goes through `death`.

## Officers don't get promoted by Sarge's experience
- Where: `includes/urb_engine.lua`, line 17387, in `sargeBuff`
- Problem code:
```lua
player.deployedTroops[i].xp = player.deployedTroops[i].xp + 1
```
- Fixed code:
```lua
giveXp(player.deployedTroops[i], 1)
```
- Why it's a bug: The point is added directly instead of with `giveXp`.

## The menu shows the badge of rank 12 for every Classic promotion
- Where: `includes/mainMenu.lua`, line 291, in `header`
- Problem code:
```lua
or mnb2RankDisplayNbr~=0 and command_12 or _G['playerRank'..player.lastRankTold]
```
- Fixed code:
```lua
or mnb2RankDisplayNbr~=0 and _G['command_'..mnb2RankDisplayNbr] or _G['playerRank'..player.lastRankTold]
```
- Why it's a bug: It's always `command_12`.

## The Sapper Commendation shows an empty message when it makes a construction free
- Where: `includes/localisation.lua`, line 1596
- Problem code:
```lua
ribProcTxt83 = "Construction is free due to Sapper commendation!!"
```
- Fixed code:
```lua
ribProcTxt84 = "Construction is free due to Sapper commendation!!"
```
- Why it's a bug: It's ribbon 84, so the game asks for `ribProcTxt84`.

## A replacement from the St-Lo ribbon uses up one from the battle condition
- Where: `includes/bcChecks.lua`, line 1501, in `ribReplacement`
- Problem code:
```lua
player.bcModReplacement  = player.bcModReplacement - 1
```
- Fixed code: remove these lines
- Why it's a bug: The line is copied from `bcReplacement`.

## The text of München-Gladbach with Merit asks for the wrong thing
- Where: `includes/localisation.lua`, line 1812
- Problem code:
```lua
ribDesc_101 = "\n on time no casualties, 2% of German weapons will be lootable."
```
- Fixed code:
```lua
ribDesc_101 = "\n ahead of schedule, 2% of German weapons will be lootable."
```
- Why it's a bug: The code gives it for being ahead of schedule with casualties. The text or the code is wrong.

## The Allied strafing plane is not seen when the strafe is far along the map
- Where: `includes/urb_engine.lua`, line 15883, in `alliedStrafe`
- Problem code:
```lua
player.delayedAction[#player.delayedAction].arg1 = nbr - 2000
```
- Fixed code:
```lua
player.delayedAction[#player.delayedAction].arg1 = tempx - 2000
```
- Why it's a bug: `nbr` is the number of explosions by then.

## A Campaign reset takes away your tries at the Airborne Challenge
- Where: `includes/urb_engine.lua`, line 8670, in `op_resetCampaingButton`
- Problem code:
```lua
local wingzz = player.wings
```
- Fixed code:
```lua
local wingzz = player.wings
local preserveParaCredit = player.paraChallengeCredit
```
- Where: `includes/urb_engine.lua`, line 8696, in `op_resetCampaingButton`
- Problem code:
```lua
player.wings = wingzz
```
- Fixed code:
```lua
player.wings = wingzz
player.paraChallengeCredit = preserveParaCredit
```
- Why it's a bug: The reset keeps the wings but not the tries.

## The grades in the reports can turn into nan%
- Where: `includes/drawFiles.lua`, line 2031, in `runTime0`
- Problem code:
```lua
player.squadCountTotal = 0
...
player.squadCountTotal2 = 0
...
player.fireTotal = 0
...
player.tacticTotal = 0
```
- Fixed code:
```lua
player.squadCountTotal = 1
...
player.squadCountTotal2 = 1
...
player.fireTotal = 1
...
player.tacticTotal = 1
```
- Why it's a bug: It divides 0 by 0 when nothing is scored.

## The Field Artillery ribbon counts dead Germans again with every shell
- Where: `includes/urb_engine.lua`, line 45271, in `exploDamageCheck`
- Problem code:
```lua
if(dude.faction == "axis" and explo.tag == "artyExplosion" and player.gameType == 1) then
```
- Fixed code:
```lua
if(aliveBefore and dude.dead == 1 and dude.faction == "axis" and explo.tag == "artyExplosion" and player.gameType == 1) then
```
- Why it's a bug: It counts every body near the shell.

## The ribbons for a sector come one map too early or too late
- Where: `includes/urb_engine.lua`, new code above line 38387
- Problem code: missing
- Fixed code:
```lua
local extraMap = 0
if(player.gainz > 2 and player.ui_tries <= 1) then
  extraMap = 1
end
player.gainz = player.gainz + extraMap
player.dayz = player.dayz + extraMap
```
- Where: `includes/urb_engine.lua`, line 38420, in `postMissionAdmin`
- Problem code:
```lua
elseif(player.gainz >= 4 and player.gainz < 7 and hasRib(33) == false and hasRib(32) == false and hasRib(31) == false) then
```
- Fixed code:
```lua
elseif(player.gainz >= 5 and player.gainz < 7 and hasRib(33) == false and hasRib(32) == false and hasRib(31) == false) then
```
- Where: `includes/urb_engine.lua`, line 38466, in `postMissionAdmin`
- Problem code:
```lua
elseif(player.gainz >= 47 and player.gainz < 50 and hasRib(37) == false and hasRib(38) == false and hasRib(39) == false) then
```
- Fixed code:
```lua
elseif(player.gainz >= 48 and player.gainz < 50 and hasRib(37) == false and hasRib(38) == false and hasRib(39) == false) then
```
- Where: `includes/urb_engine.lua`, line 38703, in `postMissionAdmin`
- Problem code:
```lua
elseif(player.gainz >= 330 and player.gainz < 333 and hasRib(103) == false and hasRib(104) == false and hasRib(105) == false) then
```
- Fixed code:
```lua
elseif(player.gainz >= 300 and player.gainz < 333 and hasRib(103) == false and hasRib(104) == false and hasRib(105) == false) then
```
- Where: `includes/urb_engine.lua`, new code above line 38724
- Problem code: missing
- Fixed code:
```lua
player.gainz = player.gainz - extraMap
player.dayz = player.dayz - extraMap
```
- Why it's a bug: They are checked before the extra map is added, and three of the limits are off.

## The Gallantry ribbon says it gives experience in Trench, but nobody gets any
- Where: `includes/ai.lua`, line 6601, in `soldierAI`
- Problem code:
```lua
if(player.deployedTroops[z].faction == "allied" and player.deployedTroops[z].playerControlled == 1 and player.deployedTroops[u].health > 1) then
```
- Fixed code:
```lua
if(player.deployedTroops[z].faction == "allied" and (player.deployedTroops[z].playerControlled == 1 or player.mnb2SubGame == 8) and player.deployedTroops[u].health > 1) then
```
- Why it's a bug: It only counts `playerControlled` men, and Trench has none. Might be intended.

## You can get the Keener achievement for a lost mission
- Where: `includes/urb_engine.lua`, line 38202, in `postMissionAdmin`
- Problem code:
```lua
steam_keener()
```
- Fixed code:
```lua
if(player.ui_mapReset == 1) then
  steam_keener()
end
```
- Why it's a bug: It never checks if the mission was won. Might be intended.

## The Raider Medal counts night missions you started, not the ones you won
- Where: `includes/bcChecks.lua`, line 594, in `menu_goButton`
- Problem code:
```lua
if(player.bcModNight > 0) then
  player.deployedTroops[i].raider = player.deployedTroops[i].raider + 1
end
```
- Fixed code: remove these lines
- Where: `includes/urb_engine.lua`, line 6630, in `buttonUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].raider >= 3) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].raider >= 3 or (player.deployedTroops[i].raider == 2 and player.bcModNight > 0)) then
```
- Where: `includes/urb_engine.lua`, new code above line 38738
- Problem code: missing
- Fixed code:
```lua
if(player.bcModNight > 0) then
  player.deployedTroops[ii].raider = player.deployedTroops[ii].raider + 1
end
```
- Why it's a bug: It counts at the start of the mission. Might be intended.

## Failing the Airborne Challenge takes your wings away and never gives bronze ones
- Where: `includes/mnb2.lua`, line 1033, in `postMNB2Mission`
- Problem code:
```lua
player.wings = 0
```
- Fixed code:
```lua
player.wings = 1
```
- Why it's a bug: The comment says "give bronze wings", which is 1. Might be intended.

## A saved Airborne Challenge loses its jump and its wings when you go back to it
- Where: `includes/trenchMenu.lua`, line 84, in `enter`
- Problem code:
```lua
for _,key in ipairs(sharedFields) do classic[key]=player[key] end
```
- Fixed code:
```lua
local jumping=classic.ui_gameStarted==1 and classic.mnb2SubGame==7
for _,key in ipairs(sharedFields) do
  if key=='bloop' or not jumping then classic[key]=player[key] end
end
```
- Why it's a bug: Old values from the Campaign overwrite the new ones.

## The Cologne ribbon says it saves the fire extinguisher, but it is gone anyway
- Where: `main.lua`, line 7777, in `love.mousereleased`
- Problem code:
```lua
if(gladbach(player.deployedTroops[ii]) == false) then
  giveExtraLoot(player.deployedTroops[ii])
end
```
- Fixed code:
```lua
if(gladbach(player.deployedTroops[ii]) == false) then
  giveExtraLoot(player.deployedTroops[ii])
else
  player.deployedTroops[ii].extinguisher = 1
end
```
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
- Why it's a bug: `fireExtinguisher` has already taken it.

## The Combat ribbon does nothing
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function combatRibDamage(target)
  if(player.gameType == 0 and target.faction == "axis" and hasRib(1)) then
    return 1
  end
  return 0
end
```
- Where: `includes/urb_engine.lua`, new code above line 43899
- Problem code: missing
- Fixed code:
```lua
dam = dam + combatRibDamage(dude)
```
- Where: `includes/urb_engine.lua`, new code above line 20732
- Problem code: missing
- Fixed code:
```lua
damage = damage + combatRibDamage(player.deployedTroops[tgt])
```
- Where: `includes/urb_engine.lua`, new code above line 16247
- Problem code: missing
- Fixed code:
```lua
damage = damage + combatRibDamage(defender)
```
- Where: `includes/urb_engine.lua`, new code above line 13784
- Problem code: missing
- Fixed code:
```lua
damage = damage + combatRibDamage(player.deployedTroops[tgt])
```
- Where: `includes/urb_engine.lua`, new code above line 37384
- Problem code: missing
- Fixed code:
```lua
dude.health = dude.health - combatRibDamage(dude)
```
- Where: `includes/urb_engine.lua`, new code above line 11017
- Problem code: missing
- Fixed code:
```lua
veh.health = veh.health - combatRibDamage(veh)
```
- Where: `includes/urb_engine.lua`, new code above line 26290
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - combatRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 289
- Problem code: missing
- Fixed code:
```lua
dam = dam + combatRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 472
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - combatRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 478
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - combatRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 485
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - combatRibDamage(target)
```
- Why it's a bug: No attack asks for ribbon 1. The text says +1 damage.

## The Veteran ribbon does nothing
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function veteranRibDamage(target)
  if(player.gameType == 0 and target.faction == "axis" and hasRib(2)) then
    return randNbr(10)
  end
  return 0
end
```
- Where: `includes/urb_engine.lua`, new code above line 43899
- Problem code: missing
- Fixed code:
```lua
dam = dam + veteranRibDamage(dude)
```
- Where: `includes/urb_engine.lua`, new code above line 20732
- Problem code: missing
- Fixed code:
```lua
damage = damage + veteranRibDamage(player.deployedTroops[tgt])
```
- Where: `includes/urb_engine.lua`, new code above line 16247
- Problem code: missing
- Fixed code:
```lua
damage = damage + veteranRibDamage(defender)
```
- Where: `includes/urb_engine.lua`, new code above line 13784
- Problem code: missing
- Fixed code:
```lua
damage = damage + veteranRibDamage(player.deployedTroops[tgt])
```
- Where: `includes/urb_engine.lua`, new code above line 37384
- Problem code: missing
- Fixed code:
```lua
dude.health = dude.health - veteranRibDamage(dude)
```
- Where: `includes/urb_engine.lua`, new code above line 11017
- Problem code: missing
- Fixed code:
```lua
veh.health = veh.health - veteranRibDamage(veh)
```
- Where: `includes/urb_engine.lua`, new code above line 26290
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - veteranRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 289
- Problem code: missing
- Fixed code:
```lua
dam = dam + veteranRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 472
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - veteranRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 478
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - veteranRibDamage(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 485
- Problem code: missing
- Fixed code:
```lua
target.health = target.health - veteranRibDamage(target)
```
- Why it's a bug: No attack asks for ribbon 2. The text says up to +10 damage.

## The Kyoto ribbon does nothing
- Where: `includes/particlesSystem.lua`, new code above line 7097
- Problem code: missing
- Fixed code:
```lua
if(player.gameType == 0 and hasRib(3) and randNbr(100) <= 1) then
  local clone_sfx7 = ribProc:clone()
  clone_sfx7:play()
  floatyText(datTreeTho, ribProcTxt3)
  createLoot(datTreeTho.x, datTreeTho.y)
end
```
- Where: `includes/localisation.lua`, new code above line 1583
- Problem code: missing
- Fixed code:
```lua
ribProcTxt3 = "Kyoto ribbon loot drop!!"
```
- Why it's a bug: No tree asks for ribbon 3. The text says 1% for an item.

## The Urb Anatomy ribbon does nothing
- Where: `includes/ai.lua`, new code above line 6560
- Problem code: missing
- Fixed code:
```lua
if(soldier.faction == "allied" and hasRib(4)) then
  healing = healing * 1.05
end
```
- Why it's a bug: The medics never ask for ribbon 4. The text says 5% faster.

## The Victory ribbon does nothing
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function victoryRibTimer(timer)
  if(hasRib(18) and randNbr(100) <= 5 * math.max(1, player.diff)) then
    local clone_sfx4 = ribProc:clone()
    clone_sfx4:play()
    anounceStuff(ribProcTxt18)
    return 120
  end
  return timer
end
```
- Where: `includes/localisation.lua`, new code above line 1583
- Problem code: missing
- Fixed code:
```lua
ribProcTxt18 = "Command ability ready in 2 min due to Victory Ribbon!!"
```
- Where: `includes/urb_engine.lua`, lines 272, 328, 346, 399, 456, 492, 529, 665, 770, 835, 868, 947, 999, 1053, 1081, 1113, 1159, 1185 and 1210
- Problem code:
```lua
player.skill[nbr].timer = 1800
```
- Fixed code:
```lua
player.skill[nbr].timer = victoryRibTimer(1800)
```
- Where: `includes/urb_engine.lua`, line 632, in `performPlayerSkill11`
- Problem code:
```lua
player.skill[nbr].timer = 1800 - ((player.skill[nbr].rarity - 1)*60)
```
- Fixed code:
```lua
player.skill[nbr].timer = victoryRibTimer(1800 - ((player.skill[nbr].rarity - 1)*60))
```
- Where: `includes/urb_engine.lua`, line 747, in `performPlayerSkill16`
- Problem code:
```lua
player.skill[playerSkillNbr].timer = 1800 - (60*player.skill[playerSkillNbr].rarity-1)
```
- Fixed code:
```lua
player.skill[playerSkillNbr].timer = victoryRibTimer(1800 - (60*player.skill[playerSkillNbr].rarity-1))
```
- Where: `includes/urb_engine.lua`, line 2812, in `troopClick`
- Problem code:
```lua
player.skill[playerSkillNbr].timer = 1800 - (60*player.skill[playerSkillNbr].rarity)
```
- Fixed code:
```lua
player.skill[playerSkillNbr].timer = victoryRibTimer(1800 - (60*player.skill[playerSkillNbr].rarity))
```
- Where: `includes/urb_engine.lua`, lines 2990, 3663, 3836 and 41040
- Problem code:
```lua
player.skill[playerSkillNbr].timer = 1800
```
- Fixed code:
```lua
player.skill[playerSkillNbr].timer = victoryRibTimer(1800)
```
- Where: `main.lua`, lines 4947, 4964, 4978, 4993, 5010, 5995 and 6223, in `love.mousereleased`
- Problem code:
```lua
player.skill[playerSkillNbr].timer = 1800
```
- Fixed code:
```lua
player.skill[playerSkillNbr].timer = victoryRibTimer(1800)
```
- Where: `includes/urb_engine.lua`, new code above line 9022
- Problem code: missing
- Fixed code:
```lua
if(cooldown == 1800) then
  cooldown = victoryRibTimer(cooldown)
end
```
- Why it's a bug: No ability asks for ribbon 18. The text says 5% for 2 minutes.

## The Ranger Grave ribbon can't be earned and does nothing
- Where: `includes/bcChecks.lua`, new code above line 2222
- Problem code: missing
- Fixed code:
```lua
elseif(ribNbr == 19) then
  if(player.scrapeDug >= 250) then
    player.ribs[#player.ribs+1] = 19
    ribbonGiven = 19
  end
```
- Where: `main.lua`, line 7725, in `love.mousereleased`
- Problem code:
```lua
player.scrapeDug = player.scrapeDug + 1
if(gladbach(player.deployedTroops[ii]) == false) then
```
- Fixed code:
```lua
player.scrapeDug = player.scrapeDug + 1
if(player.gameType == 1) then
  checkRibCondition(19)
end
if((trench or rangerGraveShovel(digger) == false) and gladbach(player.deployedTroops[ii]) == false) then
```
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function rangerGraveShovel(dude)
  if(player.gameType == 1 and hasRib(19) and randNbr(100) <= 10) then
    local clone_sfx4 = ribProc:clone()
    clone_sfx4:play()
    floatyText(dude, ribProcTxt19)
    return true
  end
  return false
end
```
- Where: `includes/localisation.lua`, new code above line 1583
- Problem code: missing
- Fixed code:
```lua
ribProcTxt19 = "The shovel is still good due to Ranger Grave ribbon!!"
```
- Where: `includes/urb_engine.lua`, line 8890, in `isMNB2Rib`
- Problem code:
```lua
if(nbr == 106) then
```
- Fixed code:
```lua
if(nbr == 19 or nbr == 106) then
```
- Why it's a bug: Nothing reads `scrapeDug` or asks for ribbon 19.

## The ShellShock ribbon does nothing
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function shellShockRounds(rounds)
  if(player.gameType == 1 and hasRib(70)) then
    return rounds - 1
  end
  return rounds
end
```
- Where: `includes/urb_engine.lua`, line 18891, in `germanArtyPrefire`
- Problem code:
```lua
local salvo = 5
```
- Fixed code:
```lua
local salvo = shellShockRounds(5)
```
- Where: `includes/ai.lua`, line 3334, in `spawnAxisTroops`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].mortar = 3 + randNbr(7)
```
- Fixed code:
```lua
player.deployedTroops[#player.deployedTroops].mortar = shellShockRounds(3 + randNbr(7))
```
- Where: `includes/trenchFeatures.lua`, line 64, in `Features.restoreEnemy`
- Problem code:
```lua
soldier.spec='mortarMan';soldier.mortar=3+randNbr(7)
```
- Fixed code:
```lua
soldier.spec='mortarMan';soldier.mortar=shellShockRounds(3+randNbr(7))
```
- Where: `includes/trenchDeck.lua`, line 179, in `deployTeam`
- Problem code:
```lua
elseif role=='mortarMan' then soldier.mortar=3
```
- Fixed code:
```lua
elseif role=='mortarMan' then soldier.mortar=shellShockRounds(3)
```
- Why it's a bug: Nothing asks for ribbon 70. The text says one round less.

## A man brought back with a med kit doesn't get the Purple Heart
- Where: `includes/urb_engine.lua`, line 3728, in `troopClick`
- Problem code:
```lua
if patient.health > patient.maxHealth then patient.health = patient.maxHealth end
```
- Fixed code:
```lua
if patient.health > patient.maxHealth then patient.health = patient.maxHealth end
if(before <= 10 and patient.health > 10 and hasAward(patient, "Purple Heart") == false) then
  giveAward(patient, "Purple Heart", 3)
  patient.maxHealth = patient.maxHealth + 5
end
```
- Why it's a bug: Only the medic's treatment gives it.
