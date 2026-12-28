# Weapons

## TNT and satchel charges leave a crater that gives no cover
- Where: `includes/urb_engine.lua`, line 10506, in `createExplosion`
- Problem code:
```lua
createCrater(player.explosions[#player.explosions], 10)
```
- Fixed code:
```lua
player.deco[#player.deco+1] = {name="deepCrater", x=x, y=y, size=12, imunity=1, cheeseID=randNbr(9999999999), rotation=math.rad(randNbr(360))}
player.groundType[#player.groundType+1] = {name="dirt", incline=0, x=x, y=y, radius=50, width=0, length=0, offSet=0,
  noisy="yes", noiseRange=300, slowy="no", parts="no", smoke="no", water="no", cover=44, midpoint=0,
  cheeseID=player.deco[#player.deco].cheeseID}
```
- Why it's a bug: It makes a flat crater. B-17 bombs make a deep one with cover.

## Explosives leave every second tree and rock standing
- Where: `includes/particlesSystem.lua`, line 7044, in `destruction`
- Problem code:
```lua
for ii, datTreeTho in ipairs(player.forest) do
```
- Fixed code:
```lua
for ii = #player.forest, 1, -1 do
  local datTreeTho = player.forest[ii]
```
- Where: `includes/urb_engine.lua`, line 10509, in `createExplosion`
- Problem code:
```lua
for ii, rock in ipairs(player.rocks) do
```
- Fixed code:
```lua
for ii = #player.rocks, 1, -1 do
  local rock = player.rocks[ii]
```
- Why it's a bug: Removing items inside `ipairs` skips the next one.

## Flamethrower men spray at enemies the flame can't reach
- Where: `includes/ai.lua`, line 6987, in `soldierAI`
- Problem code:
```lua
if targetNotInPinCover and ((soldier.flamer > 0 and distanceCheck2(soldier, target) < 350) or soldier.flamer == 0) then
```
- Fixed code:
```lua
if targetNotInPinCover and ((soldier.flamer > 0 and distanceCheck2(soldier, target) < 300) or soldier.flamer == 0) then
```
- Where: `includes/ai.lua`, line 7144, in `soldierAI`
- Problem code:
```lua
if(distanceCheck2(soldier, player.deployedTroops[convertedId(soldier.targetPointer)]) < 400) then
```
- Fixed code:
```lua
if(distanceCheck2(soldier, player.deployedTroops[convertedId(soldier.targetPointer)]) < 300) then
```
- Why it's a bug: The flame reaches 300, but they use 350 and 400.

## Flamethrowers and vehicle sights miss enemies straight below them
- Where: `includes/urb_engine.lua`, lines 20534, 20606, 20624 and 20645
- Problem code:
```lua
if(math.abs(curBear - bearToEnemy) < fov) then
```
- Fixed code:
```lua
if(math.abs((curBear - bearToEnemy + 180) % 360 - 180) < fov) then
```
- Why it's a bug: 358 and 2 degrees count as 356 apart.

## Looted incendiary rounds do nothing in the Campaign
- Where: `includes/urb_engine.lua`, line 20946, in `soldierHit`
- Problem code:
```lua
if(randNbr(100) < player.deployedTroops[idz].incineration or (player.gameType == 1 and (player.deployedTroops[idz].incendiary == 1 or player.deployedTroops[idz].ammoType == 9) and randNbr(100) < 5)) then
```
- Fixed code:
```lua
if(randNbr(100) < player.deployedTroops[idz].incineration or ((player.gameType == 1 and player.deployedTroops[idz].incendiary == 1 or player.deployedTroops[idz].ammoType == 9) and randNbr(100) < 5)) then
```
- Why it's a bug: The Classic check also covers `ammoType == 9`, which is the looted ammo.

## Bounced grenades spin faster the higher your frame rate is
- Where: `includes/particlesSystem.lua`, line 6938, in `updateParticle`
- Problem code:
```lua
ticle.rotationz = ticle.rotationz + math.rad(ticle.bounceAngle)
```
- Fixed code:
```lua
ticle.rotationz = ticle.rotationz + math.rad(ticle.bounceAngle * 60 * dt)
```
- Why it's a bug: The turn isn't multiplied by `dt`.

