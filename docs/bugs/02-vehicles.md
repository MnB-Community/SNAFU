# Vehicles

## The Sdkfz 222 never fires its gun
- Where: `includes/urb_engine.lua`, line 32263, in `spawnSdkfz222`
- Problem code:
```lua
player.deployedVehicles[#player.deployedVehicles].coax = 0
```
- Fixed code:
```lua
player.deployedVehicles[#player.deployedVehicles].coax = 1
```
- Why it's a bug: The gun only fires while `coax` is 1. It was 1 in 0.5.3b.

## Turrets never fire their main gun at a vehicle to their right
- Where: `includes/urb_engine.lua`, line 36404, in `vehicleVsVehicle`
- Problem code:
```lua
if(math.abs(math.deg(veh.turretTargetAngle) - math.deg(veh.turretCurrentAngle)) < 1 ) then
```
- Fixed code:
```lua
if(math.abs(math.deg(angleDiff(veh.turretTargetAngle, veh.turretCurrentAngle))) < 1 ) then
```
- Why it's a bug: One angle goes from -180 to 180, the other from 0 to 360, so they never match on the right side.

## Main guns rarely fire at a vehicle that drives across
- Where: `includes/ai.lua`, line 3497, in `vehicleUpdate`
- Problem code:
```lua
player.deployedVehicles[i].reloadTimer = player.deployedVehicles[i].reloadTimer - dt
```
- Fixed code:
```lua
player.deployedVehicles[i].reloadTimer = player.deployedVehicles[i].reloadTimer - dt
followTarget(player.deployedVehicles[i], dt)
```
- Where: `includes/ai.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
--keeps a main gun on the vehicle it was last aimed at
function followTarget(veh, dt)
  if(veh.cannonAmmo <= 0 or veh.tag == "m20" or veh.maxRockets > 0 or veh.stunned > 0 or veh.noFireTimer > 0 or veh.hidden == 1) then return end
  if(veh.gunner <= 0 and (veh.driver <= 0 or (veh.turret == 1 and veh.tag ~= "m10"))) then return end
  local target = player.deployedVehicles[convertedId2(veh.targetPointer)]
  if(target == nil or target.dead ~= 0 or target.health <= 0) then return end
  local angle = normalizeAngle(math.atan2(veh.y - target.y, veh.x - target.x) + 1.5)
  if(veh.turret == 1) then
    veh.turretTargetAngle = angle
  elseif(veh.bodyGun == 1) then
    local diff = shortestAngleDiff(veh.rotation, angle)
    if(veh.moving == 0 and math.abs(diff) < math.rad(5)) then
      --small turns at once, or the track sound starts and stops each time
      local step = veh.pivotSpeed * dt
      veh.rotation = normalizeAngle(veh.rotation + math.max(-step, math.min(step, diff)))
      veh.intendedRotation = veh.rotation
    else
      veh.intendedRotation = angle
    end
  end
end
```
- Why it's a bug: The gun is aimed every second or two and checked in the same moment. The target has moved by then. Might be intended.

## The Flak 30 never fires
- Where: `includes/ai.lua`, line 3492, in `vehicleUpdate`
- Problem code:
```lua
if(player.deployedVehicles[i].tag == "bike" or player.deployedVehicles[i].tag == "sdkfz2" or player.deployedVehicles[i].tag == "benz" or player.deployedVehicles[i].tag == "sdkfz2Boxed" or player.deployedVehicles[i].tag == "horseCart" or player.deployedVehicles[i].tag == "pak36" or player.deployedVehicles[i].tag == "pak36b" or player.deployedVehicles[i].tag == "priest") then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].tag == "bike" or player.deployedVehicles[i].tag == "sdkfz2" or player.deployedVehicles[i].tag == "benz" or player.deployedVehicles[i].tag == "sdkfz2Boxed" or player.deployedVehicles[i].tag == "horseCart" or player.deployedVehicles[i].tag == "pak36" or player.deployedVehicles[i].tag == "pak36b" or player.deployedVehicles[i].tag == "priest" or player.deployedVehicles[i].tag == "flak30") then
```
- Why it's a bug: It's missing from this list of guns that turn with their mount.

## The gunner of a Pak 38, howitzer, M5 or rocket launcher doesn't turn with his gun
- Where: `includes/ai.lua`, line 3492, in `vehicleUpdate`
- Problem code:
```lua
if(player.deployedVehicles[i].tag == "bike" or player.deployedVehicles[i].tag == "sdkfz2" or player.deployedVehicles[i].tag == "benz" or player.deployedVehicles[i].tag == "sdkfz2Boxed" or player.deployedVehicles[i].tag == "horseCart" or player.deployedVehicles[i].tag == "pak36" or player.deployedVehicles[i].tag == "pak36b" or player.deployedVehicles[i].tag == "priest") then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].tag == "bike" or player.deployedVehicles[i].tag == "sdkfz2" or player.deployedVehicles[i].tag == "benz" or player.deployedVehicles[i].tag == "sdkfz2Boxed" or player.deployedVehicles[i].tag == "horseCart" or player.deployedVehicles[i].tag == "pak36" or player.deployedVehicles[i].tag == "pak36b" or player.deployedVehicles[i].tag == "priest" or player.deployedVehicles[i].tag == "pak38" or player.deployedVehicles[i].tag == "germHowitzer" or player.deployedVehicles[i].tag == "howitzer" or player.deployedVehicles[i].tag == "m5" or player.deployedVehicles[i].tag == "nebel" or player.deployedVehicles[i].tag == "landMattress") then
```
- Why it's a bug: They are missing from this list.

## Crewmen of a destroyed vehicle walk in from far off the map
- Where: `includes/urb_engine.lua`, line 11057, in `createExplosion`
- Problem code:
```lua
if(veh.armor == 1) then
```
- Fixed code:
```lua
if(veh.armor == 1 and veh.dead == 0) then
```
- Why it's a bug: The vehicle has already been moved to 10000, 10000.

## One crewman boards a vehicle and other vehicles say they are crewed too
- Where: `includes/ai.lua`, line 1874, in `infantryUpdate`
- Problem code:
```lua
local crewed = 0
--chek all vehicles
for k, ride in ipairs(player.deployedVehicles) do
```
- Fixed code:
```lua
--chek all vehicles
for k, ride in ipairs(player.deployedVehicles) do
  local crewed = 0
```
- Why it's a bug: `crewed` is never reset between vehicles.

## A man who boards a vehicle can set off every ambush on the map
- Where: `includes/ai.lua`, line 1959, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i].confused <= 0 or randNbr(100) <= (player.deployedTroops[i].xp/2) + 25 ) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].dead == 0 and (player.deployedTroops[i].confused <= 0 or randNbr(100) <= (player.deployedTroops[i].xp/2) + 25)) then
```
- Why it's a bug: He is moved to x 10000 and acts once more from there, past every ambush.

## Partisan Sabotage doesn't stop all motorcycle, Goliath and Panzer attacks
- Where: `includes/mnb2.lua`, lines 816, 819 and 822, in `spawnMNB2Wave`
- Problem code:
```lua
if(randNbr(15000) < player.currentWave or randNbr(15000) < player.logicalWaveCounter and player.noEnemyTanks <= 0) then
```
- Fixed code:
```lua
if((randNbr(15000) < player.currentWave or randNbr(15000) < player.logicalWaveCounter) and player.noEnemyTanks <= 0) then
```
- Why it's a bug: Missing brackets. `noEnemyTanks` only counts for the second roll.

## The Crucible removes your own Stuart, jeep or supply truck
- Where: `includes/urb_engine.lua`, line 39573, in `clearEnemyNPCs`
- Problem code:
```lua
if(player.deployedVehicles[i].faction ~= "allied" or player.deployedVehicles[i].playerControlled ~= 1) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].faction ~= "allied") then
```
- Why it's a bug: It removes every Allied vehicle that isn't `playerControlled`, which is all of them in the Campaign.

## Tigers and Churchills deflect hits from behind
- Where: `includes/urb_engine.lua`, line 43589, in `shooterBehind`
- Problem code:
```lua
local vehRot
if(shooter ~= nil and veh ~= nil) then
  if(type(shooter) ~= "number") then
    --print("shooter is "..shooter.name)
    vehRot = math.deg(veh.rotation)
    shotRot = math.deg(shooter.rotation)
    if(vehRot >  360) then
      vehRot = vehRot -360
    end
    if(math.abs(vehRot - shotRot) < 90) then
      print("BEHIND TARGET")
      return true
    end
  else
    print("ERROR: SHOOTER BEHIND GOT A NUMBER FOR SHOOTER")
  end
