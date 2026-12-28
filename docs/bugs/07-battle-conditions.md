# Battle conditions

## The number of extra Pak 36s is never cleared
- Where: `includes/bcChecks.lua`, line 1106, in `affectMap`
- Problem code:
```lua
player.bcModPak40  = 0
```
- Fixed code:
```lua
player.bcModPak36  = 0
```
- Why it's a bug: It clears `bcModPak40` instead.

## Motorized Infantry and Stray Cat bring no vehicle on D-Day
- Where: `includes/bcChecks.lua`, line 444, in `menu_goButton`
- Problem code:
```lua
player.delayedAction = {}
```
- Fixed code:
```lua
for i=#player.delayedAction, 1, -1 do
  local action = player.delayedAction[i].action
  if(action ~= "spawnStuart" and action ~= "spawnJeep") then
    table.remove(player.delayedAction, i)
  end
end
```
- Why it's a bug: The start of the battle empties `delayedAction`.

## H-Hour never brings its German and Allied vehicle
- Where: `includes/bcChecks.lua`, line 341, in `menu_goButton`
- Problem code:
```lua
spawnAssaultArmor()
```
- Fixed code: remove these lines
- Where: `includes/bcChecks.lua`, line 358, in `menu_goButton`
- Problem code:
```lua
affectMap()
```
- Fixed code:
```lua
affectMap()
if(player.gainz > 1) then
  spawnAssaultArmor()
end
```
- Why it's a bug: They are spawned before the condition is on and before the map is cleared.

## Standardization lets soldiers keep the MG15 and the MP41
- Where: `includes/urb_engine.lua`, line 42489, in `nonStandard`
- Problem code:
```lua
local germGuns = {"k98", "scopedK98", "g43", "scopedG43", "mg42", "mg34", "mp40", "g33", "stg44", "fg42", "ppsh41", "m38", "svt40", "vg15", "irstg44", "g98", "zb26"}
```
- Fixed code:
```lua
local germGuns = {"k98", "scopedK98", "g43", "scopedG43", "mg42", "mg34", "mp40", "g33", "stg44", "fg42", "ppsh41", "m38", "svt40", "vg15", "irstg44", "g98", "zb26", "mg15", "mp41"}
```
- Why it's a bug: They are missing from the list.

## Butter Bar has no lieutenant after flanking, and the mission gives 0 XP
- Where: `includes/urb_engine.lua`, line 6786, in `buttonUpdate`
- Problem code:
```lua
soldierBcResetAll()
player.flanking = 0
```
- Fixed code:
```lua
soldierBcResetAll()
player.flanking = 0
if(player.bcModEscort > 0) then
  createLT(600, 300)
end
```
- Why it's a bug: The start after flanking counts as a second try, and he only comes on the first.

## The Voluntold card says 1 XP, but the soldier gets 1 to 5
- Where: `includes/localisation.lua`, line 1538
- Problem code:
```lua
conditionText_38 = "One of your soldiers was 'employed' during their off time. As such, they are not happy about it despite the gained experience. One soldier has a -5% to max morale and +1 XP."
```
- Fixed code:
```lua
conditionText_38 = "One of your soldiers was 'employed' during their off time. As such, they are not happy about it despite the gained experience. One soldier has a -5% to max morale and +1 to 5 XP."
```
- Why it's a bug: The code gives `randNbr(5)`. Might be intended.

## Tactical Advantage applies the new conditions twice
- Where: `includes/urb_engine.lua`, line 9030, in `reRollBcButton`
- Problem code:
```lua
setNewBc()
```
- Fixed code:
```lua
setNewBc()
if(player.ui_mapReset == 1) then
  return
end
```
- Where: `includes/bcChecks.lua`, line 1700, in `bcReset`
- Problem code:
```lua
player.endline = 12600
```
- Fixed code:
```lua
player.endLine = 12600
```
- Why it's a bug: The button applies them, then the start of the battle does it again. `endline` is also a typo.

## Flanking away from K Rations or Warm Meal changes the squad's health for good
- Where: `includes/bcChecks.lua`, line 1706, in `soldierBcReset`
- Problem code:
```lua
soldier.maxHealth = soldier.maxHealth - player.bcModAlliesMaxHealth
```
- Fixed code:
```lua
soldier.maxHealth = soldier.maxHealth - (soldier.bcHealthMaxAffected or 0)
```
- Where: `includes/bcChecks.lua`, line 1720, in `soldierBcResetAll`
- Problem code:
```lua
soldier.maxHealth = soldier.maxHealth - player.bcModAlliesMaxHealth
```
- Fixed code:
```lua
soldier.maxHealth = soldier.maxHealth - (soldier.bcHealthMaxAffected or 0)
```
- Why it's a bug: `bcModAlliesMaxHealth` already belongs to the new conditions.