## Luftwaffe soldiers never carry a Fliegerfaust
- Where: `includes/ai.lua`, line 2320, in `luftefy`
- Problem code:
```lua
dude.name = "Luftwaffe Soldier"
```
- Fixed code:
```lua
dude.name = "Luftwaffe Soldier"
if(randNbr(100) > player.bcModAxisNoGear and randNbr(100) < 5) then
  dude.fliegerfaust = 1
end
```
- Where: `includes/ai.lua`, line 2188, in `createLuft`
- Problem code:
```lua
player.deployedTroops[i].name = "Luftwaffe Soldier"
```
- Fixed code:
```lua
player.deployedTroops[i].name = "Luftwaffe Soldier"
if(randNbr(100) > player.bcModAxisNoGear and randNbr(100) < 5) then
  player.deployedTroops[i].fliegerfaust = 1
end
```
- Where: `includes/ai.lua`, line 3269, in `spawnAxisTroops`
- Problem code:
```lua
if(randNbr(100) < 5 and player.deployedTroops[#player.deployedTroops].tag == "luft") then
  player.deployedTroops[#player.deployedTroops].fliegerfaust = 1
end
```
- Fixed code: remove these lines
- Why it's a bug: The tag `luft` is only set later, so this check is never true.

## A German who fires a Panzerfaust is not spotted
- Where: `includes/ai.lua`, new code above line 645
- Problem code: missing
- Fixed code:
```lua
if(player.deployedTroops[i].faction == "axis") then
  player.deployedTroops[i].flagged = 15
end
```
- Why it's a bug: Flamethrowers and extinguishers reveal a German, this doesn't. Might be intended.

## Promoting a man with his anti-tank rifle set up can lose his own gun
- Where: `includes/urb_engine.lua`, line 2517, in `specClick`
- Problem code:
```lua
tempTag = player.deployedTroops[convertedId(specID)].weapon.tag
```
- Fixed code:
```lua
tempTag = player.deployedTroops[convertedId(specID)].weapon.tag
weaponCreator(player.deployedTroops[convertedId(specID)].weapon, player.deployedTroops[convertedId(specID)].primarySwap)
```
- Why it's a bug: `weapon.tag` is still the anti-tank rifle when it's saved as his own gun.

## A gun bought for a man with his anti-tank rifle set up is lost when he moves
- Where: `includes/urb_engine.lua`, line 3374, in `troopClick`
- Problem code:
```lua
if(playSound >= 1) then
```
- Fixed code:
```lua
if(playSound >= 1) then
  if(player.deployedTroops[convertedId(idz)].primarySwap ~= "") then
    player.deployedTroops[convertedId(idz)].primarySwap = ""
    player.deployedTroops[convertedId(idz)].state = "idle"
  end
```
- Where: `includes/urb_engine.lua`, line 2972, in `troopClick`
- Problem code:
```lua
weaponCreator(player.deployedTroops[convertedId(idz)].weapon, "m1")
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(idz)].primarySwap ~= "") then
  player.deployedTroops[convertedId(idz)].primarySwap = ""
  player.deployedTroops[convertedId(idz)].state = "idle"
end
weaponCreator(player.deployedTroops[convertedId(idz)].weapon, "m1")
```
- Where: `includes/urb_engine.lua`, line 2480, in `weaponSelectButton`
- Problem code:
```lua
if(player.deployedTroops[convertedId(specID)].primarySwap ~= "") then
  player.deployedTroops[convertedId(specID)].primarySwap = player.deployedTroops[convertedId(specID)].weapon.tag
end
```
- Fixed code:
```lua
player.deployedTroops[convertedId(specID)].primarySwap = ""
```
- Why it's a bug: `primarySwap` still holds the old gun.

## A weapon upgrade is lost when Scrounger ends
- Where: `includes/urb_engine.lua`, line 2484, in `weaponSelectButton`
- Problem code:
```lua
player.deployedTroops[convertedId(specID)].weaponUpgrade = player.deployedTroops[convertedId(specID)].weaponUpgrade + 1
```
- Fixed code:
```lua
player.deployedTroops[convertedId(specID)].weaponUpgrade = player.deployedTroops[convertedId(specID)].weaponUpgrade + 1
player.deployedTroops[convertedId(specID)].scrounging = 0
player.deployedTroops[convertedId(specID)].preScroungeGun = ""
```
- Why it's a bug: He gets back the gun from before Scrounger.

## Picking up an item with an anti-tank rifle set up gives you two rifles
- Where: `includes/mnb2.lua`, line 4568, in `dropExtraLoot`
- Problem code:
```lua
function dropExtraLoot(lootname, dude)
```
- Fixed code:
```lua
function dropExtraLoot(lootname, dude)
  if(dude.primarySwap ~= "") then
    weaponCreator(dude.weapon, dude.primarySwap)
    dude.primarySwap = ""
    dude.state = "idle"
  end
```
- Why it's a bug: The rifle is dropped, but it also stays in his hands.

