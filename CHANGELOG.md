# SNAFU changelog

## 0.3.0

- for Mud and Blood 1.0b, which didn't start with 0.2.9. For 1.0 and 1.0a, stay on 0.2.9
- 1.0b fixes 323 of the 344 bugs itself, so those fixes and their switches are gone. The 21 that are left are about loot
- the switches are in one menu now, Balance Fixes, and keep what you set
- the compatibility file for Mud and Blood Co-op is gone with the fixes it was for

## 0.2.9

- the switch Guns Follow Moving Vehicles is under Balance Fixes, with the others that start on. It was in the menu whose switches all start off

## 0.2.8

- Mud and Blood Co-op: when the host pauses, teammates no longer hear the background start over and other sounds play again. Works with every version of the co-op
- the compatibility file for Mud and Blood Co-op covers five more fixes, for versions of it that load such files:
  - turrets of German tanks that come from the left look towards your squad while they have no target. They looked away from it
  - announcements no longer lie over each other on teammates' screens
  - a Hold starts without the tanks of an assault again
  - teammates see the right day on the page of a won war
  - held keys no longer go on repeating after a click on one of the co-op's tabs while a soldier is renamed

## 0.2.7

- brings a compatibility file for Mud and Blood Co-op, for versions of it that load such files: teammates' soldiers go where they are sent while the host has SNAFU. Beyond some 100 pixels the order was lost on the host, so on the teammate's screen they set off and slid back

## 0.2.6

- works beside other mods in any load order. Every fix now runs after the other mods' changes, wherever SNAFU stands in the list, so none of them loses a change to SNAFU any more, with the fix switched on or off. When a mod has changed the same line itself, its version stays
- more fixes hold beside mods that change the code around them
- a fix can no longer land in the wrong function when another mod has changed its line, and one that needs several changes no longer runs with only some of them, which could crash the game
- machine guns rolled for officers and Volkssturm men no longer go to another soldier, as those of the SS already didn't (switch)
- the Luftwaffe squads of a battle condition can carry a Fliegerfaust too (switch)
- a halftrack's second gun no longer turns on its own vehicles in the middle of a burst (switch)
- a barn, a workshop or a Magdeburg house can be fortified without stopping the game, and the fortified box car is drawn on its wagon. QuarterMaster did this until now
- smoke grenades, molotovs and Blendkorper no longer crash the game on a map without any craters or wrecks, and are as loud as they are near
- soldiers away from the screen no longer fall again and again on a slope (switch)
- with Hail Mary or Tactical Opportunity the special German squads are spread over the new length of the map too (switch)
- a destroyed M20 leaves its own wreck, not a Greyhound's
- a destroyed Stuart, Sherman, Greyhound or M20 throws all of its debris. One kind of piece replaced the one before it and flew at twice the speed or more
- the memorial, the Campaign Star and the Steam status name the Magdeburg Corridor
- Classic: letting go of the right Ctrl key ends assigning groups
- QuarterMaster's own map layers, prone weapons, stopped bullets and taller maps work fully beside SNAFU

## 0.2.5

- the workshop's cover and the Germans' melee skill no longer depend on the load order beside a mod that fixes the same. With SNAFU first and its switch off, that mod's fix was lost

## 0.2.4

- Classic: a retreat could end on the Campaign's Mission Successful page instead of Classic's result, and win your last mission again, with its xp and days
- Campaign: starting again on a map without decorations no longer moves its end to before the start, which won the mission at once (switch)

## 0.2.3

