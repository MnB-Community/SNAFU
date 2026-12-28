# Interface and texts

## A long name runs on behind the soldier's portrait
- Where: `includes/urb_engine.lua`, line 7961, in `nonoSquare`
- Problem code:
```lua
local mousey = love.mouse.getY()
```
- Fixed code:
```lua
local _, nameLines = nonoFont:getWrap(player.deployedTroops[id].name, 120)
local nameLift = (#nameLines-1)*nonoFont:getHeight()
local mousey = math.max(love.mouse.getY(), nameLift)
```
- Where: `includes/urb_engine.lua`, line 7973, in `nonoSquare`
- Problem code:
```lua
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 4, mousey+player.screeny+ 5, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 6, mousey+player.screeny+ 5, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 5, mousey+player.screeny+ 4, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 5, mousey+player.screeny+ 6, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(255,255,255)}, player.deployedTroops[id].name}, mousex+player.screenx + 5, mousey+player.screeny+ 5, 120, "left")
```
- Fixed code:
```lua
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 4, mousey+player.screeny-nameLift+ 5, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 6, mousey+player.screeny-nameLift+ 5, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 5, mousey+player.screeny-nameLift+ 4, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(0,0,0)}, player.deployedTroops[id].name}, mousex+player.screenx + 5, mousey+player.screeny-nameLift+ 6, 120, "left")
love.graphics.printf({{love.math.colorFromBytes(255,255,255)}, player.deployedTroops[id].name}, mousex+player.screenx + 5, mousey+player.screeny-nameLift+ 5, 120, "left")
```
- Why it's a bug: There is only room for one line above the portrait.

## Backspace deselects the soldiers but not the vehicles
- Where: `main.lua`, new code above line 8077
- Problem code: missing
- Fixed code:
```lua
for k, v in ipairs(player.deployedVehicles) do
  v.selected = false
end
```
- Why it's a bug: The comment says "unselect everyone", but the loop only has the soldiers.

## The pillbox shows no preview while you choose its place
- Where: `includes/drawFiles.lua`, new code above line 3696
- Problem code: missing
- Fixed code:
```lua
elseif(mousePrompt == 79) then
  love.graphics.draw(pillBox_roof, love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny, 0, 1, 1, pillBox_roof:getWidth( )/2, pillBox_roof:getHeight( )/2)
```
- Why it's a bug: Number 79 is missing here.

## Nothing is announced when you call a vehicle in Classic
- Where: `includes/localisation.lua`, line 225
- Problem code:
```lua
greyTxt = "Jeep requested!!"
```
- Fixed code:
```lua
jeepTxt = "Jeep requested!!"
m20Txt = "M20 requested!!"
halfTrackTxt = "Halftrack requested!!"
ambulanceTxt = "Ambulance requested!!"
stuartTxt = "Stuart requested!!"
```
- Where: `includes/mnb2.lua`, line 2510, in `mnb2CallM5Button`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(m5Txt)
```
- Where: `includes/mnb2.lua`, line 2533, in `mnb2CallGreyButton`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(greyTxt)
```
- Where: `includes/mnb2.lua`, line 2555, in `mnb2CallM20Button`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(m20Txt)
```
- Where: `includes/mnb2.lua`, line 2579, in `mnb2CallShermanButton`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(shermanTxt)
```
- Where: `includes/mnb2.lua`, line 2627, in `mnb2CallHalfTrackButton`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(halfTrackTxt)
```
- Where: `includes/mnb2.lua`, line 2656, in `mnb2CallM10Button`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(m10Txt)
```
- Where: `includes/mnb2.lua`, line 2680, in `mnb2CallAmbulanceButton`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(ambulanceTxt)
```
- Where: `includes/mnb2.lua`, line 2749, in `mnb2CallStuartButton`
- Problem code:
```lua
anounceStuff(jeepTxt)
```
- Fixed code:
```lua
anounceStuff(stuartTxt)
```
- Why it's a bug: The jeep's text is stored as `greyTxt`, so `jeepTxt` doesn't exist.

## The tip about howitzers never appears
- Where: `includes/urb_engine.lua`, line 5613, in `hasHowitzer`
- Problem code:
```lua
if(player.deployedVehicles[i].faction == "allied" and player.deployedVehicles[i].death == 0 and player.deployedVehicles[i].playerControlled == 1 and player.deployedVehicles[i].tag == "howitzer") then
  return true
```
- Fixed code:
```lua
if(player.deployedVehicles[i].faction == "allied" and player.deployedVehicles[i].dead == 0 and player.deployedVehicles[i].tag == "howitzer") then
  return i
```
- Where: `includes/urb_engine.lua`, line 41643, in `opportunityTips`
- Problem code:
```lua
local someGuy = hasVehicleByTag("howitzer")
```
- Fixed code:
```lua
local someGuy = hasHowitzer()
```
- Why it's a bug: It's `dead`, not `death`, and howitzers are never `playerControlled`. The tip also needs the number in the list.

## Air superiority always reports a V1, even when it stopped a plane
- Where: `includes/localisation.lua`, line 332
- Problem code:
```lua
airSupInterceptTxt = "Air superiority intercepted an enemy plane!!"
airSupInterceptTxt = "Air superiority intercepted an enemy V1!!"
```
- Fixed code:
```lua
airSupInterceptTxt = "Air superiority intercepted an enemy aircraft!!"
```
- Why it's a bug: The second line overwrites the first.

## The Supply Drop card promises more items than you get
- Where: `includes/localisation.lua`, line 1358
- Problem code:
```lua
playerSkillText_7 = "Supply Drop: Call in a supply run onto your positions. The supply crate will contain 1 item +1 per rarity tier."
```
- Fixed code:
```lua
playerSkillText_7 = "Supply Drop: Call in a supply run onto your positions. The supply crate will contain at least 1 item. Every rarity tier raises the maximum by 1."
```
- Why it's a bug: The code rolls between 1 and that number. Might be intended.

## Looted tracer rounds don't show on the soldier's card
- Where: `includes/urb_engine.lua`, line 8080, in `nonoSquare`
- Problem code:
```lua
if(player.deployedTroops[id].ammoType > 0) then
  local txt = "special ammo: "..postAmmoTell[player.deployedTroops[id].ammoType]
```
- Fixed code:
```lua
local ammoType = player.deployedTroops[id].ammoType
if(ammoType == 0 and player.deployedTroops[id].tracer > 0) then
  ammoType = 8
end
if(ammoType > 0) then
  local txt = "special ammo: "..postAmmoTell[ammoType]