## An anti-tank rifle set up during a burst fires at once, without aiming
- Where: `main.lua`, lines 7575 and 7586, in `love.mousereleased`
- Problem code:
```lua
player.deployedTroops[ii].primarySwap = player.deployedTroops[ii].weapon.tag
```
- Fixed code:
```lua
player.deployedTroops[ii].aim = 0
player.deployedTroops[ii].targetPointer = 0
player.deployedTroops[ii].currentROF = 0
player.deployedTroops[ii].actionTimer = 1
player.deployedTroops[ii].primarySwap = player.deployedTroops[ii].weapon.tag
```
- Why it's a bug: The aim and burst of his own gun are kept.

## Men in Classic fire rifle grenades from a Sten or a Vickers
- Where: `includes/ai.lua`, line 7526, in `combatDecision`
- Problem code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.rgTimer <= 0 and dude.rg > 0 and randNbr(100) < (30+dude.xp/10)and distanceCheck2(dude, target) <1200) then
```
- Fixed code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.rgTimer <= 0 and dude.rg > 0 and dude.weapon.rgCapable == 1 and randNbr(100) < (30+dude.xp/10)and distanceCheck2(dude, target) <1200) then
```
- Why it's a bug: `rgCapable` is checked against vehicles, but not against infantry.

## Grenades thrown from a workshop or a Tobruk hit its own wall
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function startsInsideWalls(dude)
  if(insideBunker(dude) or insideBunker2(dude.x, dude.y) or coveredBuilding(dude)) then
    return true
  end
  local ground = player.groundType[getCoverPointer(dude)]
  -- 62 is the tobruk
  return ground ~= nil and ground.name == "concrete" and ground.cover == 62
end
```
- Where: `includes/urb_engine.lua`, lines 12463, 12503, 12557, 12608, 12647, 12682, 12719, 12755, 12786, 12831, 12871, 12911, 12951, 12991 and 13035
- Problem code:
```lua
if(insideBunker(player.deployedTroops[dude]) or coveredBuilding(player.deployedTroops[dude])) then
```
- Fixed code:
```lua
if(startsInsideWalls(player.deployedTroops[dude])) then
```
- Where: `includes/urb_engine.lua`, lines 19758, 19789 and 19831
- Problem code:
```lua
if(insideBunker(dude) or coveredBuilding(dude)) then
```
- Fixed code:
```lua
if(startsInsideWalls(dude)) then
```
- Why it's a bug: The check for who is inside misses the workshop and the Tobruk.

## A jammed gun is still jammed in the next mission
- Where: `includes/bcChecks.lua`, line 588, in `menu_goButton`
- Problem code:
```lua
player.deployedTroops[i].weapon.ammo = player.deployedTroops[i].weapon.maxAmmo
```
- Fixed code:
```lua
player.deployedTroops[i].weapon.ammo = player.deployedTroops[i].weapon.maxAmmo
player.deployedTroops[i].weapon.jammed = 0
```
- Why it's a bug: The gun is loaded before a mission, but the jam isn't cleared.

## Guns that are not Garands ping and throw out a Garand clip
- Where: `includes/urb_engine.lua`, line 9217, in `weaponFiring`
- Problem code:
```lua
if(player.deployedTroops[idz].weapon.maxAmmo == 8 and player.deployedTroops[idz].weapon.ammo == 0) then
```
- Fixed code:
```lua
local gunTag = player.deployedTroops[idz].weapon.tag
if((gunTag == "m1" or gunTag == "matchGarand" or gunTag == "scopedGarand") and player.deployedTroops[idz].weapon.ammo == 0) then
```
- Where: `includes/ai.lua`, line 5629, in `weaponFiring2`
- Problem code:
```lua
if(player.deployedTroops[idz].weapon.maxAmmo == 8 and player.deployedTroops[idz].weapon.ammo == 0) then
```
- Fixed code:
```lua
local gunTag = player.deployedTroops[idz].weapon.tag
if((gunTag == "m1" or gunTag == "matchGarand" or gunTag == "scopedGarand") and player.deployedTroops[idz].weapon.ammo == 0) then
```
- Why it's a bug: Every gun with 8 rounds counts as a Garand.

## Magnum and armor piercing shots far away are as loud as those close by
- Where: `includes/urb_engine.lua`, line 9258, in `weaponFiring`
- Problem code:
```lua
--ap_sfx:setVolume(gunScale(player.deployedTroops[idz]))
ap_sfx:play()
```
- Fixed code:
```lua
ap_sfx:setVolume(stepScale(player.deployedTroops[idz]))
ap_sfx:play()
```
- Where: `includes/urb_engine.lua`, line 9263, in `weaponFiring`
- Problem code:
```lua
--ap_sfx:setVolume(gunScale(player.deployedTroops[idz]))
magnum_sfx:play()
```
- Fixed code:
```lua
magnum_sfx:setVolume(stepScale(player.deployedTroops[idz]))
magnum_sfx:play()
```
- Why it's a bug: The volume lines are commented out.

## A man fires the Leuchtpistole without turning to his target first
- Where: `main.lua`, line 7531, in `love.mousereleased`
- Problem code:
```lua
player.deployedTroops[ii].flareType = 2
```
- Fixed code:
```lua
player.deployedTroops[ii].flareType = 2
player.deployedTroops[ii].rotation = math.atan2(player.deployedTroops[ii].y - player.deployedTroops[ii].fragy, player.deployedTroops[ii].x - player.deployedTroops[ii].fragx) + 1.5708
```
- Why it's a bug: He only turns when the shot leaves the barrel.

## Flames keep coming out of the rifle after the flamethrower is used up
- Where: `includes/urb_engine.lua`, line 27048, in `buffUpdate`
- Problem code:
```lua
player.deployedTroops[i].flamer = flamer
```
- Fixed code:
```lua
player.deployedTroops[i].flamer = flamer
if(flamer <= 0) then
  player.deployedTroops[i].flaming = 0