- only Garands ping and throw out their clip when they run empty, and guns a mod bases on them. Any gun that holds 8 rounds did, which a mod's pistols, rifles and shotguns can
- H-Hour brings its tanks: the switch is on now
- the switches that start off were checked again against the game's own notes and code. These start on now:
  - vehicles: Artillery Spares Close Vehicles, Classic Repairs Broken Parts, Fire Clears Open Vehicles, Heavy Hits Destroy at Once
  - weapons: Bazooka Men Use Their Rifle, Flamethrower Before Reloading, Satchels Reach Into Trenches, Scoped Garand Without a Bolt
  - soldiers: Hold Looted Contact Frags, Gunners Fire at Spotted Enemies
  - skills and loot: AI Soldiers Keep Intel, Every Soldier Spots Mines, Defensive Positions Use The Shovel
  - maps: No Bunkers at the Start Line, Equal Omaha Tank Traps
  - others: Veteran Ribbon, Ranger Tab in Classic, Only Shell Carriers Drop Shells (the small rounds of jeep, M20, ambulance and ZB60 have a switch of their own, off)
- Old Maps and New Maps change the spread of friendly artillery and air strikes by 10%, as their texts say (switch)
- a concrete bunker falls in three blasts. One could bring all of it down (switch)
- Secondary Duties and Butter Bar no longer cost all xp on D-Day, where the crate and the lieutenant never come (switch)
- the squad screen shows the real jam chance. It was ten times too high
- beside a mod that changes how soldiers are drawn, the game could crash when a 1st Division soldier fired a Leuchtpistole he had found, or a German who changed sides used a launcher

## 0.2.2

- long texts are no longer pressed together until they can't be read. They get smaller letters and more lines instead: decorations, perks, names, weapons, statistics and event ribbons
- Mazocore: a lone ally who waits in the trees joins once the squad reaches him. He stayed there for good (switch)
- men in a gap between fires no longer turn back and forth on the spot. 0.2.0 had cured most cases of this
- the armor that lands at Omaha could crash the game
- Classic: Germans no longer appear between your front line and the men behind it. A wave was measured from the last man who was spotted, which could be an officer at the rear. Classic Waves Stay Ahead is on now, and also covers the sniper blitz, the combined force and the assault on a squad that is too large (switch)
- new option, on at the start: Guns Follow Moving Vehicles. Main guns of both sides keep their aim on a vehicle that drives across their front, where they rarely got a shot off

## 0.2.1

- a sapper can fortify a workshop (switch)
- a workshop on a new map gives cover up to its walls. Men along the top and bottom walls had none (switch)
- the texts of a soldier's menu and of the bar also show over a vehicle or a man, not only over a house
- a private's promotion says Private First Class, not Private
- the gunner of a Pak 38, howitzer, M5, Nebelwerfer or Land Mattress turns with his gun instead of facing down the screen
- new option, off at the start: Scoped Garand Without a Bolt

## 0.2.0

Reports from five years of the game's bug channel, checked against Mud and Blood 1.0. All of it is fixes for the game as it is. Some change the balance: those are marked (switch) and can each be switched off in the options. Large changes and what the game may well mean are options that start off.

### Vehicles