## Tactical Advantage still works after the first retreat
- Where: `includes/urb_engine.lua`, line 9009, in `briefingReroll`
- Problem code:
```lua
return skill,id~=10 or (player.ui_tries<=1 and player.ui_gameStarted==0)
```
- Fixed code:
```lua
return skill,id~=10 or (player.ui_tries<=0 and player.ui_gameStarted==0)
```
- Where: `includes/campaignBriefing.lua`, line 190, in `reroll`
- Problem code:
```lua
local locked=id==10 and (player.ui_tries>1 or player.ui_gameStarted~=0)
```
- Fixed code:
```lua
local locked=id==10 and (player.ui_tries>0 or player.ui_gameStarted~=0)
```
- Why it's a bug: `ui_tries` is already 1 during the first attempt.

## Rear Echelon removes no Germans
- Where: `includes/bcChecks.lua`, line 311, in `affectBc`
- Problem code:
```lua
player.bcModRearGear = player.gainz - player.dayz
```
- Fixed code:
```lua
player.bcModRearGear = player.dayz - player.gainz
```
- Why it's a bug: The subtraction is the wrong way around, so the number is negative.

## In a counterattack your own mortar men shell your own line
- Where: `includes/urb_engine.lua`, line 28312, in `mobilityCheck`
- Problem code:
```lua
if(dude.mortar > 0) then
```
- Fixed code:
```lua
if(dude.faction == "axis" and dude.mortar > 0) then
```
- Why it's a bug: It never checks which side the man is on.

## Pinch Maneuver removes nearly all fortifications instead of ten
- Where: `includes/bcChecks.lua`, lines 1569 and 1582, in `bcDeleteFortifications`
- Problem code:
```lua
tdb = tbd - 1
```
- Fixed code:
```lua
tbd = tbd - 1
```
- Why it's a bug: `tdb` is a typo for `tbd`.

## Day of Defeat doesn't lower German morale
- Where: `includes/bcChecks.lua`, line 724, in `menu_goButton`
- Problem code:
```lua
player.deployedTroops[i].morale = player.deployedTroops[i].morale + player.bcModAlliesMoraleBuff
```
- Fixed code:
```lua
player.deployedTroops[i].morale = player.deployedTroops[i].morale + player.bcModAxisMoraleBuff
```
- Why it's a bug: It adds the Allied number instead of the Axis one.

## Hidden battle conditions change Classic battles
- Where: `includes/bcChecks.lua`, new code above line 13
- Problem code: missing
- Fixed code:
```lua
if(player.gameType == 1) then
  return false
end
```
- Why it's a bug: Classic also has three saved conditions, and some of them still work.

## Air Superiority doesn't stop German strafes in a counterattack
- Where: `includes/urb_engine.lua`, line 28381, in `mobilityCheck`
- Problem code:
```lua
if(randNbr(100) > player.bcModAlliesNoAir)then
```
- Fixed code:
```lua
if(randNbr(100) > player.bcModAxisNoAir)then
```
- Why it's a bug: It's a German plane, but it uses the Allied chance.

## A retreat after a successful Link Up still costs days
- Where: `includes/urb_engine.lua`, line 6752, in `buttonUpdate`
- Problem code:
```lua
if(player.bcModLink > 0) then
```
- Fixed code:
```lua
if(player.bcModLink > 0 and player.bcModLinked <= 0) then
```
- Why it's a bug: It never checks `bcModLinked`. Might be intended.

## Jägers from the last campaign come out of the sea on D-Day
- Where: `includes/bcChecks.lua`, new code above line 895
- Problem code: missing
- Fixed code:
```lua
if(player.gainz == 1) then
  player.jagers = 0
end
```
- Why it's a bug: `jagers` isn't cleared when a war ends.

