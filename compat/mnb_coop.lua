-- SNAFU beside Mud and Blood Co-op. The co-op loads this file itself (its coop_compat modules); without
-- it nothing here runs.
--
-- The host plays a teammate's click through the game's own code, with a list of buttons and a selection
-- made for it. SNAFU's click_while_scrolling makes the buttons anew in that code, and the co-op's part of
-- buttonEngine then deselects the teammate's soldiers, so the order reached nobody. The game itself never
-- calls buttonEngine from a click, so it rests while the orders run.
return function(coop)
  local squad = coop.squad
  local run = squad.hostRunOrders
  function squad.hostRunOrders(...)
    local engine = buttonEngine
    buttonEngine = function() end
    local ok, err = pcall(run, ...)
    buttonEngine = engine
    if not ok then error(err, 0) end
  end
end