- turret guns fire at vehicles to their right again (Shermans, Stuarts, M10s, Tigers and the rest) (switch)
- the Flak 30 fires again (switch)
- crewmen of a destroyed vehicle no longer appear far off the map and walk in from there
- only the vehicle a crewman enters says it is crewed, and only its booby trap goes off
- a man who mans a vehicle no longer springs the ambushes further up the map (switch)
- Partisan Sabotage also stops the motorcycle, Goliath and Panzer blitzes (switch)
- The Crucible no longer removes your own Stuart, jeep or supply truck (switch)
- hits from behind get through the armor of Tigers and Churchills, as they were meant to (switch)
- allied passengers and crews who are killed fall as Allies and no longer count as your kills
- a horse cart or gun that can no longer move says so, like every other vehicle
- calling an ambulance no longer announces an M10
- a Greyhound or M20 with one man left says he manned the gun, has its engine sound and follows group orders
- vehicles crossing the map on a road no longer slide sideways when their crew is shot
- a passenger takes the wheel of an Opel when its driver is shot, as in the FFI car (switch)
- tank traps and dragon's teeth always stop a tank in Classic and Trench (switch)
- vehicles that roll past the left edge of the map come back
- a called Stuart or jeep that leaves is announced again
- the .50, rocket launchers, small guns and horse carts no longer have a fuel tank or an engine that can be hit (switch)
- a .50 whose gun is destroyed says so, and a full repair makes it fire again (switch)
- no crew appears out of nothing beside a damaged naval gun (switch)
- the gunner of an abandoned German vehicle gets out even when the driver is gone (switch)
- the crews of the ZB60 and Flak 38 push their gun without the noise of a motorcycle
- the crew of a jeep gets out when it stands in a fire (switch)
- when a German vehicle cannot appear yet, another vehicle is no longer moved to its place
- a Wespe that changes its position moves itself, not the vehicle that came last (switch)
- a Weasel brings its supplies to your squad instead of driving to the Germans (switch)
- experienced engineers and sappers repair more with a toolbox, as announced (switch)
- an abandoned Stuart no longer keeps the officer from calling the next one (switch)
- horse carts can be heard, and the engine of a Weasel or Wespe that left the map falls silent
- a halftrack turned into an ambulance heals as often as an ambulance (switch)
- flamethrowers drive the enemy out of guns and open vehicles (switch)
- in Classic, crews driven out of a vehicle by gas stay under your control (switch)
- crews abandon a badly damaged tank rather than an undamaged one (switch)
- an AT mine hits the vehicle that sets it off (switch)
- vehicles at the Roer pick a bank and stay on it instead of zigzagging through the river (switch)
- wrecks no longer pile up below the map, where they kept blowing up and dropping men and loot
- the mortar halftrack no longer fires at vehicles that are already destroyed
- a wounded man finished off by a vehicle's machine gun leaves a body and is counted (switch)
- an officer blown apart by a vehicle's machine gun gives his experience (switch)
- the second machine gun of a halftrack no longer turns on its own men (switch)
- a .50 placed at the very top of the map fires
- a Nebelwerfer or Land Mattress without a crew no longer fires at vehicles (switch)
- a converted halftrack no longer takes in a gunner for, or fires, the machine gun it gave up (switch)
- an ambulance stops where you send it instead of driving back and forth
- M20 and Flak 30 no longer report a destroyed main gun while their only gun fires on (switch)
- a full repair no longer cancels a vehicle's recall or turns its turret round (switch)
- outside Classic, broken parts can be repaired even when the vehicle has lost no health (switch)
- the crew of a Pak 36 no longer loads shaped charges because of an abandoned vehicle nearby (switch)
- the crew of a Pak 36 leaves the gun when it stands in a fire, like the crews of the other guns (switch)
- Germans wait until the fire is out before they man a gun again (switch)
- choosing another shell for a howitzer no longer changes the one already in the air
- a howitzer or Land Mattress aimed above the edge of the map no longer freezes the game
- an abandoned Puma falls silent
- a Puma that is hit by an anti-tank round backs off, as it was meant to (switch)
- a horse cart has no view port that could be hit
- a horse cart unloads its men when a vehicle's burst just misses it (switch)
- an empty vehicle no longer reports that its crew is buttoned up
- dragon's teeth and tank traps are only broken by a vehicle that drives into them (switch)
- an air burst also hits the crew of a Pak 36 that has loaded a shaped charge (switch)
- air bursts also hit the crews of Wespe, Nebelwerfer and Flakpanzer (switch)
- the emplaced .50 damages light vehicles as the one on a jeep does (switch)
- in Classic, a Land Mattress finishes its move before it fires again (switch)
- the game no longer crashes when an anti-tank round disables an armored cannon emplacement
- an ambulance stops frangible bleeding only for men beside it (switch)
- a downed man far ahead no longer keeps you from placing a .50 cal or Bofors at your squad (switch)
- a called Stuart stays as much longer as the Hedgerow ribbon says, not twice that (switch)
- a standing StuG, Priest or towed gun turns to its target the short way (switch)
- a Pak 36 fires its shaped charge only at vehicles, within the range it loads it for (switch)
- a Nebelwerfer or Land Mattress whose main gun is inoperable stops firing (switch)
- bullets no longer button up a Goliath, which has no crew (switch)
- a passenger who is killed in a vehicle is gone from it and cannot be killed or get out again