## Every retry under Maverick adds three more planes
- Where: `includes/bcChecks.lua`, line 482, in `menu_goButton`
- Problem code:
```lua
if(player.bcModMaverick > 0) then
  player.freePlane = player.freePlane + 3
end
```
- Fixed code:
```lua
if(player.bcModMaverick == 1) then
  player.freePlane = player.freePlane + 3
  player.bcModMaverick = 2
end
```
- Why it's a bug: They are added at every start of the same map. Might be intended.

## Under Earned Trust one casualty can wipe out the squad's morale
- Where: `includes/urb_engine.lua`, new code above line 40289
- Problem code: missing
- Fixed code:
```lua
if(player.bcModTeamCap > 0) then
  hit = hit*2
end
```
- Where: `includes/urb_engine.lua`, line 40294, in `demoralizeTroops`
- Problem code:
```lua
if(player.bcModTeamCap > 0) then
  hit = hit*2
end
```
- Fixed code: remove these lines
- Why it's a bug: `hit` is doubled again for every man in the loop.

## Rain puts out fires inside houses
- Where: `includes/urb_engine.lua`, line 27118, in `fireUpdate`
- Problem code:
```lua
if inWater(firez) or (player.bcModRain == 1 and randNbr(100) < 5 and firez.size < 3) then
```
- Fixed code:
```lua
if inWater(firez) or (player.bcModRain == 1 and randNbr(100) < 5 and firez.size < 3 and not underRoof(firez.x, firez.y)) then
```
- Why it's a bug: It never checks for a roof.

## With The Crucible, Tiger Hunt has no Tiger
- Where: `includes/bcChecks.lua`, line 2397, in `spawnTigerFightTiger`
- Problem code:
```lua
spawnTiger()
```
- Fixed code:
```lua
spawnTiger()
player.deployedVehicles[#player.deployedVehicles].tigerHunt = 1
```
- Where: `includes/urb_engine.lua`, line 39573, in `clearEnemyNPCs`
- Problem code:
```lua
if(player.deployedVehicles[i].faction ~= "allied" or player.deployedVehicles[i].playerControlled ~= 1) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].tigerHunt ~= 1 and (player.deployedVehicles[i].faction ~= "allied" or player.deployedVehicles[i].playerControlled ~= 1)) then
```
- Why it's a bug: The Crucible clears the enemies after the Tiger is placed. Might be intended.

## The Crucible leaves some German vehicles on the map
- Where: `includes/urb_engine.lua`, line 39571, in `clearEnemyNPCs`
- Problem code:
```lua
for i=1, #player.deployedVehicles, 1 do
```
- Fixed code:
```lua
for i=#player.deployedVehicles, 1, -1 do
```
- Why it's a bug: Removing items while counting up skips the next one.

## K Rations and Warm Meal don't work for men who arrive during a mission
- Where: `includes/ai.lua`, new code above line 5779
- Problem code: missing
- Fixed code:
```lua
if(player.gameType == 0 and not player.mazocore and player.bcModAlliesMaxHealth ~= 0 and soldier.faction == "allied" and soldier.playerControlled == 1 and soldier.health > 0 and soldier.bcHealthMaxAffected == 0) then
  soldier.maxHealth = soldier.maxHealth + player.bcModAlliesMaxHealth
  soldier.bcHealthMaxAffected = player.bcModAlliesMaxHealth
  soldier.health = math.min(soldier.maxHealth, soldier.health + math.max(0, player.bcModAlliesMaxHealth))
end
```
- Why it's a bug: Only the men there at the start are changed.