```
- Why it's a bug: They are in `tracer`, not in `ammoType`.

## The Classic result page always shows 0 air strikes, and the wrong number of burnt enemies
- Where: `includes/urb_engine.lua`, line 1378, in `b17Run`
- Problem code:
```lua
function b17Run(rarity)
```
- Fixed code:
```lua
function b17Run(rarity)
  if(player.gameType == 1) then player.mnb2AirDropped = player.mnb2AirDropped + 1 end
```
- Where: `includes/urb_engine.lua`, line 15235, in `axisStrafe`
- Problem code:
```lua
function axisStrafe(foo)
  if(player.airSuperiority <=  0) then
    local tempx = foo + randNbr(500)
```
- Fixed code:
```lua
function axisStrafe(foo)
  if(player.airSuperiority <=  0) then
    if(player.gameType == 1) then player.mnb2AirRecieved = player.mnb2AirRecieved + 1 end
    local tempx = foo + randNbr(500)
```
- Where: `includes/urb_engine.lua`, line 15298, in `stukaStrafe`
- Problem code:
```lua
function stukaStrafe(foo)
  if(player.airSuperiority <=  0) then
    local tempx = foo + randNbr(500)
```
- Fixed code:
```lua
function stukaStrafe(foo)
  if(player.airSuperiority <=  0) then
    if(player.gameType == 1) then player.mnb2AirRecieved = player.mnb2AirRecieved + 1 end
    local tempx = foo + randNbr(500)
```
- Where: `includes/urb_engine.lua`, line 15494, in `alliedBomb`
- Problem code:
```lua
function alliedBomb(foo)
```
- Fixed code:
```lua
function alliedBomb(foo)
  if(player.gameType == 1) then player.mnb2AirDropped = player.mnb2AirDropped + 1 end
```
- Where: `includes/urb_engine.lua`, line 15858, in `alliedStrafe`
- Problem code:
```lua
function alliedStrafe(nbr)
```
- Fixed code:
```lua
function alliedStrafe(nbr)
  if(player.gameType == 1) then player.mnb2AirDropped = player.mnb2AirDropped + 1 end
```
- Where: `includes/urb_engine.lua`, line 18660, in `p38Strike`
- Problem code:
```lua
if(randNbr(100) > player.bcModAlliesNoAir)then
local salvo = shot
```
- Fixed code:
```lua
if(randNbr(100) > player.bcModAlliesNoAir)then
if(player.gameType == 1) then player.mnb2AirDropped = player.mnb2AirDropped + 1 end
local salvo = shot
```
- Where: `includes/urb_engine.lua`, line 28546, in `p47Strafing`
- Problem code:
```lua
function p47Strafing(x, y, pwr)
```
- Fixed code:
```lua
function p47Strafing(x, y, pwr)
  if(player.gameType == 1) then player.mnb2AirDropped = player.mnb2AirDropped + 1 end
```
- Where: `includes/drawFiles.lua`, line 2910, in `drawState1`
- Problem code:
```lua
{love.math.colorFromBytes(255,255,255,255)}, mnb2Bbq, {love.math.colorFromBytes(166,40,40,255)}, player.mnb2BBQ.."\n",
```
- Fixed code:
```lua
{love.math.colorFromBytes(255,255,255,255)}, mnb2Bbq, {love.math.colorFromBytes(166,40,40,255)}, tempMnb2BBQ.."\n",
```
- Why it's a bug: Nothing counts the strikes, and the burnt enemies are read from the Campaign.

## Pick-up messages show code names such as "panzerFaust"
- Where: `includes/urb_engine.lua`, line 7084, in `lootClickButton`
- Problem code:
```lua
floatyText(player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)], player.deployedTroops[ii].name.." moving to grab "..player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].name:sub(6))
```
- Fixed code:
```lua
local lootName = player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)].name:sub(6)
floatyText(player.lootables[getNearestLootable(love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny)], player.deployedTroops[ii].name.." moving to grab "..(classicLootNames[lootName] or lootName))
```
- Where: `includes/urb_engine.lua`, line 44997, in `grabNearbyLoot`
- Problem code:
```lua
floatyText(player.lootables[nearest], player.lootables[nearest].name:sub(6).." acquired!!")
```
- Fixed code:
```lua
local lootName = player.lootables[nearest].name:sub(6)
floatyText(player.lootables[nearest], (classicLootNames[lootName] or lootName).." acquired!!")
```
- Where: `includes/ai.lua`, line 1756, in `infantryUpdate`
- Problem code:
```lua
floatyText(player.deployedTroops[i], player.lootables[ii].name:sub(6).." picked up by "..player.deployedTroops[i].name)
```
- Fixed code:
```lua
local lootName = player.lootables[ii].name:sub(6)
floatyText(player.deployedTroops[i], (classicLootNames[lootName] or lootName).." picked up by "..player.deployedTroops[i].name)
```
- Why it's a bug: `classicLootNames` has the names but isn't used here.

## Eight guns show no text when you point at them
- Where: `includes/localisation.lua`, new code above line 109
- Problem code: missing
- Fixed code:
```lua
weaponText_mas36 = "MAS-36, French bolt action rifle. Light and hard hitting, slow rate of fire."
weaponText_chauchat = "Chauchat, French light machine gun from the previous war. Heavy, good damage, but jams often."
weaponText_stenMKVI = "Sten Mk VI, silenced version of the British SMG. A little more range and fewer jams than the Sten."
weaponText_johnson = "Johnson LMG, light machine gun with very good range and damage, easy to carry for its class."
weaponText_mg15 = "MG15, Luftwaffe machine gun with a 75 round drum and a very high rate of fire. Jams often."
weaponText_mp41 = "MP41, MP40 with a wooden stock. Good magazine capacity and very good range for a SMG."
weaponText_slamShotgun = "Winchester Model 12 Trench Gun, slam fired by a trained soldier. Very effective at close range."
lootText_pz39 = "PzB 39, German anti-tank rifle. \nRight click with the soldier to set it up."
```
- Why it's a bug: They have no text.

## Typing errors in the texts of the Panzerschreck, the Vickers and the M2 carbine
- Where: `includes/localisation.lua`, line 90
- Problem code:
```lua
weaponText_vicker = "Vicker K, Super heavy hard hitting British machine gun. Decent range, excellent damage and furious rate of fire"
```
- Fixed code:
```lua
weaponText_vicker = "Vickers K, Super heavy hard hitting British machine gun. Decent range, excellent damage and furious rate of fire"
```
- Where: `includes/localisation.lua`, line 576
- Problem code:
```lua
lootText_shrek = "Panzershreck, powerful multi use rocket launcher. \nCan be reloaded by soldiers carrying ammocrates."
```
- Fixed code:
```lua
lootText_shrek = "Panzershreck, powerful multi use rocket launcher. \nCan be reloaded by soldiers carrying ammo crates."
```
- Where: `includes/localisation.lua`, line 1267
- Problem code:
```lua
mnb2Gearm2Carbine = "M2 carbine (tier 2 carbine) [4tp]"
```
- Fixed code:
```lua
mnb2Gearm2Carbine = "M2 carbine (tier 2 auto carbine) [4tp]"
```
- Where: `includes/localisation.lua`, line 1274
- Problem code:
```lua
mnb2Gearvicker = "Vicker machine gun (tier 3 machine gun) [7tp]"
```
- Fixed code:
```lua
mnb2Gearvicker = "Vickers machine gun (tier 3 machine gun) [7tp]"
```
- Why it's a bug: Typos. The M2 is also an automatic carbine.

## A purchase left on the mouse is carried into the next battle and paid for there
- Where: `includes/mnb2.lua`, new code above line 3
- Problem code: missing
- Fixed code:
```lua
mousePrompt = 0
mousePrompter = 0
```
- Where: `includes/urb_engine.lua`, new code above line 38973
- Problem code: missing
- Fixed code:
```lua
mousePrompt = 0
mousePrompter = 0
```
- Why it's a bug: The mouse isn't cleared when a battle starts.

## The preview of a tobruk is off center, too big and turned the wrong way
- Where: `includes/drawFiles.lua`, line 3710, in `displayMousePromptIcons`
- Problem code:
```lua
love.graphics.draw(tobruk, love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny, math.rad(270), 1, 1, r35Build:getWidth( )/2, r35Build:getHeight( )/2)
```
- Fixed code:
```lua
love.graphics.draw(tobruk, love.mouse.getX()+player.screenx, love.mouse.getY()+player.screeny, math.rad(90), 0.8, 0.8, tobruk:getWidth( )/2, tobruk:getHeight( )/2)
```
- Why it's a bug: Wrong angle, scale and picture size. `buildTobruk` uses 90 degrees and 0.8.

## The Campaign is saved before the limit of ten days ahead is applied
- Where: `includes/urb_engine.lua`, new code above line 38787
- Problem code: missing
- Fixed code:
```lua
--- max days ahead by 10
if(((player.gainz -1) - player.dayz) > 10) then
  local del = ((player.gainz -1) - player.dayz) - 10
  player.gainz = player.gainz - del