### Weapons

- craters from TNT and satchel charges give cover, as those of B-17 bombs do (switch)
- explosives fell every tree and rock in reach instead of leaving every second one (switch)
- flamethrower men close in to where the flame reaches before they spray (switch)
- flamethrowers, extinguishers, back blast and vehicle sights no longer miss what is straight below them (switch)
- looted incendiary rounds work in the Campaign (switch)
- bounced grenades curve the same at every frame rate
- Luftwaffe soldiers can carry a Fliegerfaust (switch)
- a German who fires a Panzerfaust is spotted (switch)
- a man promoted to medic, signaller or officer with his anti-tank rifle set up keeps his own gun
- a gun bought or given to a man with his anti-tank rifle set up is no longer lost at his next step
- a weapon upgrade or a gun picked up while Scrounger runs is kept when it ends
- picking up an item with an anti-tank rifle set up no longer doubles the rifle (switch)
- an anti-tank rifle set up in the middle of a burst is aimed before it fires (switch)
- rifle grenades are only fired from guns that can fire them (switch)
- grenades and rifle grenades no longer hit the wall in front of the thrower in a workshop or a tobruk (switch)
- a jammed gun is cleared between missions (switch)
- magnum and armor piercing shots far away are no longer as loud as those nearby
- a man turns to his target before he fires the Leuchtpistole
- the flames stop when the flamethrower is used up (switch)
- bought AP rounds work, and looted armor piercing rounds also work against houses, walls, trenches and bunkers (switch)
- match grade ammunition adds 5% range instead of taking 5% away (switch)
- a near miss of an anti-tank rifle shakes the man it was meant for (switch)
- a mortarman with a friend right beside him uses his rifle instead of doing nothing (switch)
- incendiary rounds that miss can start a fire (switch)
- a bazooka man no longer stands idle because of a vehicle that is too far away to shoot at (switch)
- your snipers fire at spotted gun crews and vehicles as far away as at men (switch)
- Germans fire Panzerfausts at depots and HQ tents only when they can see them (switch)
- German mortars no longer fire at vehicles out of tents, trees and camouflage nets (switch)
- a machine gunner's burst no longer jumps to enemies who are dead or out of sight (switch)
- a gun that comes with a specialty while Scrounger runs is kept when it ends

### Soldiers