## Hail Mary and Tactical Opportunity place the Germans as on a normal map
- Where: `includes/urb_engine.lua`, lines 39376 and 39591
- Problem code:
```lua
if(player.gainz == 1) then
  spawnAxisTroops(randNbr(9800)+3000, randNbr(720), "")
else
  spawnAxisTroops(randNbr(10800)+2000, randNbr(720), "")
end
```
- Fixed code:
```lua
if(player.gainz == 1) then
  spawnAxisTroops(randNbr(9800 + 126*player.bcModfieldIncrease)+3000, randNbr(720), "")
else
  spawnAxisTroops(randNbr(10800 + 126*player.bcModfieldIncrease)+2000, randNbr(720), "")
end
```
- Where: `includes/bcChecks.lua`, line 476, in `menu_goButton`
- Problem code:
```lua
createLuft(2800 + randNbr(10000), randNbr(720), 6+randNbr(6))
```
- Fixed code:
```lua
createLuft(2800 + randNbr(10000 + 126*player.bcModfieldIncrease), randNbr(720), 6+randNbr(6))
```
- Where: `includes/bcChecks.lua`, line 630, in `menu_goButton`
- Problem code:
```lua
createVolksSturm(2800 + randNbr(10000), randNbr(720), 6+randNbr(10))
...
createVolksGrenadier(2800 + randNbr(10000), randNbr(720), 3+randNbr(6))
...
createSS(2800 + randNbr(10000), randNbr(720), 6+randNbr(6))
...
createLuft(2800 + randNbr(10000), randNbr(720), 6+randNbr(6))
...
createFJs(2800 + randNbr(10000), randNbr(720), 6+randNbr(6))
```
- Fixed code:
```lua
createVolksSturm(2800 + randNbr(10000 + 126*player.bcModfieldIncrease), randNbr(720), 6+randNbr(10))
...
createVolksGrenadier(2800 + randNbr(10000 + 126*player.bcModfieldIncrease), randNbr(720), 3+randNbr(6))
...
createSS(2800 + randNbr(10000 + 126*player.bcModfieldIncrease), randNbr(720), 6+randNbr(6))
...
createLuft(2800 + randNbr(10000 + 126*player.bcModfieldIncrease), randNbr(720), 6+randNbr(6))
...
createFJs(2800 + randNbr(10000 + 126*player.bcModfieldIncrease), randNbr(720), 6+randNbr(6))
```
- Why it's a bug: The numbers only fit the normal map length.

## A save can start on the landing craft long after D-Day
- Where: `includes/urb_engine.lua`, new code above line 38973
- Problem code: missing
- Fixed code:
```lua
if(player.gainz > 1) then
  player.landed = 1
end
```
- Why it's a bug: `landed` is still 0 in some saves.

## In Mazocore, allies from battle conditions fight alone far ahead and die
- Where: `includes/mazocoreConditions.lua`, line 81, in `C.decorate`
- Problem code:
```lua
local firstTroop,firstLoot=#p.deployedTroops+1,#p.lootables+1
```
- Fixed code:
```lua
local firstTroop,firstLoot,firstVehicle=#p.deployedTroops+1,#p.lootables+1,#p.deployedVehicles+1
```
- Where: `includes/mazocoreConditions.lua`, new code above line 155
- Problem code: missing
- Fixed code:
```lua
-- these come with the squad instead, see C.arrivals and C.linkArrives
if sector>1 then
  for i=#p.deployedTroops,firstTroop,-1 do
    local s=p.deployedTroops[i]
    if s.faction=='allied' and s.playerControlled~=1 and s.bridgeSoldier~=1 then table.remove(p.deployedTroops,i) end
  end
  for i=#p.deployedVehicles,firstVehicle,-1 do
    local v=p.deployedVehicles[i]
    if v.faction=='allied' and v.tag~='deuce' then table.remove(p.deployedVehicles,i) end
  end
end
```
- Where: `includes/mazocoreConditions.lua`, new code above line 226
- Problem code: missing
- Fixed code:
```lua
local function squadFront(p)
  local front,y=0,360
  for _,s in ipairs(p.deployedTroops) do
    if s.playerControlled==1 and s.faction=='allied' and s.dead~=1 and s.health>0 and s.x>front then front,y=s.x,s.y end
  end
  return front,y
end
function C.arrivals(p,q)
  local x=math.max((p.mazocore.floor or 0)+20,squadFront(p)-700)
  local function join(fn,y)
    local n=#p.deployedTroops;fn(x,y,'')
    local s=p.deployedTroops[n+1];if s then s.state='idle';s.pinned=0 end
  end
  local function drive(fn,y)
    local v=vehicle(p,fn,x,y);if v then v.streamEntered=true end
    return v
  end
  if q.bcModStuart>0 then drive(spawnStuart,250) end
  if q.bcModJeep>0 then drive(spawnJeep,450) end
  if C.has(q.bc,57) then
    for i=1,6 do join(createPara,150+i*70) end
    local armor={spawnSherman,spawnM10,spawnStuart,spawnGreyHound,spawnPriest}
    local v=drive(armor[randNbr(5)],100);if v then v.operationalTimer=999 end
  end
  if C.has(q.bc,58) then
    for i=1,2 do local v=drive(spawnHowitzer,120+i*200);if v then v.operationalTimer=999 end end
  end
  if C.has(q.bc,61) then join(createSupplyGuy,300) end
  if C.has(q.bc,63) then join(createLT,300) end
end
function C.linkArrives(p,s)
  if s.linkCame==s.sector or not C.has(s.ids,66) or (p.mazocore.distance or 0)-(s.sector-1)*C.sectorLength<6000 then return end
  s.linkCame=s.sector
  local front,y=squadFront(p)
  for i=1,6 do
    createGrunt(math.max((p.mazocore.floor or 0)+20,front-150-i*5),y<360 and 10 or 710,'')
    local d=p.deployedTroops[#p.deployedTroops];d.mazocoreWaiting=true;d.mazocoreLinkSector=s.sector
  end
end
```
- Where: `includes/mazocoreConditions.lua`, new code above line 236
- Problem code: missing
- Fixed code:
```lua
if sector>1 then C.arrivals(p,q) end
```
- Where: `includes/mazocoreConditions.lua`, line 269, in `C.update`
- Problem code:
```lua
if p.landed==1 and sector>s.sector then C.enter(p,sector) end
```
- Fixed code:
```lua
if p.landed==1 and sector>s.sector then C.enter(p,sector) end
if p.landed==1 and s.sector>1 then C.linkArrives(p,s) end
```
- Why it's a bug: They are placed up to 4200 pixels ahead, among the Germans. Might be intended.