```
- Fixed code:
```lua
if(shooter ~= nil and veh ~= nil) then
  local shotRot = shooter
  if(type(shooter) ~= "number") then
    shotRot = shooter.rotation
  end
  if(math.abs(shortestAngleDiff(veh.rotation, shotRot)) < math.rad(90)) then
    print("BEHIND TARGET")
    return true
  end
```
- Why it's a bug: The function gets the direction of the shot as a number, but only handles a shooter.

## Killed Allied passengers and crews turn into dead Germans and count as your kills
- Where: `includes/urb_engine.lua`, line 36350, in `vehicleHitBySmallArms`
- Problem code:
```lua
spawnAxisTroops(dedx, dedy, "dead")
--spawn some blood
spawnBlood(player.deployedTroops[#player.deployedTroops])
player.kills = player.kills + 1
```
- Fixed code:
```lua
if(vehicle.faction == "axis") then
  spawnAxisTroops(dedx, dedy, "dead")
  --spawn some blood
  spawnBlood(player.deployedTroops[#player.deployedTroops])
  player.kills = player.kills + 1
else
  player.deco[#player.deco+1] = {name="allied_dead", x=dedx, y=dedy, size=5.1, rotation=math.rad(randNbr(360))}
end
```
- Where: `includes/urb_engine.lua`, line 11171, in `createExplosion`
- Problem code:
```lua
spawnAxisTroops(dedx, dedy, "dead")
--spawn some blood
spawnBlood(player.deployedTroops[#player.deployedTroops])
player.kills = player.kills + 1
```
- Fixed code:
```lua
if(veh.faction == "axis") then
  spawnAxisTroops(dedx, dedy, "dead")
  --spawn some blood
  spawnBlood(player.deployedTroops[#player.deployedTroops])
  player.kills = player.kills + 1
else
  player.deco[#player.deco+1] = {name="allied_dead", x=dedx, y=dedy, size=5.1, rotation=math.rad(randNbr(360))}
end
```
- Where: `includes/urb_engine.lua`, lines 37453 and 37463, in `airBurst`
- Problem code:
```lua
spawnAxisTroops(dedx, dedy, "dead")
player.kills = player.kills + 1
```
- Fixed code:
```lua
if(veh.faction == "axis") then
  spawnAxisTroops(dedx, dedy, "dead")
  player.kills = player.kills + 1
else
  player.deco[#player.deco+1] = {name="allied_dead", x=dedx, y=dedy, size=5.1, rotation=math.rad(randNbr(360))}
end
```
- Why it's a bug: The side of the vehicle is never checked.

## A horse cart or gun that can no longer move doesn't tell you
- Where: `includes/vehicleEngine.lua`, line 68, in `mobilityHit`
- Problem code:
```lua
if(target.speed > 0 or target.pivotSpeed > 0) then
```
- Fixed code:
```lua
if(target.speed > 0 or target.pivotSpeed > 0) then
  killed = 1
```
- Why it's a bug: The message only comes when wheels or tracks fly off, and these have none.

## Calling an ambulance announces an M10
- Where: `includes/urb_engine.lua`, line 834, in `performPlayerSkill21`
- Problem code:
```lua
anounceStuff(m10Txt)
```
- Fixed code:
```lua
anounceStuff("Ambulance requested!!")
```
- Why it's a bug: It uses the M10's text.

## A Greyhound or M20 with only a gunner is silent and ignores group orders
- Where: `includes/localisation.lua`, line 252
- Problem code:
```lua
gunnerSwitchTxt = "M20 crew has manned the fifty!"
```
- Fixed code:
```lua
driverGunTxt = "Driver has manned the gun!!"
```
- Where: `includes/ai.lua`, line 4259, in `vehicleUpdate`
- Problem code:
```lua
floatyText(player.deployedVehicles[i], gunnerSwitchTxt)
```
- Fixed code:
```lua
floatyText(player.deployedVehicles[i], driverGunTxt)
```
- Where: `includes/urb_engine.lua`, line 20275, in `vehicleSound`
- Problem code:
```lua
if pause ~= 1 and dude.dead == 0 and (dude.driver > 0 or dude.tag == "puma") then
```
- Fixed code:
```lua
if pause ~= 1 and dude.dead == 0 and (dude.driver > 0 or (dude.gunner > 0 and (dude.tag == "puma" or dude.tag == "greyHound" or dude.tag == "m20" or dude.tag == "m10" or dude.tag == "flakPanzer" or dude.tag == "sdkfz222"))) then
```
- Where: `main.lua`, line 7026, in `love.mousereleased`
- Problem code:
```lua
if(player.deployedVehicles[ii].driver > 0 or (player.deployedVehicles[ii].driver + player.deployedVehicles[ii].gunner > 0 and player.deployedVehicles[ii].tag == "m5")) then
```
- Fixed code:
```lua
if(player.deployedVehicles[ii].driver > 0 or (player.deployedVehicles[ii].gunner > 0 and (player.deployedVehicles[ii].tag == "m5" or player.deployedVehicles[ii].tag == "m10" or player.deployedVehicles[ii].tag == "m20" or player.deployedVehicles[ii].tag == "greyHound"))) then
```
- Why it's a bug: They can drive with only a gunner, but these checks want a driver. `gunnerSwitchTxt` is also set twice.

## German vehicles on a road slide sideways off the map when their crew is shot
- Where: `includes/ai.lua`, lines 4420, 4595 and 4667, in `vehicleUpdate`
- Problem code:
```lua
player.deployedVehicles[i].targetx = 14000
```
- Fixed code:
```lua
if(player.deployedVehicles[i].sideRoller == 0) then
  player.deployedVehicles[i].targetx = 14000
end
```
- Why it's a bug: They are sent to the right even while driving up or down a road.

## Passengers of an Opel never take the wheel when the driver is shot
- Where: `includes/urb_engine.lua`, line 36176, in `vehicleHitBySmallArms`
- Problem code:
```lua
if(vehicle.tag == "clownCar") then
```
- Fixed code:
```lua
if(vehicle.tag == "clownCar" or vehicle.tag == "opel") then
```
- Why it's a bug: The comment says clown car or Opel, the code only checks the clown car.

## Tanks often crush tank traps and dragon's teeth without being stopped
- Where: `includes/ai.lua`, line 8897, in `tankAI`
- Problem code:
```lua
destruction(tank.x,tank.y, 75)
```
- Fixed code:
```lua
if(player.gameType == 1) then
  obstacleCheck()
end
destruction(tank.x,tank.y, 75)
```
- Why it's a bug: The tank destroys the trap before the check, which only runs once a second.

## Vehicles that roll past the left edge of the map don't come back
- Where: `includes/urb_engine.lua`, line 20170, in `sanityCheck2`
- Problem code:
```lua
if(dude.y < 0) then
  dude.targety = 100
end
```
- Fixed code:
```lua
if(dude.y < 0) then
  dude.targety = 100
end
--one that leaves the map has its target far out
if(dude.x < 0 and dude.targetx > -200) then
  dude.targetx = 150
end
```
- Why it's a bug: The top and bottom edges send a vehicle back, the left edge doesn't.

## A called Stuart or jeep leaves without the "is off your AO" message
- Where: `includes/urb_engine.lua`, line 5511, in `vehicleCleanup`
- Problem code:
```lua
if(truck.summoned == 1 and truck.death == 0) then
```
- Fixed code:
```lua
if(truck.summoned == 1 and truck.dead == 0) then
```
- Where: `includes/urb_engine.lua`, line 5532, in `vehicleCleanup`
- Problem code:
```lua
if(truck.summoned == 1 and truck.death == 0) then
  anounceStuff(truck.callSign.."is off your AO")
```
- Fixed code:
```lua
if(truck.summoned == 1 and truck.dead == 0) then
  anounceStuff(truck.callSign.." is off your AO")
```
- Why it's a bug: Vehicles have `dead`, not `death`.

## The .50, small guns and horse carts can get an engine or fuel tank hit
- Where: `includes/vehicleTraits.lua`, line 19
- Problem code:
```lua
["m5"] = true,
```
- Fixed code:
```lua
["m5"] = true,
["pak38"] = true,
["zb60"] = true,
["nebel"] = true,
["landMattress"] = true,
["horseCart"] = true,
```
- Where: `includes/vehicleTraits.lua`, line 32
- Problem code:
```lua
["fifty"] = true,
```
- Fixed code:
```lua
["m2hb"] = true,
["zb60"] = true,
["nebel"] = true,
["landMattress"] = true,
```
- Why it's a bug: They are missing from the lists of vehicles without an engine or fuel tank. The .50 is `m2hb`, not `fifty`.

## A destroyed .50 doesn't tell you, and a full repair doesn't bring its gun back
- Where: `includes/vehicleEngine.lua`, line 181, in `coaxHit`
- Problem code:
```lua
if(target.tag == "zb60" or target.tag == "flak30" or target.tag == "bofor" or target.tag == "flak38" or target.tag == "fifty" or target.tag == "kubel") then
```
- Fixed code:
```lua
if(target.tag == "zb60" or target.tag == "flak30" or target.tag == "bofor" or target.tag == "flak38" or target.tag == "m2hb" or target.tag == "kubel") then
```
- Where: `includes/vehicleEngine.lua`, line 198, in `commanderWounded`
- Problem code:
```lua
if(target.tag ~= "r35" and target.tag ~= "horseCart" and target.tag ~= "fifty" and target.tag ~= "goliath" and target.tag  ~= "brestCannon") then
```
- Fixed code:
```lua
if(target.tag ~= "r35" and target.tag ~= "horseCart" and target.tag ~= "m2hb" and target.tag ~= "goliath" and target.tag  ~= "brestCannon") then
```
- Where: `includes/urb_engine.lua`, line 48014, in `createReplacementVehicle`
- Problem code:
```lua
elseif(vehicle.tag == "fifty") then
```
- Fixed code:
```lua
elseif(vehicle.tag == "m2hb") then
```
- Why it's a bug: The .50 is `m2hb`. Nothing has the tag `fifty`.

## A crew appears out of nothing beside a damaged naval gun
- Where: `includes/vehicleEngine.lua`, line 554, in `abandonDecision`
- Problem code:
```lua
if(target.tag ~= "r35" and target.tag ~= "Naval Gun" and target.tag ~= "goliath") then
```
- Fixed code:
```lua
if(target.tag ~= "r35" and target.tag ~= "brestCannon" and target.tag ~= "goliath") then
```
- Why it's a bug: "Naval Gun" is the `callSign`. The tag is `brestCannon`.

## The gunner of an abandoned German vehicle disappears when the driver is dead
- Where: `includes/vehicleEngine.lua`, line 630, in `abandonDecision`
- Problem code:
```lua
if(target.driver > 0) then
```
- Fixed code:
```lua
if(target.gunner > 0) then
```
- Why it's a bug: The driver is checked twice, the gunner never.

## The ZB60 and Flak 38 sound like a motorcycle when their crew pushes them
- Where: `includes/ai.lua`, line 4209, in `vehicleUpdate`
- Problem code:
```lua
elseif(player.deployedVehicles[i].tag == "pak38" or player.deployedVehicles[i].tag == "m5" or player.deployedVehicles[i].tag == "pak36" or player.deployedVehicles[i].tag == "pak36b"  or player.deployedVehicles[i].tag == "flak30" or player.deployedVehicles[i].tag == "pak88" or player.deployedVehicles[i].tag == "nebel" or player.deployedVehicles[i].tag == "landMattress" or player.deployedVehicles[i].tag == "howitzer" or player.deployedVehicles[i].tag == "germHowitzer") then
```
- Fixed code:
```lua
elseif(player.deployedVehicles[i].tag == "pak38" or player.deployedVehicles[i].tag == "m5" or player.deployedVehicles[i].tag == "pak36" or player.deployedVehicles[i].tag == "pak36b"  or player.deployedVehicles[i].tag == "flak30" or player.deployedVehicles[i].tag == "pak88" or player.deployedVehicles[i].tag == "nebel" or player.deployedVehicles[i].tag == "landMattress" or player.deployedVehicles[i].tag == "howitzer" or player.deployedVehicles[i].tag == "germHowitzer" or player.deployedVehicles[i].tag == "zb60" or player.deployedVehicles[i].tag == "flak38") then
```
- Why it's a bug: They are missing from the list of guns moved by hand.

## The crew of a jeep stays in it when it stands in a fire
- Where: `includes/urb_engine.lua`, line 27249, in `fireUpdate`
- Problem code:
```lua
elseif veh.tag == "m2hb" or veh.tag == "bofor" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "m10" or veh.tag == "priest" or veh.tag == "m5" then
```
- Fixed code:
```lua
elseif veh.tag == "m2hb" or veh.tag == "bofor" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "m10" or veh.tag == "priest" or veh.tag == "m5" or veh.tag == "jeep" then
```
- Why it's a bug: The jeep is missing from the list.

## Your own vehicle can suddenly be moved to a road at the edge of the map
- Where: `includes/urb_engine.lua`, line 41137, in `roadCheck`
- Problem code:
```lua
dice = randNbr(13)
```
- Fixed code:
```lua
dice = randNbr(13)
local before = #player.deployedVehicles
```
- Where: `includes/urb_engine.lua`, line 41174, in `roadCheck`
- Problem code:
```lua
if(player.deployedVehicles[#player.deployedVehicles] ~= nil) then
```
- Fixed code:
```lua
if(#player.deployedVehicles > before) then
```
- Where: `includes/bcChecks.lua`, line 1392, in `openWarfareCheck`
- Problem code:
```lua
local dice = randNbr(17)
```
- Fixed code:
```lua
local dice = randNbr(17)
local before = #player.deployedVehicles
```
- Where: `includes/bcChecks.lua`, line 1425, in `openWarfareCheck`
- Problem code:
```lua
if(player.deployedVehicles[#player.deployedVehicles] ~= nil) then
```
- Fixed code:
```lua
if(#player.deployedVehicles > before) then
```
- Where: `includes/ai.lua`, line 9064, in `feldAI`
- Problem code:
```lua
local dice = randNbr(13)
```
- Fixed code:
```lua
local dice = randNbr(13)
local before = #player.deployedVehicles
```
- Where: `includes/ai.lua`, line 9101, in `feldAI`
- Problem code:
```lua
if(player.deployedVehicles[#player.deployedVehicles] ~= nil) then
```
- Fixed code:
```lua
if(#player.deployedVehicles > before) then
```
- Where: `includes/urb_engine.lua`, line 19933, in `radioProceedures`
- Problem code:
```lua
player.hqCoolDown = (10 - player.rank)*3
```
- Fixed code:
```lua
player.hqCoolDown = (10 - player.rank)*3
local before = #player.deployedVehicles
```
- Where: `includes/urb_engine.lua`, lines 19938, 19943, 19948, 19953, 19973, 20024 and 20029, in `radioProceedures`
- Problem code:
```lua
if(player.deployedVehicles[#player.deployedVehicles] ~= nil) then
```
- Fixed code:
```lua
if(#player.deployedVehicles > before) then
```
- Where: `includes/urb_engine.lua`, line 39455, in `spawnAssaultArmor`
- Problem code:
```lua
local dicer = randNbr(7)
```
- Fixed code:
```lua
local dicer = randNbr(7)
local before = #player.deployedVehicles
```
- Where: `includes/urb_engine.lua`, line 39471, in `spawnAssaultArmor`
- Problem code:
```lua
if(player.deployedVehicles[#player.deployedVehicles] ~= nil) then
```
- Fixed code:
```lua
if(#player.deployedVehicles > before) then
```
- Why it's a bug: When the vehicle doesn't spawn, the code changes whatever vehicle is last in the list.

## A Wespe that changes position sends another vehicle away, even yours
- Where: `includes/ai.lua`, line 8773, in `tankAI`
- Problem code:
```lua
local deployRange = player.endLine - (axisFrontLine() + 25000)
player.deployedVehicles[#player.deployedVehicles].targetx = player.endLine - randNbr(deployRange)
```
- Fixed code:
```lua
local deployRange = math.max(1, player.endLine - (axisFrontLine() + 2500))
tank.targetx = player.endLine - randNbr(deployRange)
```
- Why it's a bug: It changes the last vehicle in the list, not the Wespe. 25000 also has a zero too many.

## A Weasel drives its supplies to the Germans
- Where: `includes/ai.lua`, line 5468, in `weaselAI`
- Problem code:
```lua
local tempId = getClosestGermanToObject(truck)
```
- Fixed code:
```lua
local tempId = getClosestControlledAlliedToObject(truck)
```
- Why it's a bug: Copied from the Kettenkrad, which supplies Germans.

## Experienced engineers and sappers don't repair more with a toolbox
- Where: `main.lua`, line 6069, in `love.mousereleased`
- Problem code:
```lua
player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].health = player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].health + (5 + randNbr(25))
```
- Fixed code:
```lua
player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].health = player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].health + repairAmount
```
- Why it's a bug: `repairAmount` is worked out but never used.

## An abandoned Stuart keeps you from calling a new one
- Where: `includes/urb_engine.lua`, line 46585, in `noOtherStuart`
- Problem code:
```lua
if(player.deployedVehicles[i].andandoned ~= 0) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].abandonned == 0) then
```
- Why it's a bug: `andandoned` is a typo, so every Stuart counts.

## Horse carts are silent, and a Weasel or Wespe is still heard after it left the map
- Where: `includes/urb_engine.lua`, line 20311, in `vehicleSound`
- Problem code:
```lua
elseif(dude.tag == "hoseCart") then
```
- Fixed code:
```lua
elseif(dude.tag == "horseCart") then
```
- Where: `includes/urb_engine.lua`, line 5508, in `vehicleCleanup`
- Problem code:
```lua
if(truck.tag == "panzer4" or truck.tag == "sherman" or truck.tag == "stug" or truck.tag == "flakPanzer" or truck.tag == "m10" or truck.tag == "priest") then
```
- Fixed code:
```lua
if(truck.tag == "panzer4" or truck.tag == "wespe" or truck.tag == "sherman" or truck.tag == "stug" or truck.tag == "flakPanzer" or truck.tag == "m10" or truck.tag == "priest") then
```
- Where: `includes/urb_engine.lua`, line 5531, in `vehicleCleanup`
- Problem code:
```lua
elseif(truck.tag == "jeep" or truck.tag == "kubel" or truck.tag == "ambulance" or truck.tag == "greyHound" or truck.tag == "m20" or truck.tag == "sdkfz222" or truck.tag == "puma") then
```
- Fixed code:
```lua
elseif(truck.tag == "jeep" or truck.tag == "weasel" or truck.tag == "weaselBoxed" or truck.tag == "kubel" or truck.tag == "ambulance" or truck.tag == "greyHound" or truck.tag == "m20" or truck.tag == "sdkfz222" or truck.tag == "puma") then
```
- Why it's a bug: `hoseCart` is a typo. The Weasel and Wespe are missing where the sounds are stopped.

## The destroyed gun of a Sdkfz 222 or Flakpanzer is called a coax
- Where: `includes/vehicleEngine.lua`, line 186, in `coaxHit`
- Problem code:
```lua
elseif(veh.tag == "sdkz222" or veh.tag == "flakPanzer") then
```
- Fixed code:
```lua
elseif(target.tag == "sdkfz222" or target.tag == "flakPanzer") then
```
- Why it's a bug: `veh` is the shooter, `target` was hit. `sdkz222` is a typo.

## A halftrack turned into an ambulance hardly ever heals
- Where: `includes/ai.lua`, line 8730, in `tankAI`
- Problem code:
```lua
elseif((randNbr(100) < tank.idleness and tank.hidden ~= 1) or tank.tag == "ambulance") then
```
- Fixed code:
```lua
elseif((randNbr(100) < tank.idleness and tank.hidden ~= 1) or tank.tag == "ambulance" or (tank.tag == "halfTrack" and tank.module == 1)) then
```
- Why it's a bug: The converted halftrack is missing from this check.

## Flamethrowers don't drive crews out of guns and open vehicles
- Where: `includes/ai.lua`, line 269, in `infantryUpdate`
- Problem code:
```lua
if(player.deployedTroops[i] ~= player.deployedVehicles[o]) then
  if(distanceCheck2(player.deployedTroops[i], player.deployedVehicles[o] )< 300) then
    if(coneOfVision(player.deployedTroops[i], player.deployedVehicles[o], 30)) then
      massDecrew(player.deployedVehicles[o])
    end
  end
end
```
- Fixed code:
```lua
for o=1, #player.deployedVehicles, 1 do
  if(player.deployedVehicles[o].faction ~= player.deployedTroops[i].faction) then
    if(distanceCheck2(player.deployedTroops[i], player.deployedVehicles[o] )< 300) then
      if(coneOfVision(player.deployedTroops[i], player.deployedVehicles[o], 30)) then
        massDecrew(player.deployedVehicles[o])
      end
    end
  end
end
```
- Where: `includes/urb_engine.lua`, line 14568, in `massDecrew`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].flagged = randNbr(10)
```
- Fixed code:
```lua
player.deployedTroops[#player.deployedTroops].flagged = randNbr(10)
veh.driver = 0
```
- Where: `includes/urb_engine.lua`, line 14578, in `massDecrew`
- Problem code:
```lua
officify(player.deployedTroops[#player.deployedTroops])
```
- Fixed code:
```lua
officify(player.deployedTroops[#player.deployedTroops])
veh.gunner = 0
```
- Why it's a bug: The check is outside the loop, so `o` is nil. The staff car's men are also never taken out of the car.

## In Classic you lose control of a crew that gas drives out of its vehicle
- Where: `includes/urb_engine.lua`, lines 14397 and 14412, in `blendkorperEffect`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].playerControlled = 0
```
- Fixed code:
```lua
if(player.gameType == 0) then
  player.deployedTroops[#player.deployedTroops].playerControlled = 0
end
```
- Where: `includes/urb_engine.lua`, lines 14522 and 14534, in `massDecrew`
- Problem code:
```lua
player.deployedTroops[#player.deployedTroops].playerControlled = 0
```
- Fixed code:
```lua
if(player.gameType == 0) then
  player.deployedTroops[#player.deployedTroops].playerControlled = 0
end
```
- Why it's a bug: Crews driven out by fire stay yours in Classic. Might be intended.

## Crews abandon an undamaged tank more often than a badly damaged one
- Where: `includes/vehicleEngine.lua`, line 555, in `abandonDecision`
- Problem code:
```lua
if(randNbr(400) <= (target.health * 100)/target.maxHealth) then
```
- Fixed code:
```lua
if(randNbr(400) <= 100 - (target.health * 100)/target.maxHealth) then
```
- Why it's a bug: The chance goes up with health, not with damage. Might be intended.

## Vehicles drive over an anti-tank mine and nothing happens to them
- Where: `includes/urb_engine.lua`, line 37070, in `mineCheck`
- Problem code:
```lua
player.delayedAction[#player.delayedAction].arg1 = player.mineField[i].x
player.delayedAction[#player.delayedAction].arg2 = player.mineField[i].y
```
- Fixed code:
```lua
player.delayedAction[#player.delayedAction].arg1 = soldier.x
player.delayedAction[#player.delayedAction].arg2 = soldier.y
```
- Why it's a bug: The mine goes off at 50 pixels, but the blast only hurts armor within 25. Might be intended.

## Vehicles zigzag through the river at the Roer
- Where: `includes/ai.lua`, line 5538, in `horseCartAI`
- Problem code:
```lua
if(randNbr(100)< 5) then
```
- Fixed code:
```lua
if(tank.targety ~= 90 and tank.targety ~= 625 and randNbr(100)< 5) then
```
- Where: `includes/ai.lua`, line 8960, in `tankAI`
- Problem code:
```lua
if(randNbr(100)< 5) then
```
- Fixed code:
```lua
if(tank.targety ~= 90 and tank.targety ~= 625 and randNbr(100)< 5) then
```
- Why it's a bug: It picks a new bank while still driving to the last one. Might be intended.

## Wrecks pile up off the map and blow up again and again
- Where: `includes/urb_engine.lua`, line 5503, in `vehicleCleanup`
- Problem code:
```lua
if(truck.moving == 0)then
```
- Fixed code:
```lua
if(truck.moving == 0 or truck.dead == 1)then
```
- Why it's a bug: Only wrecks that stood still are deleted.

## The mortar halftrack fires at vehicles that are already destroyed
- Where: `includes/ai.lua`, line 8929, in `tankAI`
- Problem code:
```lua
if(player.deployedVehicles[i].faction ~= tank.faction) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].faction ~= tank.faction and player.deployedVehicles[i].dead == 0) then
```
- Why it's a bug: It never checks if the target is dead.

## A wounded man killed by a vehicle's machine gun leaves no body and isn't counted
- Where: `includes/urb_engine.lua`, line 13813, in `soldierHit2`
- Problem code:
```lua
if(player.deployedTroops[tgt].health <= 10 and player.deployedTroops[tgt].called == 0) then
```
- Fixed code:
```lua
if(player.deployedTroops[tgt].health <= 10) then
```
- Why it's a bug: `called` is already set when somebody has reported the hit, so `death` never runs.

## An officer blown apart by a vehicle's machine gun gives no experience
- Where: `includes/urb_engine.lua`, line 13797, in `soldierHit2`
- Problem code:
```lua
gib(player.deployedTroops[tgt])
```
- Fixed code:
```lua
if(player.deployedTroops[tgt].dead == 0 and (player.gameType ~= 0 or player.learning ~= 1 or player.deployedTroops[tgt].faction ~= "allied")) then
  player.deployedTroops[tgt].health = -999
  death(player.deployedTroops[tgt])
  gib(player.deployedTroops[tgt])
end
```
- Why it's a bug: `gib` marks him as dead first, so `death` does nothing. Needs the Urb Anatomy fix too.

## The second machine gun of a halftrack shoots at its own side
- Where: `includes/urb_engine.lua`, line 45835, in `secondaryCoaxActions`
- Problem code:
```lua
if(secondTurretConeOfVision(veh, player.deployedTroops[veh.secondTurretTgt], 5) ) then
```
- Fixed code:
```lua
if(player.deployedTroops[veh.secondTurretTgt].faction ~= veh.faction and secondTurretConeOfVision(veh, player.deployedTroops[veh.secondTurretTgt], 5) ) then
```
- Where: `includes/urb_engine.lua`, line 45840, in `secondaryCoaxActions`
- Problem code:
```lua
if(player.deployedVehicles[veh.secondTurretTgt].health > 0) then
```
- Fixed code:
```lua
if(player.deployedVehicles[veh.secondTurretTgt].health > 0 and player.deployedVehicles[veh.secondTurretTgt].faction ~= veh.faction) then
```
- Why it's a bug: The target is a number in a list. In the middle of a burst it can change from the vehicle list to the soldier list.

## A .50 placed at the very top of the map never fires
- Where: `includes/mnb2.lua`, line 6693, in `createMNB2Fifty`
- Problem code:
```lua
print("spawning a m2hb")
```
- Fixed code:
```lua
print("spawning a m2hb")
y = math.max(y, 1)
```
- Why it's a bug: At the top edge `y` is 0, and guns only look for targets if `y` is above 0.

## A Nebelwerfer or Land Mattress without a crew fires at vehicles
- Where: `includes/ai.lua`, line 4692, in `vehicleUpdate`
- Problem code:
```lua
rocketing(player.deployedVehicles[i], player.deployedVehicles[tgt].x, player.deployedVehicles[tgt].y)
```
- Fixed code:
```lua
if(player.deployedVehicles[i].driver + player.deployedVehicles[i].gunner > 0) then
  rocketing(player.deployedVehicles[i], player.deployedVehicles[tgt].x, player.deployedVehicles[tgt].y)
end
```
- Why it's a bug: The crew is checked against men, but not against vehicles.

## Howitzers, Wespes and rocket launchers shell vehicles right next to them
- Where: `includes/ai.lua`, line 4362, in `vehicleUpdate`
- Problem code:
```lua
if((player.deployedVehicles[i].tag ~= "halfTrack" and not priestArty) or halfTrack105GoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or wespeGoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or halfTrackCoaxGoodToGo(player.deployedVehicles[i]) or halfTrackQuadGoodToGo(player.deployedVehicles[i]) or nebelGoodToGo(player.deployedVehicles[i]) or howitzerGoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or landMattressGoodToGo(player.deployedVehicles[i]) ) then
```
- Fixed code:
```lua
if((player.deployedVehicles[i].tag ~= "halfTrack" and not priestArty and player.deployedVehicles[i].tag ~= "wespe" and player.deployedVehicles[i].tag ~= "nebel" and player.deployedVehicles[i].tag ~= "landMattress" and player.deployedVehicles[i].tag ~= "howitzer" and player.deployedVehicles[i].tag ~= "germHowitzer") or halfTrack105GoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or wespeGoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or halfTrackCoaxGoodToGo(player.deployedVehicles[i]) or halfTrackQuadGoodToGo(player.deployedVehicles[i]) or nebelGoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or howitzerGoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) or landMattressGoodToGo(player.deployedVehicles[i], player.deployedVehicles[u]) ) then
```
- Why it's a bug: The first part of the check lets them skip their minimum of 2000 pixels. Might be intended.

## A converted halftrack still fires the machine gun it no longer has
- Where: `includes/ai.lua`, line 3818, in `vehicleUpdate`
- Problem code:
```lua
if v.coax == 1 and v.gunner > 0 then
```
- Fixed code:
```lua
if v.coax == 1 and v.gunner > 0 and (v.tag ~= "halfTrack" or v.turret > 0) then
```
- Where: `includes/urb_engine.lua`, line 43860, in `gunnerRecrewable`
- Problem code:
```lua
function gunnerRecrewable(veh)
```
- Fixed code:
```lua
function gunnerRecrewable(veh)
  if(veh.tag == "halfTrack" and veh.turret == 0) then
    return false
  end
```
- Why it's a bug: Removing the gun only sets `turret` to 0. The seat still counts as free.

## An ambulance drives back and forth instead of stopping where you send it
- Where: `includes/ai.lua`, line 3706, in `vehicleUpdate`
- Problem code:
```lua
if(player.deployedVehicles[i].tag == "jeep") then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].tag == "jeep" or player.deployedVehicles[i].tag == "ambulance") then
```
- Why it's a bug: It's too fast to brake within 100 pixels. The jeep has stronger brakes for this.

## The M20 and the Flak 30 report a destroyed main gun but keep firing
- Where: `includes/vehicleEngine.lua`, line 169, in `mainGunHit`
- Problem code:
```lua
if(target.bodyGun > 0 or target.cannonAmmo > 0) then
```
- Fixed code:
```lua
if(target.tag ~= "m20" and target.tag ~= "flak30" and (target.bodyGun > 0 or target.cannonAmmo > 0)) then
```
- Why it's a bug: Their only weapon is the coax, but `bodyGun` or `cannonAmmo` is still set.

## A full repair gives a vehicle its whole time on the field again and turns its turret
- Where: `includes/urb_engine.lua`, line 48037, in `createReplacementVehicle`
- Problem code:
```lua
player.deployedVehicles[#player.deployedVehicles].rotation = vehicle.rotation
```
- Fixed code:
```lua
player.deployedVehicles[#player.deployedVehicles].rotation = vehicle.rotation
player.deployedVehicles[#player.deployedVehicles].operationalTimer = vehicle.operationalTimer
player.deployedVehicles[#player.deployedVehicles].outMsg = vehicle.outMsg
player.deployedVehicles[#player.deployedVehicles].summoned = vehicle.summoned
player.deployedVehicles[#player.deployedVehicles].turretCurrentAngle = vehicle.turretCurrentAngle
player.deployedVehicles[#player.deployedVehicles].turretTargetAngle = vehicle.turretTargetAngle
```
- Why it's a bug: The vehicle is replaced by a new one that doesn't get these values.

## A toolbox can't repair broken parts if the vehicle has full health
- Where: `main.lua`, line 6052, in `love.mousereleased`
- Problem code:
```lua
if(player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].health < player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].maxHealth) then
```
- Fixed code:
```lua
if(player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].health < player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)].maxHealth or hasBrokenParts(player.deployedVehicles[getNearestAlliedVeh(x+player.screenx, y+player.screeny)])) then
```
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function hasBrokenParts(vehicle)
  return vehicle.damageList ~= "" and stringInArray(vehicle.tag, {"sherman", "stuart", "greyHound", "priest", "m10", "m5", "bofor", "m2hb", "m20", "halfTrack", "churchill"})
end
```
- Why it's a bug: Only health is checked, not broken parts. The .50 also needs the `m2hb` fix above.

## The crew of a Pak 36 loads a shaped charge because of an empty vehicle
- Where: `includes/urb_engine.lua`, line 17716, in `vehInRange`
- Problem code:
```lua
if(player.deployedVehicles[i].faction ~= dude.faction and player.deployedVehicles[i].health > 10 and distanceCheck2(dude, player.deployedVehicles[i]) < 600 and player.deployedVehicles[i].id ~= dude.id) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].faction ~= dude.faction and player.deployedVehicles[i].health > 10 and player.deployedVehicles[i].driver + player.deployedVehicles[i].gunner + player.deployedVehicles[i].secondTurretGunner > 0 and distanceCheck2(dude, player.deployedVehicles[i]) < 600 and player.deployedVehicles[i].id ~= dude.id) then
```
- Why it's a bug: Empty vehicles are counted.

## The crew of a Pak 36 stays at the gun when it stands in a fire
- Where: `includes/urb_engine.lua`, line 27232, in `fireUpdate`
- Problem code:
```lua
if veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "bike" or veh.tag == "kubel" or veh.tag == "zb60" or veh.tag == "flak30" or veh.tag == "flak38" then
```
- Fixed code:
```lua
if veh.tag == "pak36" or veh.tag == "pak36b" or veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "bike" or veh.tag == "kubel" or veh.tag == "zb60" or veh.tag == "flak30" or veh.tag == "flak38" then
```
- Why it's a bug: It's missing from the list.

## Germans keep climbing back into a burning gun
- Where: `includes/urb_engine.lua`, line 27233, in `fireUpdate`
- Problem code:
```lua
if(distanceCheck2(veh, firez) < firez.size * 75) then
```
- Fixed code:
```lua
if(distanceCheck2(veh, firez) < firez.size * 75) then
  veh.inFire = 1
```
- Where: `includes/urb_engine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
function stillInFire(veh)
  if(veh.inFire == 1) then
    for _, fire in ipairs(player.fire) do
      if(distanceCheck2(veh, fire) < fire.size * 75) then
        return true
      end
    end
  end
  return false
end
```
- Where: `includes/ai.lua`, line 1879, in `infantryUpdate`
- Problem code:
```lua
if(ride.driver + ride.gunner < 2) then
```
- Fixed code:
```lua
if(ride.driver + ride.gunner < 2 and not stillInFire(ride)) then
```
- Why it's a bug: Nothing keeps them out while it burns.

## Picking another howitzer shell changes the one already in the air
- Where: `includes/urb_engine.lua`, line 21324, in `vehicleMainGunExplo`
- Problem code:
```lua
launch.vehicle = true
```
- Fixed code:
```lua
launch.vehicle = true
launch.penetration = veh.penetration
```
- Where: `includes/urb_engine.lua`, line 19207, in `howitzerArtyIncoming`
- Problem code:
```lua
if(a.penetration <= 0) then
```
- Fixed code:
```lua
local shell = b
if(type(b) == "table") then
  shell = b.penetration or a.penetration
end
if(shell <= 0) then
```
- Where: `includes/urb_engine.lua`, line 19216, in `howitzerArtyIncoming`
- Problem code:
```lua
elseif(a.penetration == 1) then
```
- Fixed code:
```lua
elseif(shell == 1) then
```
- Where: `includes/urb_engine.lua`, line 19225, in `howitzerArtyIncoming`
- Problem code:
```lua
elseif(a.penetration == 2) then
```
- Fixed code:
```lua
elseif(shell == 2) then
```
- Where: `includes/urb_engine.lua`, line 19234, in `howitzerArtyIncoming`
- Problem code:
```lua
elseif(a.penetration == 3) then
```
- Fixed code:
```lua
elseif(shell == 3) then
```
- Why it's a bug: The type of shell is read from the gun when it lands, not when it's fired.

## You can hear the engine of a Puma that has no crew left
- Where: `includes/urb_engine.lua`, line 20275, in `vehicleSound`
- Problem code:
```lua
if pause ~= 1 and dude.dead == 0 and (dude.driver > 0 or dude.tag == "puma") then
```
- Fixed code:
```lua
if pause ~= 1 and dude.dead == 0 and (dude.driver > 0 or (dude.gunner > 0 and dude.tag == "puma")) then
```
- Why it's a bug: The Puma is always let through, even without a gunner. Same line as the Greyhound fix above.

## A Puma doesn't back off when an anti-tank round hits it
- Where: `includes/vehicleEngine.lua`, line 387, in `ATdirectHit`
- Problem code:
```lua
if(veh.tag == "puma" and veh.sideRoller == 0) then
  veh.targetx = veh.x + 1280
```
- Fixed code:
```lua
if(target.tag == "puma" and target.sideRoller == 0) then
  target.targetx = target.x + 1280
```
- Why it's a bug: `veh` is the shooter, `target` was hit.

## A horse cart can get its view port hit
- Where: `includes/vehicleEngine.lua`, line 214, in `viewPortHit`
- Problem code:
```lua
function viewPortHit(veh, target)
```
- Fixed code:
```lua
function viewPortHit(veh, target)
    if(target.tag == "horseCart") then
      return
    end
```
- Why it's a bug: A horse cart has no view port.

## A horse cart doesn't unload its men when a burst just misses it
- Where: `includes/urb_engine.lua`, line 14042, in `vehicleMissed2`
- Problem code:
```lua
if(player.deployedVehicles[tgt] == "horseCart") then
```
- Fixed code:
```lua
if(player.deployedVehicles[tgt].tag == "horseCart") then
```
- Why it's a bug: It compares the vehicle with a text instead of its `tag`.

## An empty vehicle reports that its crew is buttoned up
- Where: `includes/vehicleEngine.lua`, line 396, in `crewButtoned`
- Problem code:
```lua
if(veh.tag ~= "goliath") then
```
- Fixed code:
```lua
if(veh.tag ~= "goliath" and target.driver + target.gunner + target.secondTurretGunner > 0) then
```
- Why it's a bug: It never checks if anybody is inside.

## Dragon's teeth and tank traps break when a parked vehicle stands near them
- Where: `includes/urb_engine.lua`, line 37110, in `obstacleCheck`
- Problem code:
```lua
if(distanceCheck2(player.placeables[i], veh) < player.placeables[i].radius) then
```
- Fixed code:
```lua
if(distanceCheck2(player.placeables[i], veh) < player.placeables[i].radius and veh.currentSpeed > 0) then
```
- Where: `includes/urb_engine.lua`, line 37137, in `obstacleCheck`
- Problem code:
```lua
if(distanceCheck2(player.placeables[i], veh) < player.placeables[i].radius) then
```
- Fixed code:
```lua
if(distanceCheck2(player.placeables[i], veh) < player.placeables[i].radius and veh.currentSpeed > 0) then
```
- Why it's a bug: It never checks if the vehicle is driving.

## An air burst never hits the crew of a Pak 36 with a shaped charge loaded
- Where: `includes/urb_engine.lua`, line 37447, in `airBurst`
- Problem code:
```lua
elseif(veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "weaselBoxed" or veh.tag == "weasel" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "sdkfz" or veh.tag == "pak36" or veh.tag == "germHowitzer" or veh.tag == "m10" or veh.tag == "bike" or veh.tag == "sdkfz2" or veh.tag == "sdkfz2Boxed" or veh.tag == "zb60" or veh.tag == "kubel" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "sdkfz222") then
```
- Fixed code:
```lua
elseif(veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "weaselBoxed" or veh.tag == "weasel" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "sdkfz" or veh.tag == "pak36" or veh.tag == "pak36b" or veh.tag == "germHowitzer" or veh.tag == "m10" or veh.tag == "bike" or veh.tag == "sdkfz2" or veh.tag == "sdkfz2Boxed" or veh.tag == "zb60" or veh.tag == "kubel" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "sdkfz222") then
```
- Why it's a bug: With the charge loaded the tag is `pak36b`, which is missing from the list.

## Air bursts never hit the crews of the Wespe, the Nebelwerfer and the Flakpanzer
- Where: `includes/urb_engine.lua`, line 37447, in `airBurst`
- Problem code:
```lua
elseif(veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "weaselBoxed" or veh.tag == "weasel" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "sdkfz" or veh.tag == "pak36" or veh.tag == "germHowitzer" or veh.tag == "m10" or veh.tag == "bike" or veh.tag == "sdkfz2" or veh.tag == "sdkfz2Boxed" or veh.tag == "zb60" or veh.tag == "kubel" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "sdkfz222") then
```
- Fixed code:
```lua
elseif(veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "weaselBoxed" or veh.tag == "weasel" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "sdkfz" or veh.tag == "pak36" or veh.tag == "germHowitzer" or veh.tag == "m10" or veh.tag == "bike" or veh.tag == "sdkfz2" or veh.tag == "sdkfz2Boxed" or veh.tag == "zb60" or veh.tag == "kubel" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "sdkfz222" or veh.tag == "wespe" or veh.tag == "nebel" or veh.tag == "flakPanzer") then
```
- Why it's a bug: They are open but missing from the list. Might be intended.

## The .50 emplacement does no damage to light vehicles
- Where: `includes/vehicleEngine.lua`, line 442, in `bulletDirectHit`
- Problem code:
```lua
if(veh.tag == "fifty" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "flak36" or veh.tag == "flakPanzer" or veh.tag == "m20" or veh.tag == "jeep" or veh.tag == "sdkfz222") then
```
- Fixed code:
```lua
if(veh.tag == "m2hb" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "flak36" or veh.tag == "flakPanzer" or veh.tag == "m20" or veh.tag == "jeep" or veh.tag == "sdkfz222") then
```
- Why it's a bug: The tag is `m2hb`, not `fifty`.

## In Classic, a Land Mattress forgets where you sent it when it sees a target
- Where: `includes/ai.lua`, lines 4643 and 4683, in `vehicleUpdate`
- Problem code:
```lua
if(player.deployedVehicles[i].rockets > 0  and player.deployedVehicles[i].rockets == player.deployedVehicles[i].maxRockets) then
```
- Fixed code:
```lua
if(player.deployedVehicles[i].rockets > 0  and player.deployedVehicles[i].rockets == player.deployedVehicles[i].maxRockets and not (player.gameType == 1 and player.deployedVehicles[i].faction == "allied" and distanceCheck(player.deployedVehicles[i].x, player.deployedVehicles[i].y, player.deployedVehicles[i].targetx, player.deployedVehicles[i].targety) >= 100)) then
```
- Why it's a bug: It sets its destination to where it stands as soon as it sees a target. Might be intended.

## An ambulance stops frangible bleeding for men anywhere on the map
- Where: `includes/ai.lua`, line 8840, in `tankAI`
- Problem code:
```lua
frangibleHeal(player.deployedTroops[i])
if(distanceCheck2(tank, player.deployedTroops[i]) < 100) then
```
- Fixed code:
```lua
if(distanceCheck2(tank, player.deployedTroops[i]) < 100) then
  frangibleHeal(player.deployedTroops[i])
```
- Why it's a bug: The bleeding is stopped before the distance is checked.

## A downed man far ahead stops you from placing a .50 or a Bofors near your squad
- Where: `main.lua`, lines 5869 and 5957, in `love.mousereleased`
- Problem code:
```lua
if(math.abs((x+player.screenx) - alliedFrontLine()) < 1000) then
```
- Fixed code:
```lua
if(math.abs((x+player.screenx) - alliedFrontLine(true)) < 1000) then
```
- Where: `includes/urb_engine.lua`, line 21955, in `alliedFrontLine`
- Problem code:
```lua
function alliedFrontLine()
```
- Fixed code:
```lua
function alliedFrontLine(ableOnly)
  local minHealth = 0
  if(ableOnly) then
    minHealth = 10
  end
```
- Where: `includes/urb_engine.lua`, line 21961, in `alliedFrontLine`
- Problem code:
```lua
if(player.deployedTroops[i].health > 0 and player.deployedTroops[i].faction == "allied" and player.deployedTroops[i].flagged > 0 and player.deployedTroops[i].bridgeSoldier == 0) then
```
- Fixed code:
```lua
if(player.deployedTroops[i].health > minHealth and player.deployedTroops[i].faction == "allied" and player.deployedTroops[i].flagged > 0 and player.deployedTroops[i].bridgeSoldier == 0) then
```
- Where: `includes/urb_engine.lua`, line 21974, in `alliedFrontLine`
- Problem code:
```lua
if(player.deployedTroops[i].health > 0 and player.deployedTroops[i].faction == "allied") then
```
- Fixed code:
```lua
if(player.deployedTroops[i].health > minHealth and player.deployedTroops[i].faction == "allied") then
```
- Why it's a bug: A downed man still counts as the front line. Might be intended.

## A Goliath stands next to its target without going off
- Where: `includes/ai.lua`, new code above line 8727
- Problem code: missing
- Fixed code:
```lua
--100 is the reach of the blast
if(tank.tag == "goliath" and tank.hidden ~= 1) then
  for _, man in ipairs(player.deployedTroops) do
    if(man.faction ~= tank.faction and man.health > 10 and distanceCheck2(tank, man) < 100) then
      tank.health = 0
    end
  end
end
```
- Why it's a bug: It only checks for men nearby after being idle, and then goes off 30% of the time. Might be intended.

## An Allied vehicle that is too close to another one keeps pushing it around
- Where: `includes/urb_engine.lua`, line 4062, in `vehicleTooClose`
- Problem code:
```lua
player.deployedVehicles[ii].targety = player.deployedVehicles[ii].targety + 50 - randNbr(100)
```
- Fixed code: remove these lines
- Why it's a bug: Every time it can't fire, the other vehicle gets a new destination. Might be intended.

## The Hedgerow ribbon counts twice for a Stuart you call in
- Where: `includes/urb_engine.lua`, line 1837, in `skillClick`
- Problem code:
```lua
if(hasRib(34)) then  player.deployedVehicles[#player.deployedVehicles].operationalTimer = player.deployedVehicles[#player.deployedVehicles].operationalTimer + 30 end
if(hasRib(35)) then  player.deployedVehicles[#player.deployedVehicles].operationalTimer = player.deployedVehicles[#player.deployedVehicles].operationalTimer + 60 end
if(hasRib(36)) then  player.deployedVehicles[#player.deployedVehicles].operationalTimer = player.deployedVehicles[#player.deployedVehicles].operationalTimer + 90 end
```
- Fixed code: remove these lines
- Why it's a bug: `spawnStuart` already adds the bonus.

## A standing StuG, Priest or towed gun turns the long way around to its target
- Where: `includes/ai.lua`, line 3673, in `vehicleUpdate`
- Problem code:
```lua
if(player.deployedVehicles[i].intendedRotation > player.deployedVehicles[i].rotation) then
  player.deployedVehicles[i].rotation = player.deployedVehicles[i].rotation + (player.deployedVehicles[i].pivotSpeed * dt)
else
  player.deployedVehicles[i].rotation = player.deployedVehicles[i].rotation - (player.deployedVehicles[i].pivotSpeed * dt)
end
```
- Fixed code:
```lua
if(shortestAngleDiff(player.deployedVehicles[i].rotation, player.deployedVehicles[i].intendedRotation) > 0) then
  player.deployedVehicles[i].rotation = player.deployedVehicles[i].rotation + (player.deployedVehicles[i].pivotSpeed * dt)
else
  player.deployedVehicles[i].rotation = player.deployedVehicles[i].rotation - (player.deployedVehicles[i].pivotSpeed * dt)
end
player.deployedVehicles[i].rotation = normalizeAngle(player.deployedVehicles[i].rotation)
```
- Why it's a bug: It compares plain angles, so it turns from 10 to 350 the long way.

## In Classic, broken parts stay broken after a full repair
- Where: `includes/classicRepairs.lua`, line 53, in `finish`
- Problem code:
```lua
if vehicle.health >= vehicle.maxHealth then vehicle.immobilized = 0 end
```
- Fixed code:
```lua
if vehicle.health >= vehicle.maxHealth then
  vehicle.immobilized = 0
  mendParts(vehicle)
end
```
- Where: `includes/classicRepairs.lua`, line 16, in `unavailable`
- Problem code:
```lua
if vehicle.health >= vehicle.maxHealth then return noRepairTxt end
```
- Fixed code:
```lua
if vehicle.health >= vehicle.maxHealth and not (vehicle.wholeParts and vehicle.damageList ~= "") then return noRepairTxt end
```
- Where: `includes/vehicleEngine.lua`, new code at the end of the file
- Problem code: missing
- Fixed code:
```lua
local partFields = {"speed", "pivotSpeed", "wheel", "track", "bodyGun", "cannonAmmo", "coax", "coaxAmmo", "turretSpeed", "vehicleFOV", "turretFOV", "antena", "reloadTime", "commanderHit", "abandonned"}

--called before a hit breaks something
function rememberParts(vehicle)
  if(vehicle.damageList == "") then
    vehicle.wholeParts = {turret = vehicle.turret}
    for _, field in pairs(partFields) do
      vehicle.wholeParts[field] = vehicle[field]
    end
  end
end

function mendParts(vehicle)
  local whole = vehicle.wholeParts
  if(whole and vehicle.damageList ~= "") then
    for _, field in pairs(partFields) do
      --a halftrack converted since then has no machine gun anymore
      if(field ~= "coax" or whole.turret == vehicle.turret) then
        vehicle[field] = whole[field]
      end
    end
    vehicle.damageList = ""
    vehicle.wholeParts = nil
  end
end
```
- Where: `includes/vehicleEngine.lua`, new code above line 352
- Problem code: missing
- Fixed code:
```lua
rememberParts(target)
```
- Where: `includes/vehicleEngine.lua`, new code above line 498
- Problem code: missing
- Fixed code:
```lua
rememberParts(target)
```
- Why it's a bug: A repair only gives back health now. Before, the vehicle was replaced. Might be intended.

## A Pak 36 wastes its shaped charge on infantry
- Where: `includes/ai.lua`, line 4661, in `vehicleUpdate`
- Problem code:
```lua
vehicleVsInfantry(player.deployedVehicles[i], tgt)
```
- Fixed code:
```lua
--keep the charge for a vehicle
local charged = player.deployedVehicles[i].tag == "pak36b"
if(charged) then
  player.deployedVehicles[i].tag = "pak36"
end
vehicleVsInfantry(player.deployedVehicles[i], tgt)
if(charged) then
  player.deployedVehicles[i].tag = "pak36b"
end
```
- Where: `includes/ai.lua`, line 4699, in `vehicleUpdate`
- Problem code:
```lua
vehicleVsVehicle(player.deployedVehicles[i], tgt)
```
- Fixed code:
```lua
--too far for the charge
local charged = player.deployedVehicles[i].tag == "pak36b" and distanceCheck2(player.deployedVehicles[i], player.deployedVehicles[tgt]) >= 600
if(charged) then
  player.deployedVehicles[i].tag = "pak36"
end
vehicleVsVehicle(player.deployedVehicles[i], tgt)
if(charged) then
  player.deployedVehicles[i].tag = "pak36b"
end
```
- Why it's a bug: The charge is fired at the next target, no matter what it is. Might be intended.

## The crews of some open vehicles stay in the flames
- Where: `includes/urb_engine.lua`, line 27232, in `fireUpdate`
- Problem code:
```lua
if veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "bike" or veh.tag == "kubel" or veh.tag == "zb60" or veh.tag == "flak30" or veh.tag == "flak38" then
```
- Fixed code:
```lua
if veh.tag == "pak38" or veh.tag == "pak88" or veh.tag == "bike" or veh.tag == "kubel" or veh.tag == "zb60" or veh.tag == "flak30" or veh.tag == "flak38" or veh.tag == "sdkfz" or veh.tag == "sdkfz222" or veh.tag == "flakPanzer" or veh.tag == "germHowitzer" or veh.tag == "nebel" then
```
- Where: `includes/urb_engine.lua`, line 27249, in `fireUpdate`
- Problem code:
```lua
elseif veh.tag == "m2hb" or veh.tag == "bofor" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "m10" or veh.tag == "priest" or veh.tag == "m5" then
```
- Fixed code:
```lua
elseif veh.tag == "m2hb" or veh.tag == "bofor" or veh.tag == "greyHound" or veh.tag == "m20" or veh.tag == "m10" or veh.tag == "priest" or veh.tag == "m5" or veh.tag == "halfTrack" or veh.tag == "howitzer" then
```
- Why it's a bug: They are missing from the lists.

## A Nebelwerfer or Land Mattress keeps firing after its main gun is destroyed
- Where: `includes/urb_engine.lua`, line 46796, in `rocketing`
- Problem code:
```lua
if(rocketeer ~= nil) then
```
- Fixed code:
```lua
if(rocketeer ~= nil and rocketeer.bodyGun > 0) then
```
- Why it's a bug: The hit clears `bodyGun`, but the rockets never check it. Might be intended.

## Bullets button up a Goliath, which has no crew
- Where: `includes/vehicleEngine.lua`, line 396, in `crewButtoned`
- Problem code:
```lua
if(veh.tag ~= "goliath") then
```
- Fixed code:
```lua
if(target.tag ~= "goliath") then
```
- Why it's a bug: It checks `veh`, the shooter, instead of `target`.

## A dead passenger stays in the vehicle and can be killed again
- Where: `includes/urb_engine.lua`, new code above line 36355
- Problem code: missing
- Fixed code:
```lua
table.remove(vehicle.passengers, passKill)
```
- Where: `includes/urb_engine.lua`, new code above line 11176
- Problem code: missing
- Fixed code:
```lua
table.remove(veh.passengers, passKill)
```
- Why it's a bug: He is never removed from the passengers.

## Howitzers, anti-tank mines and precision shells never destroy a vehicle at once
- Where: `includes/urb_engine.lua`, line 10993, in `createExplosion`
- Problem code:
```lua
if(randNbr(100) < 50 and tag ~= "howitzerExplosion" or tag ~= "atMineExplosion" or tag ~= "precisionExplosion") then
```
- Fixed code:
```lua
if(randNbr(100) < 50 or (tag ~= "howitzerExplosion" and tag ~= "atMineExplosion" and tag ~= "precisionExplosion")) then
```
- Why it's a bug: With `or` the check is always true, so the `else` never runs.

## A destroyed M20 leaves the wreck of a Greyhound
- Where: `includes/urb_engine.lua`, line 23051, in `m20Explo`
- Problem code:
```lua
player.deco[#player.deco].name = "greyHound_husk"
```
- Fixed code:
```lua
player.deco[#player.deco].name = "m20_husk"
```
- Why it's a bug: Copied from the Greyhound. `m20_husk` is loaded but never used.

## A piece of debris is thrown twice in place of a new one
- Where: `includes/urb_engine.lua`, line 23177, in `stuartExplo`
- Problem code:
```lua
addParticle(newPart, "stuart_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Fixed code:
```lua
newPart = {}
addParticle(newPart, "stuart_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Where: `includes/urb_engine.lua`, line 23517, in `shermanExplo`
- Problem code:
```lua
addParticle(newPart, "sherman_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Fixed code:
```lua
newPart = {}
addParticle(newPart, "sherman_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Where: `includes/urb_engine.lua`, line 22983, in `greyHoundExplo`
- Problem code:
```lua
addParticle(newPart, "greyHound_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Fixed code:
```lua
newPart = {}
addParticle(newPart, "greyHound_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Where: `includes/urb_engine.lua`, line 23079, in `m20Explo`
- Problem code:
```lua
addParticle(newPart, "greyHound_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Fixed code:
```lua
newPart = {}
addParticle(newPart, "greyHound_debris5", explo.x, explo.y, math.rad(randNbr(360)))
```
- Why it's a bug: Without a new `newPart` the piece before it is changed and put in `player.particles` again.