- commandos from crates and from Hasty Defense carry frags like all others (switch)
- a grenade throw is no longer broken off by the end of the soldier's last burst (switch)
- soldiers behind a set up anti-tank rifle or bipod can throw grenades and fire Panzerfausts and flares (switch)
- a burning soldier no longer finishes his throw or launcher shot (switch)
- men who burn to death count: Germans as kills, your own as casualties (switch)
- a German aiming a Panzerfaust no longer carries it on his back as well
- your men comment on enemies set alight by flamethrowers
- a man at an observation post finishes reloading and clearing a jam (switch)
- snipers in Classic's SS and Fallschirmjager blitzes stay snipers (switch)
- SS men in the Campaign and Trench get their machine guns and G43s themselves (switch)
- a man set on fire while reloading burns at once (switch)
- the game no longer crashes when a sapper's toolbox breaks while he sets a booby trap
- the game no longer crashes when a German who changed sides picks up a leaflet or fires a rocket launcher
- a Volkssturm man who changes sides no longer changes the age of another soldier
- a wound from frangible rounds no longer bleeds on in the next mission (switch)
- replacements arrive with a perk (switch)
- soldiers shoot at enemies they can see at the edge of trees and beside bare trees, instead of staring at them (switch)
- soldiers notice a hidden German right beside them (switch)
- soldiers who were on fire walk at their own speed again once it is out (switch)
- Germans and AI soldiers no longer waste their fire extinguisher while pinned, down or too far away (switch)
- Germans fire their flares at supply depots, and no longer throw grenades at one they stand beside (switch)
- soldiers with a bazooka or Panzerfaust fight infantry while an enemy vehicle is near but out of their sight (switch)
- German snipers aim at the most experienced soldier they see (switch)
- zombies no longer shoot at vehicles (switch)
- a German keeps his own aim after a fight hand to hand (switch)
- a panicking soldier runs back from where he stands, no longer forward to his last order (switch)
- a replacement is no longer hit by the burst that killed the soldier before him
- soldiers no longer turn and fire at the bottom of the map when their target was blown apart (switch)
- French soldiers caught in wire no longer shout in English
- panicking soldiers no longer stop to read leaflets (switch)
- H (hold) no longer stops a burning soldier (switch)
- an order given with Alt held no longer turns a soldier around who has since panicked or caught fire
- a man who fires a bazooka or a rifle grenade on your order stops for it (switch)
- zombies do not loot and do not use flamethrowers (switch)
- fires are not put out through walls (switch)
- a downed man who catches fire stays down (switch)
- a fire put out in mud gives the Bacon Strips too, and the medal's 50% to extinguish himself works (switch)
- men between two fires no longer spin on the spot instead of moving on, most often seen in Trench

### Skills

- a sapper's mine detector only finds mines within its range (switch)
- flamethrower and camouflage skills and a carried supply box end with the mission (switch)
- the smoke skill no longer uses up a looted smoke grenade (switch)
- a combat pioneer can carry up to five HE mines (switch)
- fortifying a place that cannot be fortified no longer uses up the skill (switch)
- field directives earned in an older version no longer crash the game when used
- Assassination works: the next hit in close combat does three times the damage (switch)
- a scout who observes can fire his flare, and an observer can throw grenades and fire launchers (switch)
- a skill chosen for a man who then falls is dropped, and no longer crashes the game when a replacement takes his place
- a radioman's bomb and artillery can be called once per cooldown (switch)
- calling a Stuart or jeep while one is still there costs no cooldown (switch)
- a downed man healed by Spirit of the 29th or morphine gets up (switch)
- Mark Target costs its cooldown only when a target is marked (switch)
- one Electronic Warfare station is enough for its 5% chance to reveal all enemies (switch)
- Counter Intelligence drops a support call on the Germans who made it (switch)

### Loot

- a click opens the crate you clicked, even with other loot around it
- German crates no longer vanish after 16 minutes, found or not (switch)
- supply drops land on the map (switch)
- hidden crates shown by an informant, an interrogation or intel count as found
- the crate of the Captured Weapons directive always lands on the map
- a fallen soldier drops his looted Fliegerfaust and contact frag (switch)
- AI soldiers no longer swap two items on the ground back and forth without a pause (switch)
- dead and downed soldiers no longer open crates or take guns
- a med kit or toolbox can no longer be used after it was put down (switch)
- an item thrown on the way to another one is no longer doubled (switch)
- intel about hidden supply crates gives their number instead of always 0
- Boys rifles from the Weasel and from crates opened by AI soldiers come loaded (switch)
- a fire extinguisher picked up while the last one still sprays is no longer lost (switch)
- a click on a gun on the ground takes that gun, also out of a pile, and sends a man who is too far away
- launchers and anti-tank rifles from the Loot Enthusiast perk come with rounds (switch)
- a Panzerschreck picked up by an AI soldier keeps its rocket (switch)
- the Johnson LMG can be found (switch)
- Germans at a supply depot can take everything on its list (switch)
- a German who takes an alarm kit from a supply depot gets one (switch)
- a new order to move cancels an order to pick something up (switch)

### Battle conditions