## Old Maps and New Maps do nothing
- Where: `includes/urb_engine.lua`, new code above line 15494
- Problem code: missing
- Fixed code:
```lua
--old maps give 1.1, new maps 0.9
function alliedSpread()
  return 1 - player.bcModAlliesGrouping/100
end

```
- Where: `includes/urb_engine.lua`, line 15506, in `alliedBomb`
- Problem code:
```lua
player.delayedAction[#player.delayedAction].arg2 = tempx + (100 - randNbr(200))
```
- Fixed code:
```lua
player.delayedAction[#player.delayedAction].arg2 = tempx + (100 - randNbr(200)) * alliedSpread()
```
- Where: `includes/urb_engine.lua`, lines 18589 and 18615
- Problem code:
```lua
blastx = blastx + randNbr(500) - 250
blasty = blasty + randNbr(500) - 250
```
- Fixed code:
```lua
blastx = blastx + (randNbr(500) - 250) * alliedSpread()
blasty = blasty + (randNbr(500) - 250) * alliedSpread()
```
- Where: `includes/urb_engine.lua`, line 18688, in `p38Strike`
- Problem code:
```lua
blasty = blasty + randNbr(200) - 100
```
- Fixed code:
```lua
blasty = blasty + (randNbr(200) - 100) * alliedSpread()
```
- Where: `includes/urb_engine.lua`, line 28561, in `p47Strafing`
- Problem code:
```lua
player.delayedAction[#player.delayedAction].arg2 = x + (randNbr(500)-250)
player.delayedAction[#player.delayedAction].arg3 = y + (randNbr(500)-250)
```
- Fixed code:
```lua
player.delayedAction[#player.delayedAction].arg2 = x + (randNbr(500)-250) * alliedSpread()
player.delayedAction[#player.delayedAction].arg3 = y + (randNbr(500)-250) * alliedSpread()
```
- Why it's a bug: Nothing reads `bcModAlliesGrouping`.

## Secondary Duties and Butter Bar always give 0 XP on D-Day
- Where: `includes/urb_engine.lua`, line 38310, in `postMissionAdmin`
- Problem code:
```lua
else
  player.ui_xpTotal = 0
end
```
- Fixed code:
```lua
elseif(player.gainz > 1) then
  player.ui_xpTotal = 0
end
```
- Where: `includes/urb_engine.lua`, line 38343, in `postMissionAdmin`
- Problem code:
```lua
else
  player.ui_xpTotal = 0
end
```
- Fixed code:
```lua
elseif(player.gainz > 1) then
  player.ui_xpTotal = 0
end
```
- Why it's a bug: The crate and the lieutenant never come on D-Day. Might be intended.

## A condition that changes the Germans' max health would add it again at every retry
- Where: `includes/bcChecks.lua`, line 719, in `menu_goButton`
- Problem code:
```lua
player.deployedTroops[i].bcHealthMaxAffected = player.bcModAlliesMaxHealth
```
- Fixed code:
```lua
player.deployedTroops[i].bcHealthMaxAffected = player.bcModAxisMaxHealth
```
- Why it's a bug: It saves the Allied number. No condition uses it yet.
