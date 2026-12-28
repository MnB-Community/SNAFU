# Trench and Mazocore

## A Trench rank comes one point too late
- Where: `includes/trench.lua`, line 2719, in `giveTrenchXp`
- Problem code:
```lua
if(player.trenchModeXP > trenchNextRankTell(player.trenchModeRank) ) then
```
- Fixed code:
```lua
if(player.trenchModeXP >= trenchNextRankTell(player.trenchModeRank) ) then
```
- Where: `includes/drawFiles.lua`, line 2350, in `runTime1`
- Problem code:
```lua
if(player.trenchModeXP > trenchNextRankTell(player.trenchModeRank) ) then
```
- Fixed code:
```lua
if(player.trenchModeXP >= trenchNextRankTell(player.trenchModeRank) ) then
```
- Why it's a bug: `>` should be `>=`.

## An invisible button in Trench can spend your Classic field directives
- Where: `includes/urb_engine.lua`, line 42687, in `buttonEngine`
- Problem code:
```lua
if(player.subtype ~= 8) then
```
- Fixed code:
```lua
if(player.mnb2SubGame ~= 8) then
```
- Why it's a bug: `player.subtype` doesn't exist.

## A supply depot at the first trench counts as one at the third
- Where: `includes/urb_engine.lua`, line 6187, in `buttonUpdate`
- Problem code:
```lua
if(player.placeables[ii].x < 4500 and player.placeables[ii].x > 2500) then
  trenchPlace = 2
```
- Fixed code:
```lua
if(player.placeables[ii].x <= 2500) then
  trenchPlace = 1
elseif(player.placeables[ii].x < 4500) then
  trenchPlace = 2
```
- Why it's a bug: The first trench is left of 2500, which also passes `x < 6500`.

## In Mazocore, the ally waiting in the trees never joins you
- Where: `includes/mazocoreStream.lua`, new code above line 100
- Problem code: missing
- Fixed code:
```lua
function Stream.reached(p,s,rear)
  if s.tag~="allied" or s.faction~="allied" or s.playerControlled==1 or s.bridgeSoldier==1 or s.mazocoreLinkSector or s.health<=10 then return false end
  if s.x<rear-400 then return true end
  for i=1,6 do
    local ally=p.deployedTroops[i]
    if ally and ally.playerControlled==1 and ally.faction=="allied" and ally.dead~=1 and ally.health>10
      and (ally.x-s.x)^2+(ally.y-s.y)^2<=400^2 then return true end
  end
  return false
end
```
- Where: `includes/mazocoreStream.lua`, new code above line 134
- Problem code: missing
- Fixed code:
```lua
if s.mazocoreWaiting and Stream.reached(p,s,rear) then s.mazocoreWaiting=nil;s.patrolTimer=0 end
```
- Why it's a bug: Nothing checks if the squad has reached him.