- small slips: the 222's destroyed gun is called by its name, and the tip about howitzers appears
- Motorized Infantry and Stray Cat bring their jeep or Stuart on D-Day too (switch)
- Standardization also takes the MG15 and the MP41 (switch)
- Butter Bar drawn after flanking has its lieutenant (there was none, and the mission gave 0 xp) (switch)
- the Voluntold card names the 1 to 5 xp it gives
- Tactical Advantage applies the new battle conditions once: no more endless or tiny maps, no doubled effects (switch)
- flanking away from K Rations or Warm Meal no longer changes the squad's health for good (switch)
- Tactical Advantage is locked after a retreat, as its text says (switch)
- Rear Echelon removes one German for each day behind, as its text says (switch)
- a counterattack no longer makes your own mortar men shell your own line (switch)
- Pinch Maneuver removes ten fortifications instead of nearly all (switch)
- Day of Defeat lowers the morale of the Germans (switch)
- Classic no longer follows battle conditions it does not show (switch)
- Air Superiority also stops German strafes in a counterattack (switch)
- a retreat after the link up was made costs no extra days (switch)
- Jägers left over from a finished campaign no longer come out of the sea on D-Day (switch)
- a new attempt under Maverick does not add three more planes (switch)
- Earned Trust doubles the morale loss from a casualty once, not again for every man nearby (switch)
- rain no longer puts out fires inside houses (switch)
- The Crucible leaves the Tiger of Tiger Hunt on the map (switch)
- The Crucible removes every German vehicle, not every second one (switch)
- men who arrive during a mission have the max health of K Rations or Warm Meal like the rest of the squad (switch)
- with Hail Mary or Tactical Opportunity the Germans are spread over the whole length of the map (switch)
- a Campaign save that waits for the D-Day landing on a later map starts on land
- Mazocore: howitzers, the supply guy, the lieutenant and other allies of a battle condition arrive with you instead of fighting alone far ahead (switch)

### Maps

- Aachen is built up to the finish when Hail Mary makes the map longer
- no enemy gun stands at the ramp of the landing craft on D-Day (switch)
- ambushes and barbed wire keep off the start line (switch)
- the concrete bunker of a Hard Case last stand blocks sight and takes as many hits as other concrete bunkers (switch)
- a bridge that clears a naval gun's bunker removes the gun too (switch)
- the cover of a dug position goes when the position is cleared away
- an engineer cuts the wire he stands in, not another one near it, and also wire that is not drawn
- German explosive charges disappear when they go off
- the first two maps of the Hürtgen forest are muddy and the first two of the Ardennes snowy, like the rest
- no trench can be dug in water (switch)

### Ribbons

- Germans blown apart by explosions and anti-tank rifles count for Urb's Anatomy
- guns that come with magnum rounds through a ribbon really have them (switch)
- the Special Operations ribbon (100 commandos) can be earned (switch)
- the ribbons for 500 and 1000 weapon upgrades are given (switch)
- Discipline, Moongrave and Remembrance survive a Campaign reset, and go with a Classic reset like the other Classic ribbons
- D-Day with Honor can be earned in every campaign, not only before the first man of the career has died (switch)
- the Aachen ribbons save days at their own chances (5, 10 and 20%); with Honor did nothing (switch)
- Ardenne with Merit brings its Sherman after a retreat (switch)
- the Brest ribbons give their explosion damage, instead of the Outskirts of Brest ribbons (switch)
- the Roer ribbons give the soldier who killed his morale back, not the dead German (switch)
- the Assault Ribbon's +3 rifle skill also goes to men called with TP (switch)
- the officer of a Grenadier blitz and officers called by an alarm kit give experience (they gave +0xp) (switch)
- an officer shot dead in his staff car shows his rank and gives his experience (switch)
- experience from Sarge promotes officers at once
- a Classic promotion shows the badge of the new rank in the menu, not always that of rank 12
- the Sapper Commendation says when it makes a construction free
- a replacement from the St-Lo ribbon no longer uses up one promised by the battle condition (switch)
- the text of Munchen-Gladbach with Merit says what it asks for
- the Allied strafing plane flies over its target wherever that is on the map
- the attempts at the Airborne Challenge survive a Campaign reset
- a grade nothing was scored for no longer turns into "nan%" in the reports
- the Field Artillery ribbon counts only Germans that artillery killed (switch)
- a sector's ribbon comes with its last map, not one earlier or later (switch)
- the Gallantry ribbon gives its xp in Trench (switch)
- failing the Airborne Challenge leaves bronze wings (switch)
- an Airborne Challenge continued later keeps its jump and its wings
- the Cologne ribbon can spare a fire extinguisher (switch)
- a man brought back with a med kit earns the Purple Heart, as with a medic (switch)