end
```
- Why it's a bug: `flaming` isn't cleared when the flamethrower ends.

## AP rounds bought in Classic do nothing
- Where: `includes/urb_engine.lua`, line 11386, in `savedByCover`
- Problem code:
```lua
if(shooter.ammoType == 11) then
```
- Fixed code:
```lua
if(shooter.ammoType == 11 or shooter.ap == 1) then
```
- Where: `includes/urb_engine.lua`, line 11431, in `savedByCover`
- Problem code:
```lua
if(randNbr(100) < (player.groundType[u].cover - shooter.penetration) and shooter.spec ~= "sniper") then
```
- Fixed code:
```lua
if(randNbr(100) < (player.groundType[u].cover - (shooter.penetration+ammoBonus)) and shooter.spec ~= "sniper") then
```
- Where: `includes/urb_engine.lua`, line 11461, in `savedByCover`
- Problem code:
```lua
if(randNbr(100) < player.groundType[u].cover - shooter.penetration) then
```
- Fixed code:
```lua
if(randNbr(100) < player.groundType[u].cover - (shooter.penetration+ammoBonus)) then
```
- Why it's a bug: Nothing reads `ap`. `ammoBonus` is also only used for round cover.

## Match grade ammo takes away 5% range instead of adding it
- Where: `includes/urb_engine.lua`, line 9286, in `weaponFiring`
- Problem code:
```lua
tempShotDistance = shotDistance * 1.05
```
- Fixed code:
```lua
tempShotDistance = shotDistance * 0.95
```
- Why it's a bug: A smaller distance means more range. The text says +5%.

## A near miss from an anti-tank rifle doesn't scare anybody
- Where: `includes/urb_engine.lua`, line 46992, in `smallArmMiss`
- Problem code:
```lua
moraleHit(player.deployedTroops[tgt], 1)
```
- Fixed code:
```lua
moraleHit(target, 1)
```
- Why it's a bug: There is no `tgt` here. The man is `target`.

## A mortarman next to a friend does nothing at all
- Where: `includes/ai.lua`, line 88, in `canDeployMortar`
- Problem code:
```lua
and not underTree(gun) and not underTent(gun)
```
- Fixed code:
```lua
and not underTree(gun) and not underTent(gun) and checkObstruction(gun) <= 0
```
- Why it's a bug: He can't set up the mortar next to somebody, but only checks that after giving up his rifle.

## Incendiary rounds that miss never start a fire
- Where: `includes/urb_engine.lua`, new code above line 47072
- Problem code: missing
- Fixed code:
```lua
if(randNbr(100) <= shooter.incineration or ((shooter.incendiary > 0 or shooter.ammoType == 9) and randNbr(100) <= 5)) then
  createFire(player.deco[#player.deco].x, player.deco[#player.deco].y, 1)
end
```
- Why it's a bug: The Classic text says they can, but no code does it. Might be intended.

## A bazooka man does nothing because of a vehicle he can't see yet
- Where: `includes/urb_engine.lua`, line 17813, in `zookerAlert`
- Problem code:
```lua
if(player.deployedVehicles[i].faction ~= dude.faction and player.deployedVehicles[i].health > 0 and distanceCheck2(dude, player.deployedVehicles[i]) < 1200 and player.deployedVehicles[i].id ~= dude.id) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].faction ~= dude.faction and player.deployedVehicles[i].health > 0 and distanceCheck2(dude, player.deployedVehicles[i]) < math.min(1200, dude.detectRange) and player.deployedVehicles[i].id ~= dude.id) then
```
- Why it's a bug: He looks for vehicles within 1200, but only sees about 1000.

## Bazooka men don't use their rifle while they wait for the next rocket
- Where: `includes/urb_engine.lua`, line 17811, in `zookerAlert`
- Problem code:
```lua
if(dude.bazooka > 0 and dude.zookTimer <= 0) then
```
- Fixed code:
```lua
if(dude.bazooka > 0 and dude.zookTimer <= 0 and zookSpam <= 0) then
```
- Where: `includes/ai.lua`, line 4881, in `infantryVsVehicle`
- Problem code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.bazooka > 0 and dude.zookTimer <= 0 and distanceCheck2(dude, player.deployedVehicles[tgt]) < 1200) then
  if(zookSpam <= 0) then
   --floatyText(dude, " zooking VEHICLE cause zook spam is at "..zookSpam)
    local temp = distanceCheck2(dude, player.deployedVehicles[tgt])/10
    zooking(dude, player.deployedVehicles[tgt].x, player.deployedVehicles[tgt].y)
    zookSpam = zookSpam + 10
  else
   -- floatyText(dude, "not zooking cause zook spam is at "..zookSpam)
  end
```
- Fixed code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.bazooka > 0 and dude.zookTimer <= 0 and zookSpam <= 0 and distanceCheck2(dude, player.deployedVehicles[tgt]) < 1200) then
  zooking(dude, player.deployedVehicles[tgt].x, player.deployedVehicles[tgt].y)
  zookSpam = zookSpam + 10
