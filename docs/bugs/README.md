# Bugs fixed by SNAFU

347 bugs of Mud and Blood 1.0a, by topic. Each one links to its entry: the file, line and function, the game's code, the code it should have, and why it is a bug. Press Ctrl+F to search this page.

Option is the switch the fix has in the game, listed with what it does in [Options](../OPTIONS.md). Without one the fix is always on. The few marked QuarterMaster are fixed by the loader itself.

| Topic | Bugs | Page |
|---|---|---|
| [Crashes and freezes](#crashes-and-freezes) | 14 | [01-crashes-and-freezes.md](01-crashes-and-freezes.md) |
| [Vehicles](#vehicles) | 81 | [02-vehicles.md](02-vehicles.md) |
| [Weapons](#weapons) | 35 | [03-weapons.md](03-weapons.md) |
| [Soldiers](#soldiers) | 41 | [04-soldiers.md](04-soldiers.md) |
| [Skills](#skills) | 16 | [05-skills.md](05-skills.md) |
| [Loot](#loot) | 22 | [06-loot.md](06-loot.md) |
| [Battle conditions](#battle-conditions) | 29 | [07-battle-conditions.md](07-battle-conditions.md) |
| [Maps](#maps) | 16 | [08-maps.md](08-maps.md) |
| [Ribbons and medals](#ribbons-and-medals) | 37 | [09-ribbons-and-medals.md](09-ribbons-and-medals.md) |
| [Interface and texts](#interface-and-texts) | 52 | [10-interface-and-texts.md](10-interface-and-texts.md) |
| [Trench and Mazocore](#trench-and-mazocore) | 4 | [11-trench-and-mazocore.md](11-trench-and-mazocore.md) |

## Crashes and freezes

| Bug | File | Option |
|---|---|---|
| [Promoting Sarge crashes the game](01-crashes-and-freezes.md#promoting-sarge-crashes-the-game) | `urb_engine.lua` |  |
| [Sarge crashes the game when he fires a flare, a Leuchtpistole or a mortar](01-crashes-and-freezes.md#sarge-crashes-the-game-when-he-fires-a-flare-a-leuchtpistole-or-a-mortar) | `main.lua` |  |
| [A howitzer or Land Mattress can freeze the game](01-crashes-and-freezes.md#a-howitzer-or-land-mattress-can-freeze-the-game) | `urb_engine.lua` |  |
| [The game crashes when a toolbox breaks while a sapper sets a booby trap](01-crashes-and-freezes.md#the-game-crashes-when-a-toolbox-breaks-while-a-sapper-sets-a-booby-trap) | `urb_engine.lua` |  |
| [The game crashes when a German who changed sides reads a leaflet or fires a rocket launcher](01-crashes-and-freezes.md#the-game-crashes-when-a-german-who-changed-sides-reads-a-leaflet-or-fires-a-rocket-launcher) | `drawFiles.lua` |  |
| [The game crashes when an anti-tank round hits an armored cannon emplacement](01-crashes-and-freezes.md#the-game-crashes-when-an-anti-tank-round-hits-an-armored-cannon-emplacement) | `vehicleEngine.lua` |  |
| [Field directives from an older version crash the game when used](01-crashes-and-freezes.md#field-directives-from-an-older-version-crash-the-game-when-used) | `directives.lua` |  |
| [A skill picked for a man who then dies can crash the game](01-crashes-and-freezes.md#a-skill-picked-for-a-man-who-then-dies-can-crash-the-game) | `main.lua` |  |
| [The game crashes when a German engineer disarms your satchel charge](01-crashes-and-freezes.md#the-game-crashes-when-a-german-engineer-disarms-your-satchel-charge) | `ai.lua` |  |
| [The armor on Omaha can crash the game or change the wrong vehicle](01-crashes-and-freezes.md#the-armor-on-omaha-can-crash-the-game-or-change-the-wrong-vehicle) | `urb_engine.lua` |  |
| [Fortifying a barn or a Magdeburg house crashes the game](01-crashes-and-freezes.md#fortifying-a-barn-or-a-magdeburg-house-crashes-the-game) | `main.lua` |  |
| [Without Steam the game closes without a message](01-crashes-and-freezes.md#without-steam-the-game-closes-without-a-message) | `main.lua` | in QuarterMaster |
| [A machine gunner who has lost all his targets can crash the game](01-crashes-and-freezes.md#a-machine-gunner-who-has-lost-all-his-targets-can-crash-the-game) | `urb_engine.lua` | in QuarterMaster |
| [Smoke grenades and molotovs can crash the game on a map without craters or wrecks](01-crashes-and-freezes.md#smoke-grenades-and-molotovs-can-crash-the-game-on-a-map-without-craters-or-wrecks) | `urb_engine.lua` |  |

## Vehicles

| Bug | File | Option |
|---|---|---|
| [The Sdkfz 222 never fires its gun](02-vehicles.md#the-sdkfz-222-never-fires-its-gun) | `urb_engine.lua` | Sdkfz 222 Fires |
| [Turrets never fire their main gun at a vehicle to their right](02-vehicles.md#turrets-never-fire-their-main-gun-at-a-vehicle-to-their-right) | `urb_engine.lua` | Turret Guns Fire to the Right |
| [Main guns rarely fire at a vehicle that drives across](02-vehicles.md#main-guns-rarely-fire-at-a-vehicle-that-drives-across) | `ai.lua` | Guns Follow Moving Vehicles |
| [The Flak 30 never fires](02-vehicles.md#the-flak-30-never-fires) | `ai.lua` | Flak 30 Fires |
| [The gunner of a Pak 38, howitzer, M5 or rocket launcher doesn't turn with his gun](02-vehicles.md#the-gunner-of-a-pak-38-howitzer-m5-or-rocket-launcher-doesnt-turn-with-his-gun) | `ai.lua` |  |
| [Crewmen of a destroyed vehicle walk in from far off the map](02-vehicles.md#crewmen-of-a-destroyed-vehicle-walk-in-from-far-off-the-map) | `urb_engine.lua` |  |
| [One crewman boards a vehicle and other vehicles say they are crewed too](02-vehicles.md#one-crewman-boards-a-vehicle-and-other-vehicles-say-they-are-crewed-too) | `ai.lua` |  |
| [A man who boards a vehicle can set off every ambush on the map](02-vehicles.md#a-man-who-boards-a-vehicle-can-set-off-every-ambush-on-the-map) | `ai.lua` | Boarding Springs No Ambush |
| [Partisan Sabotage doesn't stop all motorcycle, Goliath and Panzer attacks](02-vehicles.md#partisan-sabotage-doesnt-stop-all-motorcycle-goliath-and-panzer-attacks) | `mnb2.lua` | Sabotage Stops All Blitzes |
| [The Crucible removes your own Stuart, jeep or supply truck](02-vehicles.md#the-crucible-removes-your-own-stuart-jeep-or-supply-truck) | `urb_engine.lua` | The Crucible Spares Vehicles |
| [Tigers and Churchills deflect hits from behind](02-vehicles.md#tigers-and-churchills-deflect-hits-from-behind) | `urb_engine.lua` | Tigers Weak From Behind |
| [Killed Allied passengers and crews turn into dead Germans and count as your kills](02-vehicles.md#killed-allied-passengers-and-crews-turn-into-dead-germans-and-count-as-your-kills) | `urb_engine.lua` |  |
| [A horse cart or gun that can no longer move doesn't tell you](02-vehicles.md#a-horse-cart-or-gun-that-can-no-longer-move-doesnt-tell-you) | `vehicleEngine.lua` |  |
| [Calling an ambulance announces an M10](02-vehicles.md#calling-an-ambulance-announces-an-m10) | `urb_engine.lua` |  |
| [A Greyhound or M20 with only a gunner is silent and ignores group orders](02-vehicles.md#a-greyhound-or-m20-with-only-a-gunner-is-silent-and-ignores-group-orders) | `localisation.lua`, `ai.lua`, `urb_engine.lua`, `main.lua` |  |
| [German vehicles on a road slide sideways off the map when their crew is shot](02-vehicles.md#german-vehicles-on-a-road-slide-sideways-off-the-map-when-their-crew-is-shot) | `ai.lua` |  |
| [Passengers of an Opel never take the wheel when the driver is shot](02-vehicles.md#passengers-of-an-opel-never-take-the-wheel-when-the-driver-is-shot) | `urb_engine.lua` | Opel Passengers Take the Wheel |
| [Tanks often crush tank traps and dragon's teeth without being stopped](02-vehicles.md#tanks-often-crush-tank-traps-and-dragons-teeth-without-being-stopped) | `ai.lua` | Tank Traps Always Stop Tanks |
| [Vehicles that roll past the left edge of the map don't come back](02-vehicles.md#vehicles-that-roll-past-the-left-edge-of-the-map-dont-come-back) | `urb_engine.lua` |  |
| [A called Stuart or jeep leaves without the "is off your AO" message](02-vehicles.md#a-called-stuart-or-jeep-leaves-without-the-is-off-your-ao-message) | `urb_engine.lua` |  |
| [The .50, small guns and horse carts can get an engine or fuel tank hit](02-vehicles.md#the-50-small-guns-and-horse-carts-can-get-an-engine-or-fuel-tank-hit) | `vehicleTraits.lua` | Guns Have No Engine |
| [A destroyed .50 doesn't tell you, and a full repair doesn't bring its gun back](02-vehicles.md#a-destroyed-50-doesnt-tell-you-and-a-full-repair-doesnt-bring-its-gun-back) | `vehicleEngine.lua`, `urb_engine.lua` | .50 Destroyed and Repaired |
| [A crew appears out of nothing beside a damaged naval gun](02-vehicles.md#a-crew-appears-out-of-nothing-beside-a-damaged-naval-gun) | `vehicleEngine.lua` | No Crew Out of the Naval Gun |
| [The gunner of an abandoned German vehicle disappears when the driver is dead](02-vehicles.md#the-gunner-of-an-abandoned-german-vehicle-disappears-when-the-driver-is-dead) | `vehicleEngine.lua` | German Gunners Bail Out Too |
| [The ZB60 and Flak 38 sound like a motorcycle when their crew pushes them](02-vehicles.md#the-zb60-and-flak-38-sound-like-a-motorcycle-when-their-crew-pushes-them) | `ai.lua` |  |
| [The crew of a jeep stays in it when it stands in a fire](02-vehicles.md#the-crew-of-a-jeep-stays-in-it-when-it-stands-in-a-fire) | `urb_engine.lua` | Jeep Crews Leave a Fire |
| [Your own vehicle can suddenly be moved to a road at the edge of the map](02-vehicles.md#your-own-vehicle-can-suddenly-be-moved-to-a-road-at-the-edge-of-the-map) | `urb_engine.lua`, `bcChecks.lua`, `ai.lua` |  |
| [A Wespe that changes position sends another vehicle away, even yours](02-vehicles.md#a-wespe-that-changes-position-sends-another-vehicle-away-even-yours) | `ai.lua` | Wespe Moves Itself |
| [A Weasel drives its supplies to the Germans](02-vehicles.md#a-weasel-drives-its-supplies-to-the-germans) | `ai.lua` | Weasel Finds Your Squad |
| [Experienced engineers and sappers don't repair more with a toolbox](02-vehicles.md#experienced-engineers-and-sappers-dont-repair-more-with-a-toolbox) | `main.lua` | Engineers Repair by Experience |
| [An abandoned Stuart keeps you from calling a new one](02-vehicles.md#an-abandoned-stuart-keeps-you-from-calling-a-new-one) | `urb_engine.lua` | Abandoned Stuart Frees the Call |
| [Horse carts are silent, and a Weasel or Wespe is still heard after it left the map](02-vehicles.md#horse-carts-are-silent-and-a-weasel-or-wespe-is-still-heard-after-it-left-the-map) | `urb_engine.lua` |  |
| [The destroyed gun of a Sdkfz 222 or Flakpanzer is called a coax](02-vehicles.md#the-destroyed-gun-of-a-sdkfz-222-or-flakpanzer-is-called-a-coax) | `vehicleEngine.lua` |  |
| [A halftrack turned into an ambulance hardly ever heals](02-vehicles.md#a-halftrack-turned-into-an-ambulance-hardly-ever-heals) | `ai.lua` | Halftrack Ambulance Heals |
| [Flamethrowers don't drive crews out of guns and open vehicles](02-vehicles.md#flamethrowers-dont-drive-crews-out-of-guns-and-open-vehicles) | `ai.lua`, `urb_engine.lua` | Flamethrowers Drive Out Crews |
| [In Classic you lose control of a crew that gas drives out of its vehicle](02-vehicles.md#in-classic-you-lose-control-of-a-crew-that-gas-drives-out-of-its-vehicle) | `urb_engine.lua` | Gassed Crews Stay Under Control |
| [Crews abandon an undamaged tank more often than a badly damaged one](02-vehicles.md#crews-abandon-an-undamaged-tank-more-often-than-a-badly-damaged-one) | `vehicleEngine.lua` | Crews Leave Damaged Tanks First |
| [Vehicles drive over an anti-tank mine and nothing happens to them](02-vehicles.md#vehicles-drive-over-an-anti-tank-mine-and-nothing-happens-to-them) | `urb_engine.lua` | AT Mines Hit What Sets Them Off |
| [Vehicles zigzag through the river at the Roer](02-vehicles.md#vehicles-zigzag-through-the-river-at-the-roer) | `ai.lua` | Vehicles Keep Their Roer Bank |
| [Wrecks pile up off the map and blow up again and again](02-vehicles.md#wrecks-pile-up-off-the-map-and-blow-up-again-and-again) | `urb_engine.lua` |  |
| [The mortar halftrack fires at vehicles that are already destroyed](02-vehicles.md#the-mortar-halftrack-fires-at-vehicles-that-are-already-destroyed) | `ai.lua` |  |
| [A wounded man killed by a vehicle's machine gun leaves no body and isn't counted](02-vehicles.md#a-wounded-man-killed-by-a-vehicles-machine-gun-leaves-no-body-and-isnt-counted) | `urb_engine.lua` | Vehicle MG Kills Are Counted |
| [An officer blown apart by a vehicle's machine gun gives no experience](02-vehicles.md#an-officer-blown-apart-by-a-vehicles-machine-gun-gives-no-experience) | `urb_engine.lua` | Blown Apart Officers Give XP |
| [The second machine gun of a halftrack shoots at its own side](02-vehicles.md#the-second-machine-gun-of-a-halftrack-shoots-at-its-own-side) | `urb_engine.lua` | Halftracks Spare Friends |
| [A .50 placed at the very top of the map never fires](02-vehicles.md#a-50-placed-at-the-very-top-of-the-map-never-fires) | `mnb2.lua` |  |
| [A Nebelwerfer or Land Mattress without a crew fires at vehicles](02-vehicles.md#a-nebelwerfer-or-land-mattress-without-a-crew-fires-at-vehicles) | `ai.lua` | Rocket Launchers Need a Crew |
| [Howitzers, Wespes and rocket launchers shell vehicles right next to them](02-vehicles.md#howitzers-wespes-and-rocket-launchers-shell-vehicles-right-next-to-them) | `ai.lua` | Artillery Spares Close Vehicles |
| [A converted halftrack still fires the machine gun it no longer has](02-vehicles.md#a-converted-halftrack-still-fires-the-machine-gun-it-no-longer-has) | `ai.lua`, `urb_engine.lua` | Converted Halftrack Has No MG |
| [An ambulance drives back and forth instead of stopping where you send it](02-vehicles.md#an-ambulance-drives-back-and-forth-instead-of-stopping-where-you-send-it) | `ai.lua` |  |
| [The M20 and the Flak 30 report a destroyed main gun but keep firing](02-vehicles.md#the-m20-and-the-flak-30-report-a-destroyed-main-gun-but-keep-firing) | `vehicleEngine.lua` | M20 and Flak 30 Main Gun |
| [A full repair gives a vehicle its whole time on the field again and turns its turret](02-vehicles.md#a-full-repair-gives-a-vehicle-its-whole-time-on-the-field-again-and-turns-its-turret) | `urb_engine.lua` | Repair Keeps the Recall |
| [A toolbox can't repair broken parts if the vehicle has full health](02-vehicles.md#a-toolbox-cant-repair-broken-parts-if-the-vehicle-has-full-health) | `main.lua`, `urb_engine.lua` | Repair Broken Parts Any Time |
| [The crew of a Pak 36 loads a shaped charge because of an empty vehicle](02-vehicles.md#the-crew-of-a-pak-36-loads-a-shaped-charge-because-of-an-empty-vehicle) | `urb_engine.lua` | Pak 36 Ignores Empty Vehicles |
| [The crew of a Pak 36 stays at the gun when it stands in a fire](02-vehicles.md#the-crew-of-a-pak-36-stays-at-the-gun-when-it-stands-in-a-fire) | `urb_engine.lua` | Fire Drives Off Pak 36 Crews |
| [Germans keep climbing back into a burning gun](02-vehicles.md#germans-keep-climbing-back-into-a-burning-gun) | `urb_engine.lua`, `ai.lua` | No Manning a Burning Gun |
| [Picking another howitzer shell changes the one already in the air](02-vehicles.md#picking-another-howitzer-shell-changes-the-one-already-in-the-air) | `urb_engine.lua` |  |
| [You can hear the engine of a Puma that has no crew left](02-vehicles.md#you-can-hear-the-engine-of-a-puma-that-has-no-crew-left) | `urb_engine.lua` |  |
| [A Puma doesn't back off when an anti-tank round hits it](02-vehicles.md#a-puma-doesnt-back-off-when-an-anti-tank-round-hits-it) | `vehicleEngine.lua` | Hit Puma Backs Off |
| [A horse cart can get its view port hit](02-vehicles.md#a-horse-cart-can-get-its-view-port-hit) | `vehicleEngine.lua` |  |
| [A horse cart doesn't unload its men when a burst just misses it](02-vehicles.md#a-horse-cart-doesnt-unload-its-men-when-a-burst-just-misses-it) | `urb_engine.lua` | Near Misses Unload Horse Carts |
| [An empty vehicle reports that its crew is buttoned up](02-vehicles.md#an-empty-vehicle-reports-that-its-crew-is-buttoned-up) | `vehicleEngine.lua` |  |
| [Dragon's teeth and tank traps break when a parked vehicle stands near them](02-vehicles.md#dragons-teeth-and-tank-traps-break-when-a-parked-vehicle-stands-near-them) | `urb_engine.lua` | Tank Traps Break When Driven In |
| [An air burst never hits the crew of a Pak 36 with a shaped charge loaded](02-vehicles.md#an-air-burst-never-hits-the-crew-of-a-pak-36-with-a-shaped-charge-loaded) | `urb_engine.lua` | Air Bursts Hit All Pak 36 Crews |
| [Air bursts never hit the crews of the Wespe, the Nebelwerfer and the Flakpanzer](02-vehicles.md#air-bursts-never-hit-the-crews-of-the-wespe-the-nebelwerfer-and-the-flakpanzer) | `urb_engine.lua` | Air Bursts Hit More Open Vehicles |
| [The .50 emplacement does no damage to light vehicles](02-vehicles.md#the-50-emplacement-does-no-damage-to-light-vehicles) | `vehicleEngine.lua` | Emplaced .50 Damages Vehicles |
| [In Classic, a Land Mattress forgets where you sent it when it sees a target](02-vehicles.md#in-classic-a-land-mattress-forgets-where-you-sent-it-when-it-sees-a-target) | `ai.lua` | Land Mattress Finishes Its Move |
| [An ambulance stops frangible bleeding for men anywhere on the map](02-vehicles.md#an-ambulance-stops-frangible-bleeding-for-men-anywhere-on-the-map) | `ai.lua` | Ambulances Stop Bleeding Nearby |
| [A downed man far ahead stops you from placing a .50 or a Bofors near your squad](02-vehicles.md#a-downed-man-far-ahead-stops-you-from-placing-a-50-or-a-bofors-near-your-squad) | `main.lua`, `urb_engine.lua` | Downed Men Are Not the Front |
| [A Goliath stands next to its target without going off](02-vehicles.md#a-goliath-stands-next-to-its-target-without-going-off) | `ai.lua` | Goliaths Go Off at Once (starts off) |
| [An Allied vehicle that is too close to another one keeps pushing it around](02-vehicles.md#an-allied-vehicle-that-is-too-close-to-another-one-keeps-pushing-it-around) | `urb_engine.lua` | Blocked Tanks Push Nobody (starts off) |
| [The Hedgerow ribbon counts twice for a Stuart you call in](02-vehicles.md#the-hedgerow-ribbon-counts-twice-for-a-stuart-you-call-in) | `urb_engine.lua` | Hedgerow Ribbon Counts Once |
| [A standing StuG, Priest or towed gun turns the long way around to its target](02-vehicles.md#a-standing-stug-priest-or-towed-gun-turns-the-long-way-around-to-its-target) | `ai.lua` | Body Guns Turn the Short Way |
| [In Classic, broken parts stay broken after a full repair](02-vehicles.md#in-classic-broken-parts-stay-broken-after-a-full-repair) | `classicRepairs.lua`, `vehicleEngine.lua` | Classic Repairs Broken Parts |
| [A Pak 36 wastes its shaped charge on infantry](02-vehicles.md#a-pak-36-wastes-its-shaped-charge-on-infantry) | `ai.lua` | Pak 36 Saves Its Big Charge |
| [The crews of some open vehicles stay in the flames](02-vehicles.md#the-crews-of-some-open-vehicles-stay-in-the-flames) | `urb_engine.lua` | Fire Clears Open Vehicles |
| [A Nebelwerfer or Land Mattress keeps firing after its main gun is destroyed](02-vehicles.md#a-nebelwerfer-or-land-mattress-keeps-firing-after-its-main-gun-is-destroyed) | `urb_engine.lua` | Broken Launchers Stop Firing |
| [Bullets button up a Goliath, which has no crew](02-vehicles.md#bullets-button-up-a-goliath-which-has-no-crew) | `vehicleEngine.lua` | Bullets Do Not Button Goliaths |
| [A dead passenger stays in the vehicle and can be killed again](02-vehicles.md#a-dead-passenger-stays-in-the-vehicle-and-can-be-killed-again) | `urb_engine.lua` |  |
| [Howitzers, anti-tank mines and precision shells never destroy a vehicle at once](02-vehicles.md#howitzers-anti-tank-mines-and-precision-shells-never-destroy-a-vehicle-at-once) | `urb_engine.lua` | Heavy Hits Destroy at Once |
| [A destroyed M20 leaves the wreck of a Greyhound](02-vehicles.md#a-destroyed-m20-leaves-the-wreck-of-a-greyhound) | `urb_engine.lua` |  |
| [A piece of debris is thrown twice in place of a new one](02-vehicles.md#a-piece-of-debris-is-thrown-twice-in-place-of-a-new-one) | `urb_engine.lua` |  |

## Weapons

| Bug | File | Option |
|---|---|---|
| [TNT and satchel charges leave a crater that gives no cover](03-weapons.md#tnt-and-satchel-charges-leave-a-crater-that-gives-no-cover) | `urb_engine.lua` | TNT Craters Give Cover |
| [Explosives leave every second tree and rock standing](03-weapons.md#explosives-leave-every-second-tree-and-rock-standing) | `particlesSystem.lua`, `urb_engine.lua` | Blasts Fell All Trees |
| [Flamethrower men spray at enemies the flame can't reach](03-weapons.md#flamethrower-men-spray-at-enemies-the-flame-cant-reach) | `ai.lua` | Flamethrowers Close In |
| [Flamethrowers and vehicle sights miss enemies straight below them](03-weapons.md#flamethrowers-and-vehicle-sights-miss-enemies-straight-below-them) | `urb_engine.lua` | No Blind Spot Straight Down |
| [Looted incendiary rounds do nothing in the Campaign](03-weapons.md#looted-incendiary-rounds-do-nothing-in-the-campaign) | `urb_engine.lua` | Looted Incendiary Rounds |
| [Bounced grenades spin faster the higher your frame rate is](03-weapons.md#bounced-grenades-spin-faster-the-higher-your-frame-rate-is) | `particlesSystem.lua` |  |
| [Luftwaffe soldiers never carry a Fliegerfaust](03-weapons.md#luftwaffe-soldiers-never-carry-a-fliegerfaust) | `ai.lua` | Luftwaffe Fliegerfausts |
| [A German who fires a Panzerfaust is not spotted](03-weapons.md#a-german-who-fires-a-panzerfaust-is-not-spotted) | `ai.lua` | Panzerfausts Reveal the Shooter |
| [Promoting a man with his anti-tank rifle set up can lose his own gun](03-weapons.md#promoting-a-man-with-his-anti-tank-rifle-set-up-can-lose-his-own-gun) | `urb_engine.lua` |  |
| [A gun bought for a man with his anti-tank rifle set up is lost when he moves](03-weapons.md#a-gun-bought-for-a-man-with-his-anti-tank-rifle-set-up-is-lost-when-he-moves) | `urb_engine.lua` |  |
| [A weapon upgrade is lost when Scrounger ends](03-weapons.md#a-weapon-upgrade-is-lost-when-scrounger-ends) | `urb_engine.lua` |  |
| [Picking up an item with an anti-tank rifle set up gives you two rifles](03-weapons.md#picking-up-an-item-with-an-anti-tank-rifle-set-up-gives-you-two-rifles) | `mnb2.lua` | No Doubled Anti-Tank Rifles |
| [An anti-tank rifle set up during a burst fires at once, without aiming](03-weapons.md#an-anti-tank-rifle-set-up-during-a-burst-fires-at-once-without-aiming) | `main.lua` | Anti-Tank Rifles Aim First |
| [Men in Classic fire rifle grenades from a Sten or a Vickers](03-weapons.md#men-in-classic-fire-rifle-grenades-from-a-sten-or-a-vickers) | `ai.lua` | Rifle Grenades Need a Rifle |
| [Grenades thrown from a workshop or a Tobruk hit its own wall](03-weapons.md#grenades-thrown-from-a-workshop-or-a-tobruk-hit-its-own-wall) | `urb_engine.lua` | Grenades Leave Workshops |
| [A jammed gun is still jammed in the next mission](03-weapons.md#a-jammed-gun-is-still-jammed-in-the-next-mission) | `bcChecks.lua` | Jams End With the Mission |
| [Guns that are not Garands ping and throw out a Garand clip](03-weapons.md#guns-that-are-not-garands-ping-and-throw-out-a-garand-clip) | `urb_engine.lua`, `ai.lua` |  |
| [Magnum and armor piercing shots far away are as loud as those close by](03-weapons.md#magnum-and-armor-piercing-shots-far-away-are-as-loud-as-those-close-by) | `urb_engine.lua` |  |
| [A man fires the Leuchtpistole without turning to his target first](03-weapons.md#a-man-fires-the-leuchtpistole-without-turning-to-his-target-first) | `main.lua` |  |
| [Flames keep coming out of the rifle after the flamethrower is used up](03-weapons.md#flames-keep-coming-out-of-the-rifle-after-the-flamethrower-is-used-up) | `urb_engine.lua` | Flames End With the Fuel |
| [AP rounds bought in Classic do nothing](03-weapons.md#ap-rounds-bought-in-classic-do-nothing) | `urb_engine.lua` | Armor Piercing Rounds Work |
| [Match grade ammo takes away 5% range instead of adding it](03-weapons.md#match-grade-ammo-takes-away-5-range-instead-of-adding-it) | `urb_engine.lua` | Match Rounds Reach Further |
| [A near miss from an anti-tank rifle doesn't scare anybody](03-weapons.md#a-near-miss-from-an-anti-tank-rifle-doesnt-scare-anybody) | `urb_engine.lua` | Anti-Tank Near Misses Scare |
| [A mortarman next to a friend does nothing at all](03-weapons.md#a-mortarman-next-to-a-friend-does-nothing-at-all) | `ai.lua` | Mortarmen Use Their Rifle |
| [Incendiary rounds that miss never start a fire](03-weapons.md#incendiary-rounds-that-miss-never-start-a-fire) | `urb_engine.lua` | Incendiary Misses Start Fires |
| [A bazooka man does nothing because of a vehicle he can't see yet](03-weapons.md#a-bazooka-man-does-nothing-because-of-a-vehicle-he-cant-see-yet) | `urb_engine.lua` | Bazookas Ignore Far Vehicles |
| [Bazooka men don't use their rifle while they wait for the next rocket](03-weapons.md#bazooka-men-dont-use-their-rifle-while-they-wait-for-the-next-rocket) | `urb_engine.lua`, `ai.lua` | Bazooka Men Use Their Rifle |
| [The Scoped Garand is a bolt action](03-weapons.md#the-scoped-garand-is-a-bolt-action) | `weapons.lua`, `ai.lua`, `urb_engine.lua` | Scoped Garand Without a Bolt |
| [A man with a flamethrower reloads his rifle while the enemy stands in front of him](03-weapons.md#a-man-with-a-flamethrower-reloads-his-rifle-while-the-enemy-stands-in-front-of-him) | `ai.lua` | Flamethrower Before Reloading |
| [Snipers don't shoot at far away guns and vehicles, even when they are spotted](03-weapons.md#snipers-dont-shoot-at-far-away-guns-and-vehicles-even-when-they-are-spotted) | `ai.lua` | Snipers Reach Spotted Guns |
| [Germans fire Panzerfausts at depots and HQ tents they can't see](03-weapons.md#germans-fire-panzerfausts-at-depots-and-hq-tents-they-cant-see) | `ai.lua` | Panzerfausts Need to See Supplies |
| [German mortars fire at vehicles from inside tents and under trees](03-weapons.md#german-mortars-fire-at-vehicles-from-inside-tents-and-under-trees) | `ai.lua` | No Mortar Fire Under Cover |
| [A machine gunner's burst jumps to dead men and men he can't see](03-weapons.md#a-machine-gunners-burst-jumps-to-dead-men-and-men-he-cant-see) | `urb_engine.lua` | Bursts Stay on Living Targets |
| [The gun of a new specialty is lost when Scrounger ends](03-weapons.md#the-gun-of-a-new-specialty-is-lost-when-scrounger-ends) | `urb_engine.lua` |  |
| [A satchel charge doesn't hurt a pinned man right next to it](03-weapons.md#a-satchel-charge-doesnt-hurt-a-pinned-man-right-next-to-it) | `urb_engine.lua` | Satchels Reach Into Trenches |

## Soldiers

| Bug | File | Option |
|---|---|---|
| [Your squad loses its perks when the Campaign starts over](04-soldiers.md#your-squad-loses-its-perks-when-the-campaign-starts-over) | `urb_engine.lua` | Perks Survive the Landing |
| [Commandos from crates and Hasty Defense have no frags](04-soldiers.md#commandos-from-crates-and-hasty-defense-have-no-frags) | `mnb2.lua` | Commandos Carry Frags |
| [A soldier who has just fired a burst can lose the grenade throw he starts](04-soldiers.md#a-soldier-who-has-just-fired-a-burst-can-lose-the-grenade-throw-he-starts) | `urb_engine.lua` | Throws Are Not Cut Off |
| [Soldiers behind an anti-tank rifle or a bipod can't throw grenades or fire launchers](04-soldiers.md#soldiers-behind-an-anti-tank-rifle-or-a-bipod-cant-throw-grenades-or-fire-launchers) | `ai.lua` | Throws From a Set Up Gun |
| [A burning soldier still finishes his throw or Panzerfaust shot](04-soldiers.md#a-burning-soldier-still-finishes-his-throw-or-panzerfaust-shot) | `ai.lua` | Burning Men Stop Their Shot |
| [Men who burn to death don't count as kills or casualties](04-soldiers.md#men-who-burn-to-death-dont-count-as-kills-or-casualties) | `ai.lua`, `urb_engine.lua` | Burnt Men Count |
| [A German aiming a Panzerfaust also has it on his back](04-soldiers.md#a-german-aiming-a-panzerfaust-also-has-it-on-his-back) | `drawFiles.lua` |  |
| [Your men never comment on enemies set on fire by a flamethrower](04-soldiers.md#your-men-never-comment-on-enemies-set-on-fire-by-a-flamethrower) | `ai.lua` |  |
| [In Classic your men throw looted contact frags without your order](04-soldiers.md#in-classic-your-men-throw-looted-contact-frags-without-your-order) | `ai.lua` | Hold Looted Contact Frags |
| [A man at an observation post can't reload or clear a jam](04-soldiers.md#a-man-at-an-observation-post-cant-reload-or-clear-a-jam) | `ai.lua` | Observers Reload |
| [Snipers in Classic's SS and Fallschirmjager blitzes turn into machine gunners](04-soldiers.md#snipers-in-classics-ss-and-fallschirmjager-blitzes-turn-into-machine-gunners) | `mnb2.lua` | Blitz Snipers Stay Snipers |
| [Machine guns meant for SS men, officers and Volkssturm go to another soldier](04-soldiers.md#machine-guns-meant-for-ss-men-officers-and-volkssturm-go-to-another-soldier) | `ai.lua` | SS Men Get Their Own Guns |
| [A man set on fire while reloading stands in the flames unharmed](04-soldiers.md#a-man-set-on-fire-while-reloading-stands-in-the-flames-unharmed) | `ai.lua` | Burning Stops Reloading |
| [A Volkssturm man who changes sides changes another soldier's age](04-soldiers.md#a-volkssturm-man-who-changes-sides-changes-another-soldiers-age) | `urb_engine.lua` |  |
| [A wound from frangible rounds still bleeds in the next mission](04-soldiers.md#a-wound-from-frangible-rounds-still-bleeds-in-the-next-mission) | `bcChecks.lua` | Frangible Wounds Are Treated |
| [Replacements who arrive during a battle have no perk](04-soldiers.md#replacements-who-arrive-during-a-battle-have-no-perk) | `bcChecks.lua`, `urb_engine.lua` | Replacements Have A Perk |
| [Soldiers stare at an enemy at the edge of a tree and never shoot](04-soldiers.md#soldiers-stare-at-an-enemy-at-the-edge-of-a-tree-and-never-shoot) | `ai.lua` | Shoot Enemies at Tree Edges |
| [Soldiers don't notice a hidden German right next to them](04-soldiers.md#soldiers-dont-notice-a-hidden-german-right-next-to-them) | `ai.lua` | Notice Hidden Enemies Close By |
| [A soldier who was on fire runs at the wrong speed for the rest of the war](04-soldiers.md#a-soldier-who-was-on-fire-runs-at-the-wrong-speed-for-the-rest-of-the-war) | `ai.lua` | Own Speed Back After a Fire |
| [Germans waste their fire extinguisher when it can't work](04-soldiers.md#germans-waste-their-fire-extinguisher-when-it-cant-work) | `ai.lua` | Extinguishers Not Wasted |
| [Germans never fire flares at supply depots, and throw grenades at one right beside them](04-soldiers.md#germans-never-fire-flares-at-supply-depots-and-throw-grenades-at-one-right-beside-them) | `ai.lua` | Germans Judge Depot Distance |
| [Men with a bazooka or Panzerfaust stand idle when a tank is near but out of sight](04-soldiers.md#men-with-a-bazooka-or-panzerfaust-stand-idle-when-a-tank-is-near-but-out-of-sight) | `ai.lua` | AT Men Also Fight Infantry |
| [German snipers don't pick the most experienced soldier](04-soldiers.md#german-snipers-dont-pick-the-most-experienced-soldier) | `ai.lua` | Snipers Pick Your Veterans |
| [Zombies fire rifles, grenades and Panzerfausts at vehicles](04-soldiers.md#zombies-fire-rifles-grenades-and-panzerfausts-at-vehicles) | `ai.lua` | Zombies Do Not Shoot Vehicles |
| [Classic waves can appear behind your most forward soldiers](04-soldiers.md#classic-waves-can-appear-behind-your-most-forward-soldiers) | `mnb2.lua`, `urb_engine.lua` | Classic Waves Stay Ahead |
| [A German shoots with his melee skill after a fight hand to hand](04-soldiers.md#a-german-shoots-with-his-melee-skill-after-a-fight-hand-to-hand) | `urb_engine.lua` | Melee Leaves Gun Skill Alone |
| [A panicking soldier can run toward the enemy](04-soldiers.md#a-panicking-soldier-can-run-toward-the-enemy) | `ai.lua` | Panicking Men Run Back |
| [Machine gunners don't fire at spotted enemies that everybody else fires at](04-soldiers.md#machine-gunners-dont-fire-at-spotted-enemies-that-everybody-else-fires-at) | `ai.lua` | Gunners Fire at Spotted Enemies |
| [A replacement is hit by the burst that killed the man before him](04-soldiers.md#a-replacement-is-hit-by-the-burst-that-killed-the-man-before-him) | `bcChecks.lua`, `urb_engine.lua` |  |
| [Soldiers fire at the bottom of the map after their target was blown apart](04-soldiers.md#soldiers-fire-at-the-bottom-of-the-map-after-their-target-was-blown-apart) | `ai.lua` | No Fire at Men Blown Apart |
| [French soldiers caught in wire shout in English](04-soldiers.md#french-soldiers-caught-in-wire-shout-in-english) | `ai.lua` |  |
| [Panicking soldiers stop to read leaflets](04-soldiers.md#panicking-soldiers-stop-to-read-leaflets) | `ai.lua` | No Leaflets While Panicking |
| [The H key stops a burning soldier](04-soldiers.md#the-h-key-stops-a-burning-soldier) | `main.lua` | Hold Spares Burning Men |
| [An order given with Alt turns a panicking or burning soldier around](04-soldiers.md#an-order-given-with-alt-turns-a-panicking-or-burning-soldier-around) | `main.lua` |  |
| [A man told to fire a bazooka or rifle grenade fires on the run and walks on](04-soldiers.md#a-man-told-to-fire-a-bazooka-or-rifle-grenade-fires-on-the-run-and-walks-on) | `main.lua` | Stop to Fire on Your Order |
| [Zombies pick up loot and use flamethrowers](04-soldiers.md#zombies-pick-up-loot-and-use-flamethrowers) | `ai.lua` | Zombies Only Use Their Claws |
| [Fires are put out through walls](04-soldiers.md#fires-are-put-out-through-walls) | `ai.lua` | No Extinguishing Through Walls |
| [A downed man who catches fire gets up and runs](04-soldiers.md#a-downed-man-who-catches-fire-gets-up-and-runs) | `ai.lua` | Downed Men Burn Lying Down |
| [Mud never gives the Bacon Strips medal, and the medal does nothing](04-soldiers.md#mud-never-gives-the-bacon-strips-medal-and-the-medal-does-nothing) | `ai.lua` | Bacon Strips Work |
| [Men between two fires turn back and forth and get nowhere](04-soldiers.md#men-between-two-fires-turn-back-and-forth-and-get-nowhere) | `infantryHazards.lua` |  |
| [Soldiers away from the screen fall again and again on a slope](04-soldiers.md#soldiers-away-from-the-screen-fall-again-and-again-on-a-slope) | `ai.lua` | Slopes Away From the Screen |

## Skills

| Bug | File | Option |
|---|---|---|
| [A sapper's mine detector finds mines on the whole map](05-skills.md#a-sappers-mine-detector-finds-mines-on-the-whole-map) | `urb_engine.lua` | Mine Detector Has a Range |
| [Flamethrowers, camouflage and supply boxes are carried into the next mission](05-skills.md#flamethrowers-camouflage-and-supply-boxes-are-carried-into-the-next-mission) | `bcChecks.lua` | Skills End With the Mission |
| [The smoke skill uses up a looted smoke grenade](05-skills.md#the-smoke-skill-uses-up-a-looted-smoke-grenade) | `urb_engine.lua`, `main.lua` | Smoke Skill Spares Loot |
| [A combat pioneer can't carry more than one HE mine](05-skills.md#a-combat-pioneer-cant-carry-more-than-one-he-mine) | `mnb2.lua` | Pioneers Carry Five Mines |
| [Your squad only spots one mine every 10 seconds](05-skills.md#your-squad-only-spots-one-mine-every-10-seconds) | `urb_engine.lua` | Every Soldier Spots Mines |
| [A sapper can't fortify a workshop](05-skills.md#a-sapper-cant-fortify-a-workshop) | `main.lua`, `urb_engine.lua` | Workshops Can Be Fortified |
| [Fortifying a place that can't be fortified uses up the skill](05-skills.md#fortifying-a-place-that-cant-be-fortified-uses-up-the-skill) | `main.lua`, `urb_engine.lua` | Failed Fortify Costs Nothing |
| [Assassination does nothing](05-skills.md#assassination-does-nothing) | `urb_engine.lua`, `bcChecks.lua` | Assassination Works |
| [A scout who is observing can't fire his flare or throw anything](05-skills.md#a-scout-who-is-observing-cant-fire-his-flare-or-throw-anything) | `ai.lua` | Observers Use Their Gear |
| [A radioman's bomb and artillery can be called twice](05-skills.md#a-radiomans-bomb-and-artillery-can-be-called-twice) | `urb_engine.lua` | One Strike For Each Cooldown |
| [Calling a second Stuart or jeep fails but still costs the cooldown](05-skills.md#calling-a-second-stuart-or-jeep-fails-but-still-costs-the-cooldown) | `urb_engine.lua` | Refused Vehicles Cost Nothing |
| [Building a defensive position in Classic doesn't use up the shovel](05-skills.md#building-a-defensive-position-in-classic-doesnt-use-up-the-shovel) | `urb_engine.lua`, `main.lua` | Defensive Positions Use The Shovel |
| [A downed man healed by Spirit of the 29th or morphine stays on the ground](05-skills.md#a-downed-man-healed-by-spirit-of-the-29th-or-morphine-stays-on-the-ground) | `urb_engine.lua` | Healed Men Get Up |
| [Mark Target costs its cooldown even when no target is marked](05-skills.md#mark-target-costs-its-cooldown-even-when-no-target-is-marked) | `urb_engine.lua` | Mark Target Costs When Used |
| [One Electronic Warfare station never reveals the enemies](05-skills.md#one-electronic-warfare-station-never-reveals-the-enemies) | `mnb2.lua` | One Warfare Station Is Enough |
| [Counter Intelligence doesn't drop the support call on the Germans who made it](05-skills.md#counter-intelligence-doesnt-drop-the-support-call-on-the-germans-who-made-it) | `urb_engine.lua`, `ai.lua`, `particlesSystem.lua` | Counter Intel Hits the Callers |

## Loot

| Bug | File | Option |
|---|---|---|
| [Intel turns into an alarm kit when an AI soldier picks it up](06-loot.md#intel-turns-into-an-alarm-kit-when-an-ai-soldier-picks-it-up) | `urb_engine.lua` | AI Soldiers Keep Intel |
| [AI soldiers can't fire a Leuchtpistole they pick up](06-loot.md#ai-soldiers-cant-fire-a-leuchtpistole-they-pick-up) | `urb_engine.lua` | Looted Leuchtpistole Works |
| [A crate next to other loot stays shut, comes out empty or takes another crate with it](06-loot.md#a-crate-next-to-other-loot-stays-shut-comes-out-empty-or-takes-another-crate-with-it) | `urb_engine.lua` |  |
| [German crates vanish after 16 minutes](06-loot.md#german-crates-vanish-after-16-minutes) | `urb_engine.lua` | German Crates Stay |
| [Supply drops can land outside the map](06-loot.md#supply-drops-can-land-outside-the-map) | `urb_engine.lua` | Supply Drops Land on the Map |
| [Crates shown by an informant, a prisoner or intel are missing from the debrief](06-loot.md#crates-shown-by-an-informant-a-prisoner-or-intel-are-missing-from-the-debrief) | `urb_engine.lua` |  |
| [The crate from Captured Weapons can land outside the map](06-loot.md#the-crate-from-captured-weapons-can-land-outside-the-map) | `directives.lua` |  |
| [A looted Fliegerfaust or contact frag is gone when its owner dies](06-loot.md#a-looted-fliegerfaust-or-contact-frag-is-gone-when-its-owner-dies) | `urb_engine.lua` | Dead Men Drop All They Carry |
| [AI soldiers swap two items on the ground back and forth without a pause](06-loot.md#ai-soldiers-swap-two-items-on-the-ground-back-and-forth-without-a-pause) | `ai.lua` | AI Soldiers Swap Loot Once |
| [Dead and downed soldiers can open crates and take guns](06-loot.md#dead-and-downed-soldiers-can-open-crates-and-take-guns) | `urb_engine.lua` |  |
| [A med kit or toolbox still works after it was put down](06-loot.md#a-med-kit-or-toolbox-still-works-after-it-was-put-down) | `urb_engine.lua`, `main.lua` | Kits Must Be in Hand |
| [A soldier can drop a grenade and throw it at the same time](06-loot.md#a-soldier-can-drop-a-grenade-and-throw-it-at-the-same-time) | `ai.lua` | No Pickup During a Throw |
| [Intel about hidden supply crates always says 0](06-loot.md#intel-about-hidden-supply-crates-always-says-0) | `urb_engine.lua` |  |
| [Some Boys rifles are empty when you find them](06-loot.md#some-boys-rifles-are-empty-when-you-find-them) | `urb_engine.lua` | Boys Rifles Come Loaded |
| [A new fire extinguisher disappears while the last one still sprays](06-loot.md#a-new-fire-extinguisher-disappears-while-the-last-one-still-sprays) | `ai.lua` | New Extinguishers Are Kept |
| [A click on a gun on the ground does nothing or takes another gun](06-loot.md#a-click-on-a-gun-on-the-ground-does-nothing-or-takes-another-gun) | `urb_engine.lua` |  |
| [Launchers and anti-tank rifles from Loot Enthusiast come without rounds](06-loot.md#launchers-and-anti-tank-rifles-from-loot-enthusiast-come-without-rounds) | `urb_engine.lua`, `ai.lua` | Perk Loot Comes Loaded |
| [A Panzerschreck loses its rocket when an AI soldier picks it up](06-loot.md#a-panzerschreck-loses-its-rocket-when-an-ai-soldier-picks-it-up) | `urb_engine.lua` | AI Panzerschrecks Stay Loaded |
| [The Johnson LMG can never be found](06-loot.md#the-johnson-lmg-can-never-be-found) | `urb_engine.lua` | Johnson LMG in the Loot |
| [Germans at a supply depot only ever take the first five items of the list](06-loot.md#germans-at-a-supply-depot-only-ever-take-the-first-five-items-of-the-list) | `urb_engine.lua` | Germans Use the Whole Depot |
| [A German who takes an alarm kit from a depot gets a Blendkorper](06-loot.md#a-german-who-takes-an-alarm-kit-from-a-depot-gets-a-blendkorper) | `urb_engine.lua` | Alarm Kits From the Depot |
| [A soldier sent somewhere else still picks up whatever lies there](06-loot.md#a-soldier-sent-somewhere-else-still-picks-up-whatever-lies-there) | `main.lua`, `urb_engine.lua` | New Orders Cancel a Pickup |

## Battle conditions

| Bug | File | Option |
|---|---|---|
| [The number of extra Pak 36s is never cleared](07-battle-conditions.md#the-number-of-extra-pak-36s-is-never-cleared) | `bcChecks.lua` |  |
| [Motorized Infantry and Stray Cat bring no vehicle on D-Day](07-battle-conditions.md#motorized-infantry-and-stray-cat-bring-no-vehicle-on-d-day) | `bcChecks.lua` | Condition Vehicles on D-Day |
| [H-Hour never brings its German and Allied vehicle](07-battle-conditions.md#h-hour-never-brings-its-german-and-allied-vehicle) | `bcChecks.lua` | H-Hour Brings Its Tanks |
| [Standardization lets soldiers keep the MG15 and the MP41](07-battle-conditions.md#standardization-lets-soldiers-keep-the-mg15-and-the-mp41) | `urb_engine.lua` | Standardization Takes All Guns |
| [Butter Bar has no lieutenant after flanking, and the mission gives 0 XP](07-battle-conditions.md#butter-bar-has-no-lieutenant-after-flanking-and-the-mission-gives-0-xp) | `urb_engine.lua` | Butter Bar After Flanking |
| [The Voluntold card says 1 XP, but the soldier gets 1 to 5](07-battle-conditions.md#the-voluntold-card-says-1-xp-but-the-soldier-gets-1-to-5) | `localisation.lua` |  |
| [Tactical Advantage applies the new conditions twice](07-battle-conditions.md#tactical-advantage-applies-the-new-conditions-twice) | `urb_engine.lua`, `bcChecks.lua` | Tactical Advantage Applies Once |
| [Flanking away from K Rations or Warm Meal changes the squad's health for good](07-battle-conditions.md#flanking-away-from-k-rations-or-warm-meal-changes-the-squads-health-for-good) | `bcChecks.lua` | Rations Give Back Max Health |
| [Tactical Advantage still works after the first retreat](07-battle-conditions.md#tactical-advantage-still-works-after-the-first-retreat) | `urb_engine.lua`, `campaignBriefing.lua` | No Reroll After A Retreat |
| [Rear Echelon removes no Germans](07-battle-conditions.md#rear-echelon-removes-no-germans) | `bcChecks.lua` | Rear Echelon Thins The Germans |
| [In a counterattack your own mortar men shell your own line](07-battle-conditions.md#in-a-counterattack-your-own-mortar-men-shell-your-own-line) | `urb_engine.lua` | Your Mortars Hold Their Fire |
| [Pinch Maneuver removes nearly all fortifications instead of ten](07-battle-conditions.md#pinch-maneuver-removes-nearly-all-fortifications-instead-of-ten) | `bcChecks.lua` | Pinch Maneuver Removes Ten |
| [Day of Defeat doesn't lower German morale](07-battle-conditions.md#day-of-defeat-doesnt-lower-german-morale) | `bcChecks.lua` | Day Of Defeat Lowers Morale |
| [Hidden battle conditions change Classic battles](07-battle-conditions.md#hidden-battle-conditions-change-classic-battles) | `bcChecks.lua` | No Hidden Conditions In Classic |
| [Air Superiority doesn't stop German strafes in a counterattack](07-battle-conditions.md#air-superiority-doesnt-stop-german-strafes-in-a-counterattack) | `urb_engine.lua` | Air Superiority Also In Counters |
| [A retreat after a successful Link Up still costs days](07-battle-conditions.md#a-retreat-after-a-successful-link-up-still-costs-days) | `urb_engine.lua` | Link Up Counts Once Made |
| [Jägers from the last campaign come out of the sea on D-Day](07-battle-conditions.md#jägers-from-the-last-campaign-come-out-of-the-sea-on-d-day) | `bcChecks.lua` | No Germans From The Sea |
| [Every retry under Maverick adds three more planes](07-battle-conditions.md#every-retry-under-maverick-adds-three-more-planes) | `bcChecks.lua` | Maverick's Planes Come Once |
| [Under Earned Trust one casualty can wipe out the squad's morale](07-battle-conditions.md#under-earned-trust-one-casualty-can-wipe-out-the-squads-morale) | `urb_engine.lua` | Earned Trust Doubles Once |
| [Rain puts out fires inside houses](07-battle-conditions.md#rain-puts-out-fires-inside-houses) | `urb_engine.lua` | Rain Stays Out of Houses |
| [With The Crucible, Tiger Hunt has no Tiger](07-battle-conditions.md#with-the-crucible-tiger-hunt-has-no-tiger) | `bcChecks.lua`, `urb_engine.lua` | The Crucible Keeps the Tiger |
| [The Crucible leaves some German vehicles on the map](07-battle-conditions.md#the-crucible-leaves-some-german-vehicles-on-the-map) | `urb_engine.lua` | The Crucible Clears All Armor |
| [K Rations and Warm Meal don't work for men who arrive during a mission](07-battle-conditions.md#k-rations-and-warm-meal-dont-work-for-men-who-arrive-during-a-mission) | `ai.lua` | Rations for Newcomers Too |
| [Hail Mary and Tactical Opportunity place the Germans as on a normal map](07-battle-conditions.md#hail-mary-and-tactical-opportunity-place-the-germans-as-on-a-normal-map) | `urb_engine.lua`, `bcChecks.lua` | Germans on the Whole Map |
| [A save can start on the landing craft long after D-Day](07-battle-conditions.md#a-save-can-start-on-the-landing-craft-long-after-d-day) | `urb_engine.lua` |  |
| [In Mazocore, allies from battle conditions fight alone far ahead and die](07-battle-conditions.md#in-mazocore-allies-from-battle-conditions-fight-alone-far-ahead-and-die) | `mazocoreConditions.lua` | Mazocore Friends Arrive With You |
| [Old Maps and New Maps do nothing](07-battle-conditions.md#old-maps-and-new-maps-do-nothing) | `urb_engine.lua` | Old And New Maps Change The Spread |
| [Secondary Duties and Butter Bar always give 0 XP on D-Day](07-battle-conditions.md#secondary-duties-and-butter-bar-always-give-0-xp-on-d-day) | `urb_engine.lua` | D-Day Keeps Its XP |
| [A condition that changes the Germans' max health would add it again at every retry](07-battle-conditions.md#a-condition-that-changes-the-germans-max-health-would-add-it-again-at-every-retry) | `bcChecks.lua` | in QuarterMaster |

## Maps

| Bug | File | Option |
|---|---|---|
| [Men along two walls of a workshop have no cover](08-maps.md#men-along-two-walls-of-a-workshop-have-no-cover) | `mapBuild.lua` | Workshops Cover Their Floor |
| [Aachen has no ruins near the finish when Hail Mary makes the map longer](08-maps.md#aachen-has-no-ruins-near-the-finish-when-hail-mary-makes-the-map-longer) | `mapBuild.lua` |  |
| [A German gun can stand right at the ramp of the landing craft](08-maps.md#a-german-gun-can-stand-right-at-the-ramp-of-the-landing-craft) | `urb_engine.lua`, `mapBuild.lua` | No Gun At The D-Day Ramp |
| [Ambushes and barbed wire can be on the start line](08-maps.md#ambushes-and-barbed-wire-can-be-on-the-start-line) | `mapBuild.lua` | No Ambush at the Start Line |
| [A German bunker can stand among your squad when the battle starts](08-maps.md#a-german-bunker-can-stand-among-your-squad-when-the-battle-starts) | `mapBuild.lua` | No Bunkers at the Start Line |
| [The concrete bunker in Hard Case falls at the first hit and doesn't block sight](08-maps.md#the-concrete-bunker-in-hard-case-falls-at-the-first-hit-and-doesnt-block-sight) | `mapBuild.lua` | Last Stand Bunker of Concrete |
| [A naval gun stays behind in the open when a bridge removes its bunker](08-maps.md#a-naval-gun-stays-behind-in-the-open-when-a-bridge-removes-its-bunker) | `mapBuild.lua` | Bridges Clear Naval Guns |
| [The cover of a dug position stays after the position is gone](08-maps.md#the-cover-of-a-dug-position-stays-after-the-position-is-gone) | `mapBuild.lua` |  |
| [An engineer cuts another wire than the one he stands in](08-maps.md#an-engineer-cuts-another-wire-than-the-one-he-stands-in) | `particlesSystem.lua` |  |
| [German explosive charges stay on the ground after they blow up](08-maps.md#german-explosive-charges-stay-on-the-ground-after-they-blow-up) | `urb_engine.lua` |  |
| [The first two Hürtgen maps have no mud and the first two Ardennes maps no snow](08-maps.md#the-first-two-hürtgen-maps-have-no-mud-and-the-first-two-ardennes-maps-no-snow) | `bcChecks.lua`, `urb_engine.lua`, `ai.lua`, `mazocoreStream.lua` |  |
| [One tank trap on Omaha gives more cover than the others](08-maps.md#one-tank-trap-on-omaha-gives-more-cover-than-the-others) | `mapBuild.lua` | Equal Omaha Tank Traps |
| [Trenches can be dug in water](08-maps.md#trenches-can-be-dug-in-water) | `main.lua` | No Trenches in Water |
| [A single blast can bring down a whole concrete bunker](08-maps.md#a-single-blast-can-bring-down-a-whole-concrete-bunker) | `particlesSystem.lua` | Bunkers Fall In Three Blasts |
| [Restarting a map without scenery wins it at once](08-maps.md#restarting-a-map-without-scenery-wins-it-at-once) | `bcChecks.lua` | Bare Maps Keep Their Length |
| [A fortified box car is drawn beside its wagon](08-maps.md#a-fortified-box-car-is-drawn-beside-its-wagon) | `drawFiles.lua` |  |

## Ribbons and medals

| Bug | File | Option |
|---|---|---|
| [Germans blown apart by explosions and anti-tank rifles don't count for Urb Anatomy](09-ribbons-and-medals.md#germans-blown-apart-by-explosions-and-anti-tank-rifles-dont-count-for-urb-anatomy) | `urb_engine.lua` |  |
| [The magnum rounds from the Armory Mastery ribbon do nothing](09-ribbons-and-medals.md#the-magnum-rounds-from-the-armory-mastery-ribbon-do-nothing) | `mnb2.lua` | Ribbon Gives Magnum Rounds |
| [The Special Operations ribbon can't be earned](09-ribbons-and-medals.md#the-special-operations-ribbon-cant-be-earned) | `mnb2.lua` | Special Operations Is Earned |
| [The ribbons for 500 and 1000 weapon upgrades are never given](09-ribbons-and-medals.md#the-ribbons-for-500-and-1000-weapon-upgrades-are-never-given) | `mnb2.lua` | Armory Mastery And Command |
| [A Campaign reset takes the Discipline, Moongrave and Remembrance ribbons away](09-ribbons-and-medals.md#a-campaign-reset-takes-the-discipline-moongrave-and-remembrance-ribbons-away) | `urb_engine.lua` |  |
| [D-Day with Honor can't be earned any more once a man of your career has died](09-ribbons-and-medals.md#d-day-with-honor-cant-be-earned-any-more-once-a-man-of-your-career-has-died) | `urb_engine.lua` | D-Day Honor In Every Campaign |
| [The Aachen ribbons save days at the wrong chances, and Aachen with Honor does nothing](09-ribbons-and-medals.md#the-aachen-ribbons-save-days-at-the-wrong-chances-and-aachen-with-honor-does-nothing) | `urb_engine.lua` | Aachen Ribbons Save Days |
| [Ardenne with Merit never brings its Sherman](09-ribbons-and-medals.md#ardenne-with-merit-never-brings-its-sherman) | `bcChecks.lua` | Ardenne Merit Brings Its Sherman |
| [The Brest ribbons do nothing, and the Outskirt Brest ribbons give their damage](09-ribbons-and-medals.md#the-brest-ribbons-do-nothing-and-the-outskirt-brest-ribbons-give-their-damage) | `urb_engine.lua` | Brest Ribbons Give Their Damage |
| [The Roer ribbons give morale to the dead German](09-ribbons-and-medals.md#the-roer-ribbons-give-morale-to-the-dead-german) | `urb_engine.lua` | Roer Ribbons Lift Your Men |
| [The Assault Ribbon gives no rifle skill to men called with TP](09-ribbons-and-medals.md#the-assault-ribbon-gives-no-rifle-skill-to-men-called-with-tp) | `mnb2.lua` | Assault Ribbon For Called Men |
| [Some German officers give +0xp when they die](09-ribbons-and-medals.md#some-german-officers-give-0xp-when-they-die) | `urb_engine.lua` | Every Officer Gives Experience |
| [An officer shot dead in his staff car gives no experience](09-ribbons-and-medals.md#an-officer-shot-dead-in-his-staff-car-gives-no-experience) | `urb_engine.lua` | Officers Shot In Cars Count |
| [Officers don't get promoted by Sarge's experience](09-ribbons-and-medals.md#officers-dont-get-promoted-by-sarges-experience) | `urb_engine.lua` |  |
| [The menu shows the badge of rank 12 for every Classic promotion](09-ribbons-and-medals.md#the-menu-shows-the-badge-of-rank-12-for-every-classic-promotion) | `mainMenu.lua` |  |
| [The Sapper Commendation shows an empty message when it makes a construction free](09-ribbons-and-medals.md#the-sapper-commendation-shows-an-empty-message-when-it-makes-a-construction-free) | `localisation.lua` |  |
| [A replacement from the St-Lo ribbon uses up one from the battle condition](09-ribbons-and-medals.md#a-replacement-from-the-st-lo-ribbon-uses-up-one-from-the-battle-condition) | `bcChecks.lua` | St-Lo Uses No Other Replacement |
| [The text of München-Gladbach with Merit asks for the wrong thing](09-ribbons-and-medals.md#the-text-of-münchen-gladbach-with-merit-asks-for-the-wrong-thing) | `localisation.lua` |  |
| [The Allied strafing plane is not seen when the strafe is far along the map](09-ribbons-and-medals.md#the-allied-strafing-plane-is-not-seen-when-the-strafe-is-far-along-the-map) | `urb_engine.lua` |  |
| [A Campaign reset takes away your tries at the Airborne Challenge](09-ribbons-and-medals.md#a-campaign-reset-takes-away-your-tries-at-the-airborne-challenge) | `urb_engine.lua` |  |
| [The grades in the reports can turn into nan%](09-ribbons-and-medals.md#the-grades-in-the-reports-can-turn-into-nan) | `drawFiles.lua` |  |
| [The Field Artillery ribbon counts dead Germans again with every shell](09-ribbons-and-medals.md#the-field-artillery-ribbon-counts-dead-germans-again-with-every-shell) | `urb_engine.lua` | Field Artillery Counts Kills Only |
| [The ribbons for a sector come one map too early or too late](09-ribbons-and-medals.md#the-ribbons-for-a-sector-come-one-map-too-early-or-too-late) | `urb_engine.lua` | Sector Ribbons on the Last Map |
| [The Gallantry ribbon says it gives experience in Trench, but nobody gets any](09-ribbons-and-medals.md#the-gallantry-ribbon-says-it-gives-experience-in-trench-but-nobody-gets-any) | `ai.lua` | Gallantry Ribbon in Trench |
| [You can get the Keener achievement for a lost mission](09-ribbons-and-medals.md#you-can-get-the-keener-achievement-for-a-lost-mission) | `urb_engine.lua` | Keener Only for Won Missions (starts off) |
| [The Raider Medal counts night missions you started, not the ones you won](09-ribbons-and-medals.md#the-raider-medal-counts-night-missions-you-started-not-the-ones-you-won) | `bcChecks.lua`, `urb_engine.lua` | Raider Medal for Night Wins (starts off) |
| [Failing the Airborne Challenge takes your wings away and never gives bronze ones](09-ribbons-and-medals.md#failing-the-airborne-challenge-takes-your-wings-away-and-never-gives-bronze-ones) | `mnb2.lua` | Lost Wings Turn Bronze |
| [A saved Airborne Challenge loses its jump and its wings when you go back to it](09-ribbons-and-medals.md#a-saved-airborne-challenge-loses-its-jump-and-its-wings-when-you-go-back-to-it) | `trenchMenu.lua` |  |
| [The Cologne ribbon says it saves the fire extinguisher, but it is gone anyway](09-ribbons-and-medals.md#the-cologne-ribbon-says-it-saves-the-fire-extinguisher-but-it-is-gone-anyway) | `main.lua`, `ai.lua` | Cologne Spares Extinguishers |
| [The Combat ribbon does nothing](09-ribbons-and-medals.md#the-combat-ribbon-does-nothing) | `urb_engine.lua`, `vehicleEngine.lua` | Combat Ribbon |
| [The Veteran ribbon does nothing](09-ribbons-and-medals.md#the-veteran-ribbon-does-nothing) | `urb_engine.lua`, `vehicleEngine.lua` | Veteran Ribbon |
| [The Kyoto ribbon does nothing](09-ribbons-and-medals.md#the-kyoto-ribbon-does-nothing) | `particlesSystem.lua`, `localisation.lua` | Kyoto Ribbon |
| [The Urb Anatomy ribbon does nothing](09-ribbons-and-medals.md#the-urb-anatomy-ribbon-does-nothing) | `ai.lua` | Urb Anatomy Ribbon |
| [The Victory ribbon does nothing](09-ribbons-and-medals.md#the-victory-ribbon-does-nothing) | `urb_engine.lua`, `localisation.lua`, `main.lua` | Victory Ribbon |
| [The Ranger Grave ribbon can't be earned and does nothing](09-ribbons-and-medals.md#the-ranger-grave-ribbon-cant-be-earned-and-does-nothing) | `bcChecks.lua`, `main.lua`, `urb_engine.lua`, `localisation.lua` | Ranger Grave Ribbon |
| [The ShellShock ribbon does nothing](09-ribbons-and-medals.md#the-shellshock-ribbon-does-nothing) | `urb_engine.lua`, `ai.lua`, `trenchFeatures.lua`, `trenchDeck.lua` | ShellShock Ribbon |
| [A man brought back with a med kit doesn't get the Purple Heart](09-ribbons-and-medals.md#a-man-brought-back-with-a-med-kit-doesnt-get-the-purple-heart) | `urb_engine.lua` | Purple Heart From a Med Kit |

## Interface and texts

| Bug | File | Option |
|---|---|---|
| [A long name runs on behind the soldier's portrait](10-interface-and-texts.md#a-long-name-runs-on-behind-the-soldiers-portrait) | `urb_engine.lua` |  |
| [Backspace deselects the soldiers but not the vehicles](10-interface-and-texts.md#backspace-deselects-the-soldiers-but-not-the-vehicles) | `main.lua` |  |
| [The pillbox shows no preview while you choose its place](10-interface-and-texts.md#the-pillbox-shows-no-preview-while-you-choose-its-place) | `drawFiles.lua` |  |
| [Nothing is announced when you call a vehicle in Classic](10-interface-and-texts.md#nothing-is-announced-when-you-call-a-vehicle-in-classic) | `localisation.lua`, `mnb2.lua` |  |
| [The tip about howitzers never appears](10-interface-and-texts.md#the-tip-about-howitzers-never-appears) | `urb_engine.lua` |  |
| [Air superiority always reports a V1, even when it stopped a plane](10-interface-and-texts.md#air-superiority-always-reports-a-v1-even-when-it-stopped-a-plane) | `localisation.lua` |  |
| [The Supply Drop card promises more items than you get](10-interface-and-texts.md#the-supply-drop-card-promises-more-items-than-you-get) | `localisation.lua` |  |
| [Looted tracer rounds don't show on the soldier's card](10-interface-and-texts.md#looted-tracer-rounds-dont-show-on-the-soldiers-card) | `urb_engine.lua` |  |
| [The Classic result page always shows 0 air strikes, and the wrong number of burnt enemies](10-interface-and-texts.md#the-classic-result-page-always-shows-0-air-strikes-and-the-wrong-number-of-burnt-enemies) | `urb_engine.lua`, `drawFiles.lua` |  |
| [Pick-up messages show code names such as "panzerFaust"](10-interface-and-texts.md#pick-up-messages-show-code-names-such-as-panzerfaust) | `urb_engine.lua`, `ai.lua` |  |
| [Eight guns show no text when you point at them](10-interface-and-texts.md#eight-guns-show-no-text-when-you-point-at-them) | `localisation.lua` |  |
| [Typing errors in the texts of the Panzerschreck, the Vickers and the M2 carbine](10-interface-and-texts.md#typing-errors-in-the-texts-of-the-panzerschreck-the-vickers-and-the-m2-carbine) | `localisation.lua` |  |
| [A purchase left on the mouse is carried into the next battle and paid for there](10-interface-and-texts.md#a-purchase-left-on-the-mouse-is-carried-into-the-next-battle-and-paid-for-there) | `mnb2.lua`, `urb_engine.lua` |  |
| [The preview of a tobruk is off center, too big and turned the wrong way](10-interface-and-texts.md#the-preview-of-a-tobruk-is-off-center-too-big-and-turned-the-wrong-way) | `drawFiles.lua` |  |
| [The Campaign is saved before the limit of ten days ahead is applied](10-interface-and-texts.md#the-campaign-is-saved-before-the-limit-of-ten-days-ahead-is-applied) | `urb_engine.lua` |  |
| [The promotion menu shows a private's stripes for an officer](10-interface-and-texts.md#the-promotion-menu-shows-a-privates-stripes-for-an-officer) | `urb_engine.lua` |  |
| [The promotion button names the wrong rank](10-interface-and-texts.md#the-promotion-button-names-the-wrong-rank) | `localisation.lua`, `urb_engine.lua` |  |
| [The victory screen says D-Day +1, whatever day you won](10-interface-and-texts.md#the-victory-screen-says-d-day-1-whatever-day-you-won) | `urb_engine.lua`, `drawFiles.lua` |  |
| [The selection rectangle disappears under the beach, the roads and parts of the ground](10-interface-and-texts.md#the-selection-rectangle-disappears-under-the-beach-the-roads-and-parts-of-the-ground) | `drawFiles.lua` |  |
| [A skill or a piece of loot shows no text when there is a house behind it](10-interface-and-texts.md#a-skill-or-a-piece-of-loot-shows-no-text-when-there-is-a-house-behind-it) | `urb_engine.lua` |  |
| [Slugger shows its icon for smoke grenades but not for frags](10-interface-and-texts.md#slugger-shows-its-icon-for-smoke-grenades-but-not-for-frags) | `urb_engine.lua` |  |
| ["Smithhas retreated!!" has no space](10-interface-and-texts.md#smithhas-retreated-has-no-space) | `localisation.lua` |  |
| [Men selected with key 7 have no ring, and stay selected when you click another man](10-interface-and-texts.md#men-selected-with-key-7-have-no-ring-and-stay-selected-when-you-click-another-man) | `main.lua` |  |
| [A click while the camera moves can hit the button next to the one you clicked](10-interface-and-texts.md#a-click-while-the-camera-moves-can-hit-the-button-next-to-the-one-you-clicked) | `main.lua` |  |
| [Two announcements at once are printed over each other](10-interface-and-texts.md#two-announcements-at-once-are-printed-over-each-other) | `mnb2.lua` |  |
| [Texts such as "jam" or "elapsed" give away Germans nobody has seen](10-interface-and-texts.md#texts-such-as-jam-or-elapsed-give-away-germans-nobody-has-seen) | `ai.lua`, `urb_engine.lua` |  |
| [Help tips and menu tooltips run off the edge of the screen](10-interface-and-texts.md#help-tips-and-menu-tooltips-run-off-the-edge-of-the-screen) | `drawFiles.lua` |  |
| [Planes and shells stop in a pause, but their sounds play on](10-interface-and-texts.md#planes-and-shells-stop-in-a-pause-but-their-sounds-play-on) | `pauseMenu.lua` |  |
| [The minimap's tooltip shows at sea, when there is no minimap yet](10-interface-and-texts.md#the-minimaps-tooltip-shows-at-sea-when-there-is-no-minimap-yet) | `urb_engine.lua` |  |
| [The alarm message doesn't say who the second number is](10-interface-and-texts.md#the-alarm-message-doesnt-say-who-the-second-number-is) | `urb_engine.lua` |  |
| [Emplacements show a lone comma where the name would be](10-interface-and-texts.md#emplacements-show-a-lone-comma-where-the-name-would-be) | `urb_engine.lua` |  |
| [Some texts have spelling mistakes](10-interface-and-texts.md#some-texts-have-spelling-mistakes) | `localisation.lua`, `urb_engine.lua`, `vehicleEngine.lua`, `mnb2.lua` |  |
| [Leaflets on the ground vanish when you use the broom](10-interface-and-texts.md#leaflets-on-the-ground-vanish-when-you-use-the-broom) | `particlesSystem.lua` | Broom Leaves Leaflets |
| [A second click on a portrait can move the camera off the map](10-interface-and-texts.md#a-second-click-on-a-portrait-can-move-the-camera-off-the-map) | `urb_engine.lua` | Portraits Keep to the Map |
| [After a war has ended, old graves look freshly dug](10-interface-and-texts.md#after-a-war-has-ended-old-graves-look-freshly-dug) | `drawFiles.lua` |  |
| [Timers show 01:60 instead of 02:00](10-interface-and-texts.md#timers-show-0160-instead-of-0200) | `urb_engine.lua` |  |
| [Holding Backspace deletes only one letter when you rename a soldier](10-interface-and-texts.md#holding-backspace-deletes-only-one-letter-when-you-rename-a-soldier) | `squadMenu.lua` |  |
| [Planes are as bright at night as by day](10-interface-and-texts.md#planes-are-as-bright-at-night-as-by-day) | `drawFiles.lua` | Planes Dark at Night |
| [Turrets turn without a sound](10-interface-and-texts.md#turrets-turn-without-a-sound) | `ai.lua`, `urb_engine.lua` | Turrets Can Be Heard |
| [A turret without a target never looks around](10-interface-and-texts.md#a-turret-without-a-target-never-looks-around) | `ai.lua` | Idle Turrets Look Around |
| [Vehicles that carry no shells leave live shells behind when they blow up](10-interface-and-texts.md#vehicles-that-carry-no-shells-leave-live-shells-behind-when-they-blow-up) | `urb_engine.lua` | Only Shell Carriers Drop Shells |
| [Every shot at a vehicle loads six pictures from disk](10-interface-and-texts.md#every-shot-at-a-vehicle-loads-six-pictures-from-disk) | `ai.lua` |  |
| [The main menu says a new Campaign is 1 day behind](10-interface-and-texts.md#the-main-menu-says-a-new-campaign-is-1-day-behind) | `mainMenu.lua` | New Campaign Is on Schedule |
| [With floating text off, you never learn what your intel found](10-interface-and-texts.md#with-floating-text-off-you-never-learn-what-your-intel-found) | `urb_engine.lua` | Intel Without Floating Texts |
| [When two buildings overlap, only one roof fades](10-interface-and-texts.md#when-two-buildings-overlap-only-one-roof-fades) | `urb_engine.lua` | All Roofs Under the Mouse Fade |
| ["Detected by" keeps popping up over the same man](10-interface-and-texts.md#detected-by-keeps-popping-up-over-the-same-man) | `ai.lua` | Detected By Shows Once |
| [Classic doesn't show who has had Ranger Training](10-interface-and-texts.md#classic-doesnt-show-who-has-had-ranger-training) | `urb_engine.lua` | Ranger Tab in Classic |
| [Long names on the menu pages are squashed until you can't read them](10-interface-and-texts.md#long-names-on-the-menu-pages-are-squashed-until-you-cant-read-them) | `trenchUI.lua`, `squadMenu.lua`, `classicMenu.lua`, `trenchDebrief.lua` |  |
| [The squad screen shows a jam chance ten times too high](10-interface-and-texts.md#the-squad-screen-shows-a-jam-chance-ten-times-too-high) | `squadMenu.lua` |  |
| [The end of a Classic battle can win your last Campaign mission again](10-interface-and-texts.md#the-end-of-a-classic-battle-can-win-your-last-campaign-mission-again) | `urb_engine.lua` |  |
| [The memorial calls the Magdeburg Corridor "Heart of Germany"](10-interface-and-texts.md#the-memorial-calls-the-magdeburg-corridor-heart-of-germany) | `mnb2.lua` |  |
| [In Classic, the right Ctrl key keeps assigning groups after you let go](10-interface-and-texts.md#in-classic-the-right-ctrl-key-keeps-assigning-groups-after-you-let-go) | `main.lua` |  |

## Trench and Mazocore

| Bug | File | Option |
|---|---|---|
| [A Trench rank comes one point too late](11-trench-and-mazocore.md#a-trench-rank-comes-one-point-too-late) | `trench.lua`, `drawFiles.lua` | Trench Rank When Bar Is Full |
| [An invisible button in Trench can spend your Classic field directives](11-trench-and-mazocore.md#an-invisible-button-in-trench-can-spend-your-classic-field-directives) | `urb_engine.lua` |  |
| [A supply depot at the first trench counts as one at the third](11-trench-and-mazocore.md#a-supply-depot-at-the-first-trench-counts-as-one-at-the-third) | `urb_engine.lua` | Depot Odds at Trench One |
| [In Mazocore, the ally waiting in the trees never joins you](11-trench-and-mazocore.md#in-mazocore-the-ally-waiting-in-the-trees-never-joins-you) | `mazocoreStream.lua` | Mazocore Men in Trees Join |