### Ribbon effects

- the Combat ribbon gives its +1 damage to all attacks (switch)
- with the Kyoto ribbon a destroyed tree has its 1% to drop an item (switch)
- with the Urb Anatomy ribbon medics heal 5% faster (switch)
- with the Victory ribbon a command ability can be ready again after 2 minutes instead of 30 (switch)
- the Ranger Grave ribbon can be earned and has its 10% to spare the shovel (switch)
- with the ShellShock ribbon enemy artillery and mortars drop one round less (switch)

### Trench

- a Trench rank comes when the shown experience is reached, not one point later (switch)
- field directives, which belong to Classic, can no longer be opened and spent by an invisible button in Trench
- the game no longer crashes when a German engineer disarms your satchel charge
- a supply depot at the first trench finds loot as rarely as its place says (switch)

### Interface

- long names of soldiers are no longer hidden behind the portrait
- Backspace also deselects vehicles
- the pillbox shows a preview while you choose its place
- vehicles called in Classic are announced by name
- air superiority reports an enemy plane instead of a V1 every time
- the Supply Drop card says that the number of items is a roll
- looted tracer rounds are shown on the soldier's card
- the Classic result page counts air strikes and burnt enemies
- pick-up messages use the items' proper names
- the MAS-36, Chauchat, Sten Mk VI, Johnson LMG, MG15, MP41, slam fired shotgun and PzB 39 have a description
- typing errors in the texts of the Panzerschreck, the Vickers and the M2 carbine
- a purchase still on the cursor when a game ends is not carried into the next one
- the preview of a tobruk shows its real place, size and direction
- the limit of ten days ahead of schedule is applied before the Campaign is saved, not after
- promoting an officer shows officers' insignia and ranks, not privates' and corporals'
- the victory screen shows the real day instead of D-Day +1
- the selection rectangle shows on the beach, on roads and on patches of ground
- the text of a soldier's skill, and of loot, also shows over a house
- Slugger shows its icon for the frag skill too
- the space in "Smith has retreated!!"
- after key 7 (select all) the men have their rings, and a click on one man selects only him
- a click while the camera moves hits the button under the pointer, not the one beside it
- announcements no longer cover each other: the older ones move up, and a repeated one replaces itself
- no more texts ("elapsed", "jam", "stun save", "picked up by", "Obstructed by") over Germans nobody has seen
- help tips and menu tooltips no longer run off the edge of the screen
- the pause also holds the sounds of planes, shells and voices, and they go on with the battle
- no tooltip of the minimap while the landing craft is still at sea
- the text of an alarm says that the second number is Allied troops
- no lone comma above emplacements and vehicles without a name
- some twenty spelling mistakes corrected
- the broom does not sweep up propaganda leaflets (switch)
- a second click on a portrait does not move the camera past the ends of the map (switch)
- after a war has ended, the graves of its dead no longer look freshly dug
- cooldowns and times show full minutes: 02:00 instead of 01:60
- Backspace can be held down while you rename a soldier
- planes are dark in night battles (switch)
- a shot at a vehicle no longer loads six pictures from disk