```
- Where: `includes/ai.lua`, line 7553, in `combatDecision`
- Problem code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.bazooka > 0 and dude.zookTimer <= 0 and randNbr(100) < (30+dude.xp/4) and distanceCheck2(dude, target) < 1200) then
  if(zookSpam <= 0) then
   -- floatyText(dude, " zooking VEHICLE cause zook spam is at "..zookSpam)
    zooking(dude,target.x, target.y)
    dude.actionTimer = 3
    zookSpam = zookSpam + 10
  else
    --floatyText(dude, "not zooking cause zook spam is at "..zookSpam)
  end
```
- Fixed code:
```lua
elseif(player.gameType == 1  and dude.faction == "allied" and dude.bazooka > 0 and dude.zookTimer <= 0 and zookSpam <= 0 and randNbr(100) < (30+dude.xp/4) and distanceCheck2(dude, target) < 1200) then
  zooking(dude,target.x, target.y)
  dude.actionTimer = 3
  zookSpam = zookSpam + 10
```
- Why it's a bug: He picks the bazooka without checking `zookSpam`, so he can't fire. Might be intended.

## The Scoped Garand is a bolt action
- Where: `includes/weapons.lua`, line 89
- Problem code:
```lua
action = "bolt", ammo = 8, maxAmmo = 8, range = 500,
```
- Fixed code:
```lua
action = "semi", ammo = 8, maxAmmo = 8, range = 500,
```
- Where: `includes/ai.lua`, line 6441, in `soldierAI`
- Problem code:
```lua
if (soldier.weapon.action == "bolt" and soldier.weapon.tag ~= "shotgun") or soldier.weapon.tag == "scopedG43" then
```
- Fixed code:
```lua
if (soldier.weapon.action == "bolt" and soldier.weapon.tag ~= "shotgun") or soldier.weapon.tag == "scopedG43" or soldier.weapon.tag == "scopedGarand" then
```
- Where: `includes/urb_engine.lua`, line 9292, in `weaponFiring`
- Problem code:
```lua
and (player.deployedTroops[idz].weapon.action == "bolt" or player.deployedTroops[idz].weapon.tag == "scopedG43") then
```
- Fixed code:
```lua
and (player.deployedTroops[idz].weapon.action == "bolt" or player.deployedTroops[idz].weapon.tag == "scopedG43" or player.deployedTroops[idz].weapon.tag == "scopedGarand") then
```
- Why it's a bug: Its text says it's an M1 Garand with a scope, which is semi-automatic. Might be intended.