end
```
- Where: `includes/urb_engine.lua`, line 38795, in `postMissionAdmin`
- Problem code:
```lua
--- max days ahead by 10
if(((player.gainz -1) - player.dayz) > 10) then
--  print("over 10 gainz detected normalize")
  local del = ((player.gainz -1) - player.dayz) - 10
  player.gainz = player.gainz - del
end
```
- Fixed code: remove these lines
- Why it's a bug: The limit comes after the save.

## The promotion menu shows a private's stripes for an officer
- Where: `includes/urb_engine.lua`, line 13592, in `giveXp`
- Problem code:
```lua
player.uiCue[#player.uiCue].name = "rank_"..(dude.level-1)
```
- Fixed code:
```lua
if(dude.spec == "officer") then
  player.uiCue[#player.uiCue].name = "rank_"..(dude.level+3)
else
  player.uiCue[#player.uiCue].name = "rank_"..(dude.level-1)
end
```
- Where: `includes/urb_engine.lua`, line 26660, in `displaySkillMenu`
- Problem code:
```lua
love.graphics.draw(_G["rank_"..(player.deployedTroops[convertedId(id)].rank+1)], (peeps*60)+player.screenx, 432+player.screeny, 0, 1, 1, (_G["rank_"..(player.deployedTroops[convertedId(id)].rank+1)]:getWidth( )/2)-22.5, (_G["rank_"..(player.deployedTroops[convertedId(id)].rank+1)]:getHeight( )/2)+6)
```
- Fixed code:
```lua
local nextRank = player.deployedTroops[convertedId(id)].rank+1
if(player.deployedTroops[convertedId(id)].spec == "officer") then
  nextRank = nextRank+4
end
love.graphics.draw(_G["rank_"..nextRank], (peeps*60)+player.screenx, 432+player.screeny, 0, 1, 1, (_G["rank_"..nextRank]:getWidth( )/2)-22.5, (_G["rank_"..nextRank]:getHeight( )/2)+6)
```
- Why it's a bug: The officer pictures start 4 higher.

## The promotion button names the wrong rank
- Where: `includes/localisation.lua`, line 65
- Problem code:
```lua
rankText_1 = "Promote to Private, soldier gains +5% to his combat skill"
```
- Fixed code:
```lua
officerRankText_1 = "Promote to First Lieutenant, soldier gains +5% to his combat skill"
officerRankText_2 = "Promote to Captain, soldier gains +10% to his combat skill"
officerRankText_3 = "Promote to Major, soldier gains +15% to his combat skill"
rankText_1 = "Promote to Private First Class, soldier gains +5% to his combat skill"
```
- Where: `includes/urb_engine.lua`, line 7875, in `rankTextSelector`
- Problem code:
```lua
return "rankText_"..player.deployedTroops[convertedId(specID)].rank+1
```
- Fixed code:
```lua
if(player.deployedTroops[convertedId(specID)].spec == "officer") then
  return "officerRankText_"..player.deployedTroops[convertedId(specID)].rank+1
end
return "rankText_"..player.deployedTroops[convertedId(specID)].rank+1
```
- Why it's a bug: `soldierRankTell` has the right names.

## The victory screen says D-Day +1, whatever day you won
- Where: `includes/urb_engine.lua`, new code above line 1566
- Problem code: missing
- Fixed code:
```lua
victoryDay = player.dayz
```
- Where: `includes/urb_engine.lua`, new code above line 38935
- Problem code: missing
- Fixed code:
```lua
victoryDay = player.dayz
```
- Where: `includes/drawFiles.lua`, line 3061, in `drawState1`
- Problem code:
```lua
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..player.dayz..winPara2Txt}, 100, 360-1, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..player.dayz..winPara2Txt}, 100, 360+1, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..player.dayz..winPara2Txt}, 100-1, 360, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..player.dayz..winPara2Txt}, 100+1, 360, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(255,255,255)}, winPara1Txt..player.dayz..winPara2Txt}, 100, 360, 1080, "right")
```
- Fixed code:
```lua
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..victoryDay..winPara2Txt}, 100, 360-1, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..victoryDay..winPara2Txt}, 100, 360+1, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..victoryDay..winPara2Txt}, 100-1, 360, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(0,0,0 )}, winPara1Txt..victoryDay..winPara2Txt}, 100+1, 360, 1080, "right")
love.graphics.printf({{love.math.colorFromBytes(255,255,255)}, winPara1Txt..victoryDay..winPara2Txt}, 100, 360, 1080, "right")
```
- Why it's a bug: The day is set back to 1 before the screen is shown.

## The selection rectangle disappears under the beach, the roads and parts of the ground
- Where: `includes/drawFiles.lua`, line 71, in `drawState0`
- Problem code:
```lua
if selecting and not landingTime then drawSelection() end
```
- Fixed code: remove these lines
- Where: `includes/drawFiles.lua`, line 95, in `drawState0`
- Problem code:
```lua
if landingTime then
  Landing.water(player,landingTime)
  if selecting then
    love.graphics.push()
    love.graphics.translate(player.screenx,player.screeny)
    drawSelection()
    love.graphics.pop()
  end
