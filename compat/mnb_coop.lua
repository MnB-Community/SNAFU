-- SNAFU beside Mud and Blood Co-op. The co-op loads this file itself (its coop_compat modules); without
-- it nothing here runs.
return function(coop)
  -- Runs run(...) with another function in the place of one of the game's.
  local function with(name, other, run, ...)
    local game = _G[name]
    _G[name] = other
    local results = {pcall(run, ...)}
    _G[name] = game
    if not results[1] then error(results[2], 0) end
    return unpack(results, 2)
  end

  -- The host plays a teammate's click through the game's own code, with a list of buttons and a selection
  -- made for it. SNAFU's click_while_scrolling makes the buttons anew in that code, and the co-op's part of
  -- buttonEngine then deselects the teammate's soldiers, so the order reached nobody. The game itself never
  -- calls buttonEngine from a click, so it rests while the orders run.
  local orders = coop.squad.hostRunOrders
  function coop.squad.hostRunOrders(...)
    return with("buttonEngine", function() end, orders, ...)
  end

  -- A Hold starts by clearing the map with clearEnemyNPCs, of an assault's allied tanks too. SNAFU's
  -- crucible_vehicles leaves those, so they are taken away here as the game did.
  local hold = coop.campaign.setupHold
  function coop.campaign.setupHold(...)
    local clear = clearEnemyNPCs
    return with("clearEnemyNPCs", function(...)
      clear(...)
      for i = #player.deployedVehicles, 1, -1 do
        if player.deployedVehicles[i].playerControlled ~= 1 then table.remove(player.deployedVehicles, i) end
      end
    end, hold, ...)
  end

  -- SNAFU's idle_turrets turns the turret of a German tank without a target to the left, where the enemy
  -- is in the game. Those the co-op brings in from the left have him on their right.
  local tank = tankAI
  function tankAI(v, ...)
    local results = {tank(v, ...)}
    if coop.defense.active() and v.coopSide == "L" and v.faction == "axis" and v.targetPointer == 0 and v.turretTargetAngle == math.rad(90) then
      v.turretTargetAngle = math.rad(270)
    end
    return unpack(results)
  end

  -- An announcement is sent to the teammates once, so where the host's older ones moved to make room for
  -- it (announcements_stack) never reaches them. The same is done on their windows.
  local cues = textCueUpdate
  function textCueUpdate(...)
    cues(...)
    if not coop.battle.viewing then return end
    local place, told = nil, {}
    for i = #player.textCue, 1, -1 do
      local cue = player.textCue[i]
      if cue.announced and told[cue.name] then
        table.remove(player.textCue, i)
      elseif cue.announced then
        told[cue.name] = true
        if place then
          local _, rows = nonoFont:getWrap(tostring(cue.name), 200)
          cue.y = math.min(cue.y, place - #rows*nonoFont:getHeight() - 4)
        end
        place = cue.y
      end
    end
  end

  -- The day a war was won (victory_day) is kept in a global. Those named temp... are sent to the teammates.
  local host, watch = coop.battle.hostUpdate, coop.battle.clientUpdate
  function coop.battle.hostUpdate(...)
    tempVictoryDay = victoryDay
    return host(...)
  end
  function coop.battle.clientUpdate(...)
    local results = {watch(...)}
    if coop.battle.viewing then victoryDay = tempVictoryDay end
    return unpack(results)
  end

  -- A click on one of the co-op's tabs ends the typing of a soldier's name past the game's own end of it,
  -- where rename_hold_backspace stops the repeat of held keys.
  local activate = MainMenu.activate
  function MainMenu.activate(...)
    local typing = (changeName or 0) ~= 0
    local results = {activate(...)}
    if typing and changeName == 0 then love.keyboard.setKeyRepeat(false) end
    return unpack(results)
  end
end