## A man with a flamethrower reloads his rifle while the enemy stands in front of him
- Where: `includes/ai.lua`, line 6798, in `soldierAI`
- Problem code:
```lua
if(soldier.weapon.jammed == 1 and enemyCqc(soldier) <= 0) then
...
elseif(soldier.weapon.ammo <= 0 and enemyCqc(soldier) <= 0) then
```
- Fixed code:
```lua
local useFlames = soldier.flamer > 0 and enemyAround(soldier) > 0
if(soldier.weapon.jammed == 1 and enemyCqc(soldier) <= 0 and not useFlames) then
...
elseif(soldier.weapon.ammo <= 0 and enemyCqc(soldier) <= 0 and not useFlames) then
```
- Why it's a bug: Reloading and jams are checked before the flamethrower. Might be intended.

## Snipers don't shoot at far away guns and vehicles, even when they are spotted
- Where: `includes/ai.lua`, line 7183, in `soldierAI`
- Problem code:
```lua
if distance < vehicleRange and distance < soldier.targetDistance then
```
- Fixed code:
```lua
if (distance < vehicleRange or (soldier.faction == "allied" and soldier.spec == "sniper" and candidate.flagged > 0)) and distance < soldier.targetDistance then
```
- Why it's a bug: The search stops at normal range, but snipers can fire at any spotted target. Might be intended.

## Germans fire Panzerfausts at depots and HQ tents they can't see
- Where: `includes/ai.lua`, line 8554, in `palisadeDetect`
- Problem code:
```lua
if(randNbr(100) < 10 and distanceCheck2(soldier, site) < range) then
```
- Fixed code:
```lua
if(randNbr(100) < 10 and distanceCheck2(soldier, site) < range and los(soldier.x, site.x, soldier.y, site.y)) then
```
- Why it's a bug: Only the distance is checked, not the line of sight. Might be intended.

## German mortars fire at vehicles from inside tents and under trees
- Where: `includes/ai.lua`, line 4948, in `infantryVsVehicle`
- Problem code:
```lua
elseif( dude.faction == "axis" and dude.mortar > 0  and  distanceCheck2(dude, player.deployedVehicles[tgt]) > 400 and (insideBuilding(dude) == false and  insideBunker(dude) == false) ) then
```
- Fixed code:
```lua
elseif( dude.faction == "axis" and dude.mortar > 0  and  distanceCheck2(dude, player.deployedVehicles[tgt]) > 400 and (insideBuilding(dude) == false and  insideBunker(dude) == false and underCamNet(dude) == false and underTree(dude) == false and underTent(dude) == false) ) then
```
- Why it's a bug: Tents, trees and camo nets are only checked against soldiers.

## A machine gunner's burst jumps to dead men and men he can't see
- Where: `includes/urb_engine.lua`, line 9101, in `weaponFiring`
- Problem code:
```lua
--if(coneOfVision(player.deployedTroops[idz], player.deployedTroops[convertedId(tempTarget)], 70)) then
  player.deployedTroops[idz].targetPointer = tempTarget
--end
```
- Fixed code:
```lua
local seen = player.deployedTroops[convertedId(tempTarget)]
if(seen ~= nil and seen.health > 0 and los2(player.deployedTroops[idz], seen)) then
  player.deployedTroops[idz].targetPointer = tempTarget
end
```
- Why it's a bug: It never checks if the man is still alive and in sight.

## The gun of a new specialty is lost when Scrounger ends
- Where: `includes/urb_engine.lua`, new code above line 2559
- Problem code: missing
- Fixed code:
```lua
if(spec ~= "medic" and spec ~= "comms" and spec ~= "officer") then
  player.deployedTroops[convertedId(specID)].scrounging = 0
  player.deployedTroops[convertedId(specID)].preScroungeGun = ""
end
```
- Why it's a bug: He gets back the gun from before Scrounger.

## A satchel charge doesn't hurt a pinned man right next to it
- Where: `includes/urb_engine.lua`, new code above line 45296
- Problem code: missing
- Fixed code:
```lua
if(explo.tag == "tntExplosion" and distanceCheck2(dude, explo) < explo.blastRadius/2) then
  return false
end
```
- Why it's a bug: Cover saves him from every blast, even at his feet. Might be intended.