end
```
- Fixed code:
```lua
if landingTime then
  Landing.water(player,landingTime)
end
if selecting then
  love.graphics.push()
  love.graphics.translate(player.screenx,player.screeny)
  drawSelection()
  love.graphics.pop()
  love.graphics.setColor( love.math.colorFromBytes(255, 255, 255))
end
```
- Why it's a bug: It's drawn before them.

## A skill or a piece of loot shows no text when there is a house behind it
- Where: `includes/urb_engine.lua`, line 43119, in `buttonEngine`
- Problem code:
```lua
break
```
- Fixed code:
```lua
local label = buttons[i].label
local covered = label == "buildingz"
-- the menus lie over the men, vehicles and tips on the map
if(string.match(label, "^troop_") or string.match(label, "^veh_") or string.match(label, "^tipCuez")) then
  for o=i+1, #buttons, 1 do
    local b = buttons[o]
    if(b.mouseOver == true and x > b.X and x < b.X + b.width and y > b.Y and y < b.Y + b.height) then
      if(string.match(b.label, "^specking_") or string.match(b.label, "^skill_") or string.match(b.label, "Select$") or string.match(b.label, "^playerSkill_") or string.match(b.label, "^icon_") or string.match(b.label, "^mnb2")) then
        covered = true
        break
      end
    end
  end
end
if(not covered) then break end
```
- Why it's a bug: The loop stops at the house, which has no text.

## Slugger shows its icon for smoke grenades but not for frags
- Where: `includes/urb_engine.lua`, line 26757, in `performFragToss`
- Problem code:
```lua
maxRange = maxRange * 1.15
```
- Fixed code:
```lua
maxRange = maxRange * 1.15
floatyIcon(player.deployedTroops[foo], "perk_1")
```
- Why it's a bug: It's missing here. `performSmokeToss` has it.

## "Smithhas retreated!!" has no space
- Where: `includes/localisation.lua`, line 323
- Problem code:
```lua
cashTxt = "has retreated, TP REIMBURSED!!"
noCashTxt = "has retreated!!"
```
- Fixed code:
```lua
cashTxt = " has retreated, TP REIMBURSED!!"
noCashTxt = " has retreated!!"
```
- Why it's a bug: The space is missing.

## Men selected with key 7 have no ring, and stay selected when you click another man
- Where: `main.lua`, line 8365, in `love.keypressed`
- Problem code:
```lua
player.deployedTroops[i].selected = 1
```
- Fixed code:
```lua
player.deployedTroops[i].selected = true
```
- Why it's a bug: `selected` has to be true, not 1.

## A click while the camera moves can hit the button next to the one you clicked
- Where: `main.lua`, new code above line 4532
- Problem code: missing
- Fixed code:
```lua
if(player.gameState == 0) then
  butCpt = 0.1
  buttonEngine(0)