### Minor

- turrets can be heard turning again (switch)
- the turret of a vehicle without a target looks around (switch)
- the main menu no longer shows a new Campaign as 1 day behind (switch)
- with floating texts off, what intel and interrogations found is announced (switch)
- every roof under the pointer fades, not only the nearest (switch)
- "Detected by" shows once for a man, not once for each vehicle (switch)

### Options that start off

- H-Hour Brings Its Tanks: H-Hour puts one German and one Allied vehicle on the map. Off: it brings none, as in the game.
- No Bunkers at the Start Line: New maps have no German bunker, pillbox or naval gun within 1280 px of the start line.
- Equal Omaha Tank Traps: The one Omaha tank trap with 50% cover gives 40%, like all others. Off: it keeps its 50%.
- Every Soldier Spots Mines: Mines are spotted by each man on his own, not one every 10 seconds for the whole squad.
- Defensive Positions Use The Shovel: Building a defensive position in Classic uses up the shovel. Off: one shovel builds any number.
- Hold Looted Contact Frags: In Classic your men keep looted contact frags until you order the throw with a right click.
- Classic Waves Stay Ahead: Classic waves appear ahead of your most forward soldier, not of the last one who was spotted.
- Gunners Fire at Spotted Enemies: Machine gunners of both sides fire at spotted enemies up to 1280 px, as all others do, also at night.
- Bazooka Men Use Their Rifle: Classic: bazooka men fire their rifle while they wait for the next rocket.
- Flamethrower Before Reloading: A man with a flamethrower uses it on enemies close by before he reloads or unjams his rifle.
- Satchels Reach Into Trenches: No trench or other cover saves a man from a satchel charge that goes off right beside him.
- Artillery Spares Close Vehicles: Howitzers, Wespes and rocket launchers fire at vehicles only beyond 2000 px, as they do at men.
- Goliaths Go Off at Once: A Goliath with an enemy in its blast goes off at once. Off: it waits for a chance, and may drive on.
- Blocked Tanks Push Nobody: An Allied vehicle too close to fire leaves the other one alone. Off: each try shifts the other's course.
- Classic Repairs Broken Parts: In Classic, repairing a vehicle to full health mends its broken parts too. Off: they stay broken.
- Fire Clears Open Vehicles: Fire also drives crews out of halftracks, 222, Flakpanzer, howitzers and Nebelwerfer. Off: they stay.
- Heavy Hits Destroy at Once: A direct hit by a howitzer shell, AT mine or precision shell destroys a vehicle at once half the time.
- Keener Only for Won Missions: The Keener achievement (all four grades at A) is only given for a mission you won.
- Raider Medal for Night Wins: The Raider Medal counts night missions a soldier won, not every start and retry of one.
- Only Shell Carriers Drop Shells: Wrecks of vehicles that carry no shells leave none behind. Off: jeeps and halftracks do too.
- Ranger Tab in Classic: In Classic, the panel of a soldier under the pointer shows a tab if he has had Ranger Training.
- Veteran Ribbon: Kill 1000 enemies, up to +10 damage to all attacks. Starts off, as it is strong.
- the fixes of the Sdkfz 222, the perks at the landing and the looted Leuchtpistole have a switch too

## 0.1.2

- the squad keeps its perks when the Campaign starts over (NG+, or after a lost war)
- a Leuchtpistole picked up by a German or an allied AI soldier keeps its shots, and he can fire it
- Mazocore: promoting Sarge after taking charge of him no longer crashes the game; he picks a speciality like the others
- Sarge can fire flares, the Leuchtpistole and a mortar without crashing the game
- option AI Soldiers Keep Intel, off by default: intel picked up by a German or an allied AI soldier stays intel in place of an alarm kit

## 0.1.1

- fixed name for the mod browser

## 0.1.0

- the Sdkfz 222 armored car fires its 20 mm cannon again