end
```
- Why it's a bug: The buttons are only placed 20 times a second.

## Two announcements at once are printed over each other
- Where: `includes/mnb2.lua`, new code above line 2943
- Problem code: missing
- Fixed code:
```lua
-- older announcements move up, the same one is replaced
local place = 350
for i = #player.textCue, 1, -1 do
  local cue = player.textCue[i]
  if cue.announced and cue.name == stuff then
    table.remove(player.textCue, i)
  elseif cue.announced then
    local _, rows = nonoFont:getWrap(cue.name or "", 200)
    place = math.min(cue.y, place - #rows*nonoFont:getHeight() - 4)
    cue.y = place
  end
end
```
- Where: `includes/mnb2.lua`, line 2947, in `anounceStuff`
- Problem code:
```lua
player.textCue[#player.textCue].alpha = 255
```
- Fixed code:
```lua
player.textCue[#player.textCue].alpha = 255
player.textCue[#player.textCue].announced = true
```
- Why it's a bug: They are all put in the same place.

## Texts such as "jam" or "elapsed" give away Germans nobody has seen
- Where: `includes/ai.lua`, line 1779, in `infantryUpdate`
- Problem code:
```lua
floatyText(player.deployedTroops[i], player.deco[n].name.." picked up by "..player.deployedTroops[i].name)
```
- Fixed code:
```lua
if(player.deployedTroops[i].flagged > 0) then
  floatyText(player.deployedTroops[i], player.deco[n].name.." picked up by "..player.deployedTroops[i].name)
end
```
- Where: `includes/ai.lua`, line 5571, in `weaponFiring2`
- Problem code:
```lua
floatyText(player.deployedTroops[idz], "jam")
```
- Fixed code:
```lua
if(player.deployedTroops[idz].faction == "allied" or player.deployedTroops[idz].flagged > 0) then
  floatyText(player.deployedTroops[idz], "jam")
end
```
- Where: `includes/urb_engine.lua`, line 27007, in `buffUpdate`
- Problem code:
```lua
floatyText(player.deployedTroops[i], player.deployedTroops[i].buff[w].buffType .." elapsed")
```
- Fixed code:
```lua
if(player.deployedTroops[i].faction == "allied" or player.deployedTroops[i].flagged > 0) then
  floatyText(player.deployedTroops[i], player.deployedTroops[i].buff[w].buffType .." elapsed")
end
```
- Where: `includes/urb_engine.lua`, line 43517, in `checkObstruction`
- Problem code:
```lua
if(soldier.obstruction == 0) then
```
- Fixed code:
```lua
if(soldier.obstruction == 0 and (soldier.faction == "allied" or soldier.flagged > 0)) then
```
- Where: `includes/urb_engine.lua`, line 45152, in `confuseTroops`
- Problem code:
```lua
floatyText(player.deployedTroops[u], "stun save")
```
- Fixed code:
```lua
if(player.deployedTroops[u].faction == "allied" or player.deployedTroops[u].flagged > 0) then
  floatyText(player.deployedTroops[u], "stun save")
end
```
- Why it's a bug: These five never check if he is spotted.

## Help tips and menu tooltips run off the edge of the screen
- Where: `includes/drawFiles.lua`, line 1772, in `drawState0`
- Problem code:
```lua
local thisx =  love.mouse.getX()+player.screenx -250
local thisy = love.mouse.getY()+player.screeny -50
```
- Fixed code:
```lua
local _, rows = nonoFont:getWrap(contextualText, 500)
local thisx = player.screenx + math.max(8, math.min(772, love.mouse.getX()-250))
local thisy = player.screeny + math.max(8, math.min(712 - #rows*nonoFont:getHeight(), love.mouse.getY()-50))
```
- Where: `includes/drawFiles.lua`, line 3611, in `drawState1`
- Problem code:
```lua
if mouseOverText == mnb2SubDeploy8Txt or mouseOverText == specialEventTxt_trench or mouseOverText == mouseOverTrench then
  thisx = math.min(thisx,1250-nonoFont:getWidth(mouseOverText))
end
```
- Fixed code:
```lua
thisx = math.max(-10, math.min(thisx,1250-nonoFont:getWidth(mouseOverText)))
```
- Why it's a bug: Only three of the tips and three of the tooltips are kept on the screen.

## Planes and shells stop in a pause, but their sounds play on
- Where: `includes/pauseMenu.lua`, new code above line 10
- Problem code: missing
- Fixed code:
```lua
local held={}
```
- Where: `includes/pauseMenu.lua`, new code above line 28
- Problem code: missing
- Fixed code:
```lua
held={}
for _,sound in ipairs(love.audio.pause()) do
  if sound:isLooping() then sound:play() else held[#held+1]=sound end
end
```
- Where: `includes/pauseMenu.lua`, line 98, in `resume`
- Problem code:
```lua
butCpt=.1
```
- Fixed code:
```lua
butCpt=.1
-- a sound that was stopped in the meantime is back at 0
for _,sound in ipairs(held) do
  if sound:tell()>0 then sound:play() end
end
held={}
```
- Why it's a bug: The sounds aren't paused.

## The minimap's tooltip shows at sea, when there is no minimap yet
- Where: `includes/urb_engine.lua`, line 42655, in `buttonEngine`
- Problem code:
```lua
if not Mazocore.active(player) then buttons[#buttons+1] = Button.new(640 - (mapLength/2)+player.screenx, 5, player.endLine/30, 20,"miniMap","active", true, miniMapTxt) end
```
- Fixed code:
```lua
if not Mazocore.active(player) and player.landed == 1 then buttons[#buttons+1] = Button.new(640 - (mapLength/2)+player.screenx, 5, player.endLine/30, 20,"miniMap","active", true, miniMapTxt) end
```
- Why it's a bug: The button is there before the landing, the minimap isn't.

## The alarm message doesn't say who the second number is
- Where: `includes/urb_engine.lua`, line 4424, in `alarmSounding`
- Problem code:
```lua
anounceStuff(germCount.." Axis troops and "..alliedCount.." mobilized at the sound of the alarm.")
```
- Fixed code:
```lua
anounceStuff(germCount.." Axis troops and "..alliedCount.." Allied troops mobilized at the sound of the alarm.")
```
- Why it's a bug: "Allied troops" is missing.

## Emplacements show a lone comma where the name would be
- Where: `includes/urb_engine.lua`, line 7898, in `displayVehicle`
- Problem code:
```lua
local sent = player.deployedVehicles[id].callSign..", \n"..player.deployedVehicles[id].tag.."|"..player.deployedVehicles[id].health.." hp"
```
- Fixed code:
```lua
local sent = player.deployedVehicles[id].tag.."|"..player.deployedVehicles[id].health.." hp"
if(player.deployedVehicles[id].callSign ~= "") then
  sent = player.deployedVehicles[id].callSign..", \n"..sent
end
```
- Why it's a bug: `callSign` is empty for them.

## Some texts have spelling mistakes
- Where: `includes/localisation.lua`, line 460
- Problem code:
```lua
industrialDropTxt = "Supply Drop granted through indutrialism battle condition"
```
- Fixed code:
```lua
industrialDropTxt = "Supply Drop granted through industrialism battle condition"
```
- Where: `includes/localisation.lua`, line 869
- Problem code:
```lua
brief_12 = "We made it through the forest but at very high and unforseen cost. Although we are hurting in men, equipment and morale, SHAEF is concerned that if we show signs of slowing down, the Germans will switch into counter offensive mode.   \n \n  As a result the 29th will be a component of the Ninth Army and smash through the German lines in the Rhineland, cross the Roer River at Jülich, and drive on to the Rhine by Christmas.  \n \n  We will be fighting a well entrenched enemy in mostly rural areas and small villages."
```
- Fixed code:
```lua
brief_12 = "We made it through the forest but at very high and unforeseen cost. Although we are hurting in men, equipment and morale, SHAEF is concerned that if we show signs of slowing down, the Germans will switch into counter offensive mode.   \n \n  As a result the 29th will be a component of the Ninth Army and smash through the German lines in the Rhineland, cross the Roer River at Jülich, and drive on to the Rhine by Christmas.  \n \n  We will be fighting a well entrenched enemy in mostly rural areas and small villages."
```
- Where: `includes/localisation.lua`, line 1328
- Problem code:
```lua
perkText8 = "Golden Boy: immune to standarization"
```
- Fixed code:
```lua
perkText8 = "Golden Boy: immune to standardization"
```
- Where: `includes/localisation.lua`, line 1339
- Problem code:
```lua
perkText19 = "Unshaken: unafected by incoming fire until someone gets hurt"
```
- Fixed code:
```lua
perkText19 = "Unshaken: unaffected by incoming fire until someone gets hurt"
```
- Where: `includes/localisation.lua`, line 1381
- Problem code:
```lua
playerSkillText_30 = "Call in a land mattress. A powerfull rocket launcher that fires 16 rockets and saturate an area every 2 min for 4 min + 2 min per tier above bronze. Leaves the AO on retreat. Reduced chances of counter battery."
```
- Fixed code:
```lua
playerSkillText_30 = "Call in a land mattress. A powerful rocket launcher that fires 16 rockets and saturate an area every 2 min for 4 min + 2 min per tier above bronze. Leaves the AO on retreat. Reduced chances of counter battery."
```
- Where: `includes/localisation.lua`, line 1495
- Problem code:
```lua
conditionTitle_70 = "REAR ECHELLON"
```
- Fixed code:
```lua
conditionTitle_70 = "REAR ECHELON"
```
- Where: `includes/localisation.lua`, line 1511
- Problem code:
```lua
conditionText_11 = "Unfortunately the field kitchen hasn't made it to our sector yet. Your men will have to make due with a meager amount of K-Rations. Allied forces have -10% max health during this mission."
```
- Fixed code:
```lua
conditionText_11 = "Unfortunately the field kitchen hasn't made it to our sector yet. Your men will have to make do with a meager amount of K-Rations. Allied forces have -10% max health during this mission."
```
- Where: `includes/localisation.lua`, line 1532
- Problem code:
```lua
conditionText_32 = "Some of the boys from armored reccee wanted to see some fighting by joining us, and we're happy to oblige them. You will start the mission with a .50 cal armed jeep."
```
- Fixed code:
```lua
conditionText_32 = "Some of the boys from armored recce wanted to see some fighting by joining us, and we're happy to oblige them. You will start the mission with a .50 cal armed jeep."
```
- Where: `includes/localisation.lua`, line 1539
- Problem code:
```lua
conditionText_39 = "The brass is getting annoyed by reports that our regiment resembles a collection of marauders. Soldiers with training or non-standards weapon will be issued a Garand."
```
- Fixed code:
```lua
conditionText_39 = "The brass is getting annoyed by reports that our regiment resembles a collection of marauders. Soldiers with training or non-standard weapon will be issued a Garand."
```
- Where: `includes/localisation.lua`, line 1557
- Problem code:
```lua
conditionText_57 = "Foward elements of the 82nd Airborne have spotted a large amount of German infantry trying to maneuver around our main body. You will join the paras, meet the enemy head on and destroy them."
```
- Fixed code:
```lua
conditionText_57 = "Forward elements of the 82nd Airborne have spotted a large amount of German infantry trying to maneuver around our main body. You will join the paras, meet the enemy head on and destroy them."
```
- Where: `includes/localisation.lua`, line 1566
- Problem code:
```lua
conditionText_66 = "It is paramount for the advance of our division that you link up with elements of the 1rst Div in the center of your AO within 5 mikes. x2 XP if the link up is performed, 0 XP if not."
```
- Fixed code:
```lua
conditionText_66 = "It is paramount for the advance of our division that you link up with elements of the 1st Div in the center of your AO within 5 mikes. x2 XP if the link up is performed, 0 XP if not."
```
- Where: `includes/localisation.lua`, line 1574
- Problem code:
```lua
conditionText_74 = "Enemy staff officers are holed up in a manor right in our axe of advance. They’re not expecting you. Hit fast, hit hard. Once it’s clear, search the house for actionable intel if it still stands."
```
- Fixed code:
```lua
conditionText_74 = "Enemy staff officers are holed up in a manor right on our axis of advance. They’re not expecting you. Hit fast, hit hard. Once it’s clear, search the house for actionable intel if it still stands."
```
- Where: `includes/localisation.lua`, line 1834
- Problem code:
```lua
ribDesc_109 = "Earned by accumulating 20 TP without spending any. \nGrants +5% rifle skill to all deployed soldiers when reaching the intitial 20TP without spending in subsequent games."
```
- Fixed code:
```lua
ribDesc_109 = "Earned by accumulating 20 TP without spending any. \nGrants +5% rifle skill to all deployed soldiers when reaching the initial 20TP without spending in subsequent games."
```
- Where: `includes/localisation.lua`, line 2039
- Problem code:
```lua
"Enemies in an HQ tent can potentially call reinforcements on you. Makes this a priority!",
```
- Fixed code:
```lua
"Enemies in an HQ tent can potentially call reinforcements on you. Make this a priority!",
```
- Where: `includes/localisation.lua`, line 2044
- Problem code:
```lua
"This is a Volkssturm, last ditch militia force composed of younger boys and older men (many of whom were veterans of World War I). \n Will mimic the fighting style or nearby friendly troops.",
```
- Fixed code:
```lua
"This is a Volkssturm, last ditch militia force composed of younger boys and older men (many of whom were veterans of World War I). \n Will mimic the fighting style of nearby friendly troops.",
```
- Where: `includes/localisation.lua`, line 2049
- Problem code:
```lua
"Press H to stop halt your squad.",
```
- Fixed code:
```lua
"Press H to halt your squad.",
```
- Where: `includes/localisation.lua`, line 2108
- Problem code:
```lua
"You don’t win with daring assaults. You win with supression and movement.",
```
- Fixed code:
```lua
"You don’t win with daring assaults. You win with suppression and movement.",
```
- Where: `includes/urb_engine.lua`, line 21746, in `brestCannonAI`
- Problem code:
```lua
  floatyText(tank, "The Allies have took control of this gun battery!!")
else
  floatyText(tank, "Our enemies have took control of this gun battery!!")
```
- Fixed code:
```lua
  floatyText(tank, "The Allies have taken control of this gun battery!!")
else
  floatyText(tank, "Our enemies have taken control of this gun battery!!")
```
- Where: `includes/urb_engine.lua`, line 21783, in `r35AI`
- Problem code:
```lua
  floatyText(tank, "The Allies have took control of this tobruk gun!!")
else
  floatyText(tank, "Our enemies have took control of this tobruk gun!!")
```
- Fixed code:
```lua
  floatyText(tank, "The Allies have taken control of this tobruk gun!!")
else
  floatyText(tank, "Our enemies have taken control of this tobruk gun!!")
```
- Where: `includes/vehicleEngine.lua`, line 409, in `crewButtoned`
- Problem code:
```lua
floatyText(target, "crew supressed!!")
```
- Fixed code:
```lua
floatyText(target, "crew suppressed!!")
```
- Where: `includes/mnb2.lua`, line 5393, in `performGermanAllAround`
- Problem code:
```lua
floatyText(player.deployedTroops[i], "enagaging "..player.deployedTroops[randomEnemy].name.."!!")
```
- Fixed code:
```lua
floatyText(player.deployedTroops[i], "engaging "..player.deployedTroops[randomEnemy].name.."!!")
```
- Why it's a bug: Typos.

## Leaflets on the ground vanish when you use the broom
- Where: `includes/particlesSystem.lua`, line 121, in `updateTopParticle`
- Problem code:
```lua
player.deco[#player.deco].immunity = 1
```
- Fixed code:
```lua
player.deco[#player.deco].imunity = 1
```
- Why it's a bug: `immunity` should be `imunity`.

## A second click on a portrait can move the camera off the map
- Where: `includes/urb_engine.lua`, line 2590, in `iconClick`
- Problem code:
```lua
player.masterScreenx = player.deployedTroops[convertedId(idz)].x - 600
```
- Fixed code:
```lua
player.masterScreenx = math.max(0, math.min(player.endLine - 1000, player.deployedTroops[convertedId(idz)].x - 600))
```
- Why it's a bug: The ends of the map aren't checked here.

## After a war has ended, old graves look freshly dug
- Where: `includes/drawFiles.lua`, line 3343, in `drawState1`
- Problem code:
```lua
if(alphaz < 0) then
```
- Fixed code:
```lua
if(alphaz < 0 or alphaz > 255) then
```
- Why it's a bug: A new war starts before he died, so `alphaz` goes over 255.

## Timers show 01:60 instead of 02:00
- Where: `includes/urb_engine.lua`, line 42393, in `tellTime`
- Problem code:
```lua
while(rawTime > 60) do
```
- Fixed code:
```lua
while(rawTime >= 60) do
```
- Where: `includes/urb_engine.lua`, line 42423, in `winTime`
- Problem code:
```lua
while(rawTime > 60) do
```
- Fixed code:
```lua
while(rawTime >= 60) do
```
- Where: `includes/urb_engine.lua`, line 42427, in `winTime`
- Problem code:
```lua
while(min > 60) do
```
- Fixed code:
```lua
while(min >= 60) do
```
- Why it's a bug: `>` should be `>=`.

## Holding Backspace deletes only one letter when you rename a soldier
- Where: `includes/squadMenu.lua`, line 30, in `finish`
- Problem code:
```lua
draft,changeName=nil,0
```
- Fixed code:
```lua
draft,changeName=nil,0
love.keyboard.setKeyRepeat(false)
```
- Where: `includes/squadMenu.lua`, line 43, in `Squad.activate`
- Problem code:
```lua
draft,changeName=s.name,index
```
- Fixed code:
```lua
draft,changeName=s.name,index
love.keyboard.setKeyRepeat(true)
```
- Why it's a bug: LÖVE only repeats keys when you turn it on.

## Planes are as bright at night as by day
- Where: `includes/drawFiles.lua`, line 1289, in `drawState0`
- Problem code:
```lua
love.graphics.setColor( love.math.colorFromBytes(255, 255, 255, player.planes[i].alpha))
```
- Fixed code:
```lua
local shade = 255 - 0.8*nightBlend*(255 - ambientLight)
love.graphics.setColor( love.math.colorFromBytes(shade, shade, shade, player.planes[i].alpha))
```
- Why it's a bug: They are drawn over the night.

## Turrets turn without a sound
- Where: `includes/ai.lua`, new code above line 3765
- Problem code: missing
- Fixed code:
```lua
local turretSound = _G["tankTurretMove"..v.id]
if(turretSound ~= nil) then
  if(turretMoving == 1 and v.turretSoundStarted ~= 1) then
    v.turretSoundStarted = 1
    turretSound:setLooping(true)
    turretSound:play()
  elseif(turretMoving == 0 and v.turretSoundStarted == 1) then
    v.turretSoundStarted = 0
    turretSound:stop()
  end
end
```
- Where: `includes/urb_engine.lua`, line 20511, in `vehicleSound`
- Problem code:
```lua
_G["tankTurretMove"..dude.id]:setVolume(gunScale(dude))
```
- Fixed code:
```lua
if(pause == 1 or dude.dead ~= 0) then
  dude.turretSoundStarted = 0
  _G["tankTurretMove"..dude.id]:stop()
else
  _G["tankTurretMove"..dude.id]:setVolume(gunScale(dude))
end
```
- Why it's a bug: `turretMoving` is set, but nothing plays the sound. 0.5.3b did. Might be intended.

## A turret without a target never looks around
- Where: `includes/ai.lua`, line 8864, in `tankAI`
- Problem code:
```lua
else
  --floatyText(tank,"targetpoiinter"..tank.targetPointer)
  if(randNbr(100) < 25) then
    turretTargetAngle = math.rad(randNbr(360))
  else
    if(tank.faction == "axis") then
      turretTargetAngle = 90
    else
      turretTargetAngle = 270
    end
  end
```
- Fixed code:
```lua
elseif(tank.targetPointer == 0) then
  --floatyText(tank,"targetpoiinter"..tank.targetPointer)
  if(randNbr(100) < 25) then
    tank.turretTargetAngle = math.rad(randNbr(360))
  else
    if(tank.faction == "axis") then
      tank.turretTargetAngle = math.rad(90)
    else
      tank.turretTargetAngle = math.rad(270)
    end
  end
```
- Why it's a bug: `tank.` is missing, and 90 and 270 need `math.rad`.

## Vehicles that carry no shells leave live shells behind when they blow up
- Where: `includes/urb_engine.lua`, line 23828, in `halfTrackExplo`
- Problem code:
```lua
createLargeOrdinance(explo.x, explo.y)
```
- Fixed code:
```lua
if(veh.secondTurret == 2) then
  createLargeOrdinance(explo.x, explo.y)
end
```
- Where: `includes/urb_engine.lua`, line 23914, in `clownCarExplo`
- Problem code:
```lua
createLargeOrdinance(explo.x, explo.y)
```
- Fixed code: remove these lines
- Where: `includes/urb_engine.lua`, line 23057, in `m20Explo`
- Problem code:
```lua
createSmallOrdinance(explo.x, explo.y)
```
- Fixed code: remove these lines
- Where: `includes/urb_engine.lua`, line 24969, in `jeepExplo`
- Problem code:
```lua
createSmallOrdinance(explo.x, explo.y)
```
- Fixed code: remove these lines
- Where: `includes/urb_engine.lua`, line 25245, in `ambulanceExplo`
- Problem code:
```lua
createSmallOrdinance(explo.x, explo.y)
```
- Fixed code: remove these lines
- Where: `includes/urb_engine.lua`, line 25947, in `zb60Explo`
- Problem code:
```lua
createSmallOrdinance(explo.x, explo.y)
```
- Fixed code: remove these lines
- Why it's a bug: Copied from a tank. The halftrack only has shells with the 105. Might be intended.

## Every shot at a vehicle loads six pictures from disk
- Where: `includes/ai.lua`, line 5707, in `weaponFiring2`
- Problem code:
```lua
cue_ammoCrateDamaged = love.graphics.newImage("sprites/cue_ammoCrateDamaged.png")
cue_flagDamaged = love.graphics.newImage("sprites/cue_flagDamaged.png")
cue_medCrateDamaged = love.graphics.newImage("sprites/cue_medCrateDamaged.png")
cue_mgDamaged = love.graphics.newImage("sprites/cue_mgDamaged.png")
cue_smokeDamaged = love.graphics.newImage("sprites/cue_smokeDamaged.png")
cue_toolBoxDamaged = love.graphics.newImage("sprites/cue_toolBoxDamaged.png")
```
- Fixed code: remove these lines
- Why it's a bug: `main.lua` already loads them.

## The main menu says a new Campaign is 1 day behind
- Where: `includes/mainMenu.lua`, line 308, in `Menu.progress`
- Problem code:
```lua
local delta = p.gainz-1-p.dayz
```
- Fixed code:
```lua
local delta = p.gainz-1-p.dayz
if p.gainz==1 then delta=delta+1 end
```
- Why it's a bug: `gainz` and `dayz` both start at 1, which gives -1.

## With floating text off, you never learn what your intel found
- Where: `includes/urb_engine.lua`, line 37551, in `giveIntel`
- Problem code:
```lua
function giveIntel(dude)
```
- Fixed code:
```lua
function giveIntel(dude)
  local floatyText = floatyText
  if(player.option_floatyText ~= 1) then
    floatyText = function(_, text) anounceStuff(text) end
  end
```
- Where: `includes/urb_engine.lua`, line 42216, in `interogation`
- Problem code:
```lua
  floatyText(player.deployedTroops[i], nothingTxt)
else
  floatyText(dude, player.deployedTroops[i].name.." successfully interrogated!!")
end
```
- Fixed code:
```lua
  floatyText(player.deployedTroops[i], nothingTxt)
  if(player.option_floatyText ~= 1) then anounceStuff(nothingTxt) end
else
  floatyText(dude, player.deployedTroops[i].name.." successfully interrogated!!")
  if(player.option_floatyText ~= 1) then anounceStuff(player.deployedTroops[i].name.." successfully interrogated!!") end
end
```
- Why it's a bug: It's only shown as floating text.

## When two buildings overlap, only one roof fades
- Where: `includes/urb_engine.lua`, new code above line 42957
- Problem code: missing
- Fixed code:
```lua
buttons[#buttons].building = i
```
- Where: `includes/urb_engine.lua`, line 43076, in `buttonEngine`
- Problem code:
```lua
fadeClosestRoof()
```
- Fixed code:
```lua
player.buildings[buttons[i].building].fading = player.fadeTimer
```
- Why it's a bug: Only the nearest one fades. Might be intended.

## "Detected by" keeps popping up over the same man
- Where: `includes/ai.lua`, line 4469, in `vehicleUpdate`
- Problem code:
```lua
floatyText(player.deployedTroops[u], detectedByVehTxt..player.deployedVehicles[i].tag)
```
- Fixed code:
```lua
if(math.abs(player.missionTime - (player.deployedTroops[u].detectedTime or -99)) >= 30) then
  floatyText(player.deployedTroops[u], detectedByVehTxt..player.deployedVehicles[i].tag)
  player.deployedTroops[u].detectedTime = player.missionTime
end
```
- Why it's a bug: Every vehicle that finds him writes its own text.

## Classic doesn't show who has had Ranger Training
- Where: `includes/urb_engine.lua`, new code above line 7984
- Problem code: missing
- Fixed code:
```lua
if(player.gameType == 1 and player.deployedTroops[id].ranger == 1) then
  love.graphics.draw(miniRangerTab, mousex+player.screenx + 8, mousey+player.screeny + 27, 0, 1.5, 1.5)
end
```
- Why it's a bug: The tab is only drawn on the portraits, and Classic has none. Might be intended.

## Long names on the menu pages are squashed until you can't read them
- Where: `includes/trenchUI.lua`, new code above line 172
- Problem code: missing
- Fixed code:
```lua
-- A text that is too long for its place gets smaller letters and more lines.
function UI.fitted(str,x,y,w,f,h)
  local tall,scale=f:getHeight(),1
  -- A single line has a little room above and below.
  if not h then y,h=y-tall*.17,tall*1.34 end
  local _,lines=f:getWrap(str,w)
  while #lines*tall*scale>h and scale>.5 do
    scale=scale-.05
    _,lines=f:getWrap(str,w/scale)
  end
  g.setFont(f)
  g.printf(str,x,y+(h-#lines*tall*scale)/2,w/scale,'left',0,scale,scale)
end
```
- Where: `includes/squadMenu.lua`, line 139, in `line`
- Problem code:
```lua
g.setFont(f)
UI.color(c)
g.print(str,x,y,0,math.min(1,w/math.max(1,f:getWidth(str))),1)
```
- Fixed code:
```lua
UI.color(c)
UI.fitted(str,x,y,w,f)
```
- Where: `includes/squadMenu.lua`, line 272, in `badges`
- Problem code:
```lua
if label then line(label,x+w+12,y+(h-20)/2,284-w,font(16,true),hot and UI.brass or white) end
```
- Fixed code:
```lua
if label then
  UI.color(hot and UI.brass or white)
  UI.fitted(label,x+w+12,y,284-w,font(16,true),h)
end
```
- Where: `includes/classicMenu.lua`, line 92, in `fit`
- Problem code:
```lua
g.setFont(f)
UI.color(c)
g.print(str,x,y,0,math.min(1,w/math.max(1,f:getWidth(str))),1)
```
- Fixed code:
```lua
UI.color(c)
UI.fitted(str,x,y,w,f)
```
- Where: `includes/trenchDebrief.lua`, line 58, in `header`
- Problem code:
```lua
g.setFont(font(22))
UI.color(UI.cream)
g.print(name,142,25,0,math.min(1,322/math.max(1,font(22):getWidth(name))),1)
```
- Fixed code:
```lua
UI.color(UI.cream)
UI.fitted(name,142,25,322,font(22))
```
- Why it's a bug: Long texts are pressed into one line.

## The squad screen shows a jam chance ten times too high
- Where: `includes/squadMenu.lua`, line 300, in `loadout`
- Problem code:
```lua
{'Capacity',w.maxAmmo},{'Recoil',w.recoil},{'Jam chance',tostring(w.jam or 0)..'%'}}
```
- Fixed code:
```lua
{'Capacity',w.maxAmmo},{'Recoil',w.recoil},{'Jam chance',tostring((w.jam or 0)/10)..'%'}}
```
- Why it's a bug: The roll is out of 1000, not 100.

## The end of a Classic battle can win your last Campaign mission again
- Where: `includes/urb_engine.lua`, line 5774, in `buttonUpdate`
- Problem code:
```lua
postMissionAdmin()
```
- Fixed code:
```lua
postMissionAdmin()
return
```
- Why it's a bug: `buttonUpdate` goes on after `postMissionAdmin`, now with the Campaign's squad.

## The memorial calls the Magdeburg Corridor "Heart of Germany"
- Where: `includes/mnb2.lua`, line 7255, in `sectorTell`
- Problem code:
```lua
elseif(player.gainz<330) then
  return "Heart of Germany"
```
- Fixed code:
```lua
elseif(player.gainz<300) then
  return "Heart of Germany"
elseif(player.gainz<320) then
  return "Magdeburg Corridor"
```
- Why it's a bug: It's missing here. `sectorTell2` has it.

## In Classic, the right Ctrl key keeps assigning groups after you let go
- Where: `main.lua`, line 8507, in `love.keyreleased`
- Problem code:
```lua
if(key == "lctrl" or key == "ctrl") then
```
- Fixed code:
```lua
if(key == "lctrl" or key == "rctrl") then
```
- Why it's a bug: Both keys set `grouping`, but only the left one clears it.
