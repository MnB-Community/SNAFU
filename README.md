# SNAFU
#### Situation Normal, All Fixed Up
---
Unofficial fixes for bugs in Mud and Blood itself, made by the community. Needs [QuarterMaster](https://github.com/Gamiseus/QuarterMaster) and Mud and Blood 1.0: install it from **Mods > Browse** in the launcher.

Everything here is a fix for the game as it is: no new content. Some of the fixes change the balance, since a gun that fires again is felt in battle. Each of those has its own switch, so you can turn it on or off. Each fix goes away once the game has its own.

It can stand anywhere in your load order: its fixes always run after the changes of your other mods. Where a mod has changed the same line, the mod's version stays.

The fixes players notice most. Version 0.2.0 has more than 200; the [changelog](CHANGELOG.md) lists them all.

| Fix | Since | What was wrong |
|---|---|---|
| Sdkfz 222 fires again | 0.1.0 | The German armored car with the 20 mm cannon aimed but never fired, in every mode |
| Perks survive NG+ | 0.1.2 | Landing at Omaha again after a finished Campaign replaced every soldier's perks with one random perk |
| Looted Leuchtpistole works | 0.1.2 | A German or an allied AI soldier who picked one up got as many pistols as it had shots, all of them empty |
| Sarge can be promoted | 0.1.2 | Mazocore crashed when Sarge, taken into the squad with Take Charge, was promoted |
| Sarge can fire flares | 0.1.2 | The game crashed when Sarge fired a flare, a Leuchtpistole or a mortar |
| Tanks fire to their right | 0.2.0 | Turrets never fired their main gun at a vehicle to their right, which is where most German armor comes from |
| Flak 30 fires again | 0.2.0 | Its gun no longer turned with the mount, so it always pointed down the screen |
| Targets at tree edges | 0.2.0 | Soldiers stared at a German at the edge of a tree without shooting, and ignored everybody else |
| Assassination | 0.2.0 | The skill did nothing but use up its cooldown |
| AP rounds | 0.2.0 | The rounds bought in Classic had no effect |
| Tactical Advantage | 0.2.0 | New battle conditions were applied twice, which made maps endless or tiny |
| Ambulance | 0.2.0 | It drove back and forth around the place you sent it to |
| The Crucible | 0.2.0 | The condition removed your own Stuart, jeep or supply truck |
| Off the map | 0.2.0 | Crewmen of destroyed vehicles walked in from far outside the map, and wrecks piled up there and kept exploding |
| Crates | 0.2.0 | A click could open the wrong crate, or none when other loot lay closer |
| Men and fires | 0.2.0 | A man between two fires spun on the spot instead of moving on, most often in Trench |
| Mazocore allies | 0.2.0 | Howitzers, the supply guy, the lieutenant and other allies of a battle condition stood far ahead among the Germans and were often dead before you came |
| Buying a gun | 0.2.0 | A gun bought for a man with his anti-tank rifle set up was lost, and its TP with it |
| Ribbons | 0.2.0 | Special Operations and two Armory ribbons could not be earned, several others gave the wrong bonus or none |
| Crashes | 0.2.0 | Booby traps, leaflets picked up by defectors, skills of men who were just replaced, old field directives, and a freeze from howitzers aimed past the top of the map |

## Options

In the game under **Mods > Settings**, or on the mod's Options tab in the launcher. Fixes for crashes, texts, pictures, sounds and counters have no switch.

| Menu | What is in it | Starts |
|---|---|---|
| Balance Fixes | Clear faults whose fix changes how the game plays | on |
| Unsure Or Intended | Things the game may well mean | off |
| Ribbon Effects | Effects that seven ribbons promise and the game never gave them | on |
| Minor Changes | Small things that hardly touch play | most on |

## Balance Fixes (on)

### Vehicles

| Option | What it does |
|---|---|
| Sdkfz 222 Fires | The German armored car fires its 20 mm gun. Off: it aims but never fires, as in the game. |
| Turret Guns Fire to the Right | Tank turrets also fire at vehicles to their right. Off: only at those to their left. |
| Flak 30 Fires | The Flak 30 fires. Off: its gun points down the screen and never fires. |
| Boarding Springs No Ambush | Manning a vehicle leaves far ambush sites alone. Off: it can spring every ambush on the map. |
| Sabotage Stops All Blitzes | Partisan Sabotage stops motorcycle, Goliath and Panzer blitzes too. Off: they can still come. |
| The Crucible Spares Vehicles | The Crucible leaves your Stuart, jeep and truck on the map. Off: it can remove them. |
| Tigers Weak From Behind | Tigers and Churchills never deflect hits from behind. Off: they deflect half of those too. |
| Opel Passengers Take the Wheel | A passenger drives on when an Opel's driver is shot. Off: they all stay seated in the truck. |
| Tank Traps Always Stop Tanks | In Classic and Trench every tank trap stops a tank. Off: tanks often crush it and drive on. |
| Guns Have No Engine | Guns, launchers and carts take no engine or fuel tank hits. Off: some of them do. |
| .50 Destroyed and Repaired | A broken .50 is abandoned until a full repair rebuilds it. Off: it stays broken. |
| No Crew Out of the Naval Gun | A hit naval gun is not abandoned by its crew. Off: men can appear beside it. |
| German Gunners Bail Out Too | A gunner leaves an abandoned vehicle by himself. Off: only when the driver lives. |
| Jeep Crews Leave a Fire | The crew of a jeep gets out when it stands in a fire. Off: they stay seated. |
| Wespe Moves Itself | A Wespe that changes position moves itself. Off: it moves the newest vehicle, even yours. |
| Weasel Finds Your Squad | A Weasel brings its supplies to your squad. Off: it drives on to the Germans. |
| Engineers Repair by Experience | Experienced engineers and sappers repair more with a toolbox. Off: no more than anyone else. |
| Abandoned Stuart Frees the Call | You can call a Stuart while an abandoned one stands there. Off: it blocks the next call. |
| Halftrack Ambulance Heals | In Classic a halftrack ambulance heals as often as a real one. Off: only when idle for long. |
| Flamethrowers Drive Out Crews | Flamethrowers empty enemy guns and open vehicles they hit. Off: only fires do, as in the game. |
| Gassed Crews Stay Under Control | In Classic, crews driven out by gas still take your orders. Off: they act on their own, as in the game. |
| Crews Leave Damaged Tanks First | The more a tank is damaged, the likelier its crew leaves it. Off: undamaged tanks are left most. |
| AT Mines Hit What Sets Them Off | A plain AT mine hits the vehicle that sets it off. Off: it is only grazed when it passes to the side. |
| Vehicles Keep Their Roer Bank | At the Roer, a vehicle picks one bank and stays on it. Off: it changes banks at random, as in the game. |
| Vehicle MG Kills Are Counted | A wounded man killed by a vehicle's machine gun leaves a body and counts. Off: he vanishes. |
| Blown Apart Officers Give XP | An officer blown apart by a vehicle's machine gun gives his experience. Off: nothing. |
| Halftracks Spare Friends | A halftrack's second gun never fires at its own side. Off: it can when the target changes. |
| Rocket Launchers Need a Crew | A Nebelwerfer or Land Mattress without a crew does not fire at vehicles. Off: it does. |
| Converted Halftrack Has No MG | A converted halftrack takes no gunner for the machine gun it gave up. Off: he gets in and fires it. |
| M20 and Flak 30 Main Gun | M20 and Flak 30 have no main gun to lose. Off: it is reported destroyed while they fire on. |
| Repair Keeps the Recall | A full repair keeps a vehicle's time left and turret angle. Off: its time starts anew. |
| Repair Broken Parts Any Time | Outside Classic, broken parts can be repaired on a vehicle at full health. Off: nothing to repair. |
| Pak 36 Ignores Empty Vehicles | A Pak 36 loads shaped charges only for crewed vehicles nearby. Off: for abandoned ones too. |
| Fire Drives Off Pak 36 Crews | The crew of a Pak 36 leaves a gun that stands in a fire. Off: only the crews of other guns do. |
| No Manning a Burning Gun | Germans wait until the fire is out before they man a gun again. Off: they climb into the flames. |
| Hit Puma Backs Off | A Puma hit by an anti-tank round backs off. Off: a Puma that fires one does. |
| Near Misses Unload Horse Carts | Men get off a horse cart when a vehicle's burst just misses it. Off: they stay on it. |
| Tank Traps Break When Driven In | Only a vehicle driving into them breaks dragon's teeth and tank traps. Off: any vehicle near them. |
| Air Bursts Hit All Pak 36 Crews | Air bursts also hit the crew of a Pak 36 with a shaped charge loaded. Off: they are spared. |
| Air Bursts Hit More Open Vehicles | Air bursts also hit the crews of Wespe, Nebelwerfer and Flakpanzer. Off: they are spared. |
| Emplaced .50 Damages Vehicles | Bullets of the emplaced .50 damage light vehicles, as those of a jeep do. Off: they do no damage. |
| Land Mattress Finishes Its Move | In Classic, a Land Mattress you have sent somewhere gets there before it fires again. |
| Ambulances Stop Bleeding Nearby | An ambulance stops frangible bleeding only within its reach. Off: it does so on the whole map. |
| Downed Men Are Not the Front | You may place a .50 cal or Bofors near your soldiers even if a downed man lies far ahead of them. |
| Hedgerow Ribbon Counts Once | A Stuart called by an officer stays 30, 60 or 90 s longer, as the ribbon says. Off: twice that. |
| Body Guns Turn the Short Way | A standing StuG, Priest or towed gun turns to its target the short way. Off: at times nearly all round. |
| Pak 36 Saves Its Big Charge | A Pak 36 fires its shaped charge only at vehicles within 600 px. Off: at any target, men included. |
| Broken Launchers Stop Firing | A Nebelwerfer or Land Mattress with its main gun inoperable is silent. Off: it fires on. |
| Bullets Do Not Button Goliaths | Bullets that hit a Goliath do not hold it up, as nobody sits in it. Off: they stop it for 5 seconds. |
| Guns Follow Moving Vehicles | Main guns of both sides stay aimed at a vehicle that drives. Off: they rarely fire at one that crosses. |
| Artillery Spares Close Vehicles | Howitzers, Wespes and rocket launchers fire at vehicles only beyond 2000 px, as at men. Off: at any range. |
| Classic Repairs Broken Parts | In Classic, repairing a vehicle to full health mends its broken parts too. Off: they stay broken. |
| Fire Clears Open Vehicles | Fire also drives crews out of halftracks, 222, Flakpanzer, howitzers and Nebelwerfer. Off: they stay. |
| Heavy Hits Destroy at Once | Half the direct hits by howitzer shells, AT mines and precision shells destroy a vehicle at once. Off: none. |

### Weapons

| Option | What it does |
|---|---|
| TNT Craters Give Cover | Craters of TNT and satchel charges give cover, as those of B-17 bombs. Off: they are flat. |
| Blasts Fell All Trees | Explosives fell every tree and rock in reach. Off: every second one can stay. |
| Flamethrowers Close In | Flamethrower men close in to where the flame reaches. Off: they also spray from too far away. |
| No Blind Spot Straight Down | Flames, extinguishers and vehicles see what is straight below them. Off: they miss it. |
| Looted Incendiary Rounds | Looted incendiary rounds also work in the Campaign. Off: only in Classic. |
| Luftwaffe Fliegerfausts | Some Luftwaffe soldiers carry a Fliegerfaust, which they can fire and you can loot. |
| Panzerfausts Reveal the Shooter | A German who fires a Panzerfaust or Panzerschreck is spotted, as one who fires a rifle is. |
| No Doubled Anti-Tank Rifles | A set up anti-tank rifle is folded before it is dropped. Off: it is doubled. |
| Anti-Tank Rifles Aim First | An anti-tank rifle set up in a burst is aimed first. Off: it fires at once. |
| Rifle Grenades Need a Rifle | Rifle grenades need a gun that can fire them. Off: in Classic any gun does at infantry. |
| Grenades Leave Workshops | Grenades thrown in a workshop or tobruk get outside. Off: they hit the wall in front. |
| Jams End With the Mission | Jammed guns are cleared between missions. Off: a jam goes into the next battle. |
| Flames End With the Fuel | Flames stop when the flamethrower is used up. Off: they last up to 4 seconds more. |
| Armor Piercing Rounds Work | Bought AP rounds work, looted ones on all cover. Off: only looted ones, on round cover. |
| Match Rounds Reach Further | Match grade rounds add 5% range, as their text says. Off: they take 5% away. |
| Anti-Tank Near Misses Scare | A near miss of an anti-tank rifle costs the man morale. Off: it does nothing. |
| Mortarmen Use Their Rifle | A mortarman with a friend close by uses his rifle. Off: he does nothing. |
| Incendiary Misses Start Fires | Incendiary rounds that miss can start a small fire where they land (5%), as their text says. |
| Bazookas Ignore Far Vehicles | A vehicle too far to shoot at no longer holds up a bazooka man. Off: he stands idle. |
| Snipers Reach Spotted Guns | Your snipers fire at spotted guns and vehicles at any range, as at men. Off: only within 1000 px. |
| Panzerfausts Need to See Supplies | Germans fire Panzerfausts at supply depots and HQ tents only when they can see them. |
| No Mortar Fire Under Cover | German mortars under tents, trees and nets do not fire at vehicles. Off: they do. |
| Bursts Stay on Living Targets | Machine gun bursts jump only to enemies alive and in sight. Off: also to the dead and unseen. |
| Bazooka Men Use Their Rifle | Classic: bazooka men fire their rifle while they wait for the next rocket. Off: they do nothing. |
| Flamethrower Before Reloading | A man with a flamethrower uses it on enemies close by before he reloads or unjams his rifle. Off: after. |
| Satchels Reach Into Trenches | No trench or other cover saves a man from a satchel charge that goes off right beside him. |
| Scoped Garand Without a Bolt | Scoped Garands handed out from now on fire as fast as other Garands. Off: like a bolt action. |

### Soldiers

| Option | What it does |
|---|---|
| Perks Survive the Landing | The squad keeps its perks in NG+ and after a lost war. Off: Omaha swaps them for one random perk. |
| Commandos Carry Frags | Commandos from crates and Hasty Defense carry frags. Off: these come without. |
| Throws Are Not Cut Off | A burst that ends no longer stops the man's next throw. Off: the throw can be lost. |
| Throws From a Set Up Gun | Men behind an anti-tank rifle or bipod can throw and fire launchers. Off: they never finish. |
| Burning Men Stop Their Shot | A burning man drops his throw or launcher shot. Off: he still finishes it. |
| Burnt Men Count | Men who burn to death count as kills and casualties. Off: nobody counts them. |
| Observers Reload | A man at an observation post reloads and clears jams. Off: he never finishes. |
| Blitz Snipers Stay Snipers | Classic's SS and Fallschirmjager blitzes keep their snipers. Off: they get other guns. |
| SS Men Get Their Own Guns | SS men, officers and the Volkssturm get the guns rolled for them. Off: the last man on the map does. |
| Burning Stops Reloading | A man set on fire while reloading burns at once. Off: he reloads first, unharmed. |
| Frangible Wounds Are Treated | Bleeding from frangible rounds ends with the mission. Off: it goes on in the next one. |
| Replacements Have A Perk | Replacements who come during a battle have a perk like all others. Off: they have none. |
| Shoot Enemies at Tree Edges | Soldiers shoot at enemies they see at the edge of trees. Off: they stare at them and hold fire. |
| Notice Hidden Enemies Close By | An idle soldier notices a hidden enemy right beside him. Off: only one who aims or reloads does. |
| Own Speed Back After a Fire | A man who was on fire walks at his own speed again. Off: he keeps the speed of a burning man. |
| Extinguishers Not Wasted | Germans and AI men use an extinguisher only when able and near enough. Off: they often waste it. |
| Germans Judge Depot Distance | Germans flare supply depots and throw no grenade from right beside one. Off: the other way round. |
| AT Men Also Fight Infantry | AT men fight infantry while a vehicle is near but out of sight. Off: they stand idle. |
| Snipers Pick Your Veterans | German snipers aim at the most experienced soldier they see. Off: at the first one in the list. |
| Zombies Do Not Shoot Vehicles | Zombies walk up to vehicles. Off: they fire rifles, grenades and Panzerfausts at them. |
| Slopes Away From the Screen | Soldiers away from the screen get up slopes too. Off: they fall again and again. |
| Melee Leaves Gun Skill Alone | The skill Germans fight hand to hand with counts from the first blow and no longer changes their aim. |
| Panicking Men Run Back | A panicking man runs back from where he stands. Off: he may run on towards the enemy. |
| No Fire at Men Blown Apart | Soldiers stop firing at a man who was blown apart. Off: they fire at the bottom of the map. |
| No Leaflets While Panicking | Panicking soldiers do not stop to read leaflets. Off: they do. |
| Hold Spares Burning Men | H (hold) does not stop a burning soldier. Off: he stands still in flames. |
| Stop to Fire on Your Order | A man you order to fire a bazooka or rifle grenade stops for it, as for a frag, and does not walk on. |
| Zombies Only Use Their Claws | Zombies do not pick up loot, take nothing from depots and do not use flamethrowers. |
| No Extinguishing Through Walls | An extinguisher only puts out fires and men in its line of sight, as a blast only hurts those. |
| Downed Men Burn Lying Down | A downed man who catches fire stays down, instead of getting up and running about in flames. |
| Bacon Strips Work | Mud that puts out a fire gives the medal too, and its 50% to put himself out works, once per fire. |
| Classic Waves Stay Ahead | Classic waves appear ahead of your most forward soldier. Off: they can appear between him and your rear. |
| Hold Looted Contact Frags | In Classic your men keep looted contact frags until you order the throw with a right click. |
| Gunners Fire at Spotted Enemies | Machine gunners of both sides fire at spotted enemies up to 1280 px, as all others do, also at night. |

### Skills And Loot

| Option | What it does |
|---|---|
| Looted Leuchtpistole Works | AI soldiers who loot one can fire it. Off: they get as many empty pistols as it had shots. |
| German Crates Stay | German crates stay until they are found. Off: they vanish after 16 minutes. |
| Supply Drops Land on the Map | Supply drops always land on the map. Off: near its ends they can land outside. |
| Dead Men Drop All They Carry | The fallen also drop a looted Fliegerfaust or contact frag. Off: these are lost. |
| AI Soldiers Swap Loot Once | AI soldiers pause after taking an item. Off: they can swap two items back and forth. |
| Kits Must Be in Hand | A med kit or toolbox that was put down cannot be used. Off: an open prompt still works. |
| No Pickup During a Throw | A man finishes his throw before he takes an item. Off: the thrown item is doubled. |
| Mine Detector Has a Range | A sapper's detector only finds mines within its range. Off: on the whole map. |
| Skills End With the Mission | Flamethrower, camouflage and supply box end with the mission. Off: the rest is carried on. |
| Smoke Skill Spares Loot | The smoke skill leaves a looted smoke grenade alone. Off: it uses it up. |
| Pioneers Carry Five Mines | A combat pioneer can carry up to five HE mines. Off: only one. |
| Boys Rifles Come Loaded | Boys rifles from the Weasel and AI opened crates have 10 rounds. Off: none. |
| New Extinguishers Are Kept | An extinguisher taken while the last one sprays is kept. Off: it is lost. |
| Perk Loot Comes Loaded | Launchers and rifles from the Loot Enthusiast perk have rounds. Off: they are empty. |
| AI Panzerschrecks Stay Loaded | A Panzerschreck taken by an AI soldier keeps its rocket. Off: the rocket is lost. |
| Johnson LMG in the Loot | The Johnson light machine gun turns up as a very rare Allied gun (1 in 200). |
| Germans Use the Whole Depot | Germans at a supply depot can take all it holds, more of it later in the war, not just five items. |
| Failed Fortify Costs Nothing | The skill is kept when a place cannot be fortified. Off: it is used up for nothing. |
| Workshops Can Be Fortified | A sapper can fortify a workshop. Off: the game does not take it for a building. |
| Trench Rank When Bar Is Full | A Trench promotion comes when the shown xp is reached. Off: it takes one point more. |
| Assassination Works | Assassination triples the damage of the next hit in close combat. Off: the skill does nothing. |
| Observers Use Their Gear | An observing man can fire flares, throw grenades and use launchers. Off: he never gets to it. |
| One Strike For Each Cooldown | While a radioman calls, his bomb and artillery are locked. Off: he can call a second strike. |
| Refused Vehicles Cost Nothing | Calling a Stuart or jeep while one is there costs no cooldown. Off: it costs 5 minutes. |
| Healed Men Get Up | A downed man healed by Spirit of the 29th or morphine gets up. Off: he stays down. |
| Mark Target Costs When Used | Mark Target only costs its cooldown once a target is marked. Off: the button alone costs it. |
| One Warfare Station Is Enough | One Electronic Warfare station gives the 5% chance to reveal all enemies. Off: it takes two. |
| Depot Odds at Trench One | A supply depot at your first trench has the lowest odds for loot (5%) instead of those of the third (15%). |
| Alarm Kits From the Depot | "An alarm kit" from a depot is one, not a Blendkorper. Needs Germans Use the Whole Depot. |
| New Orders Cancel a Pickup | A man sent to grab an item and then sent elsewhere does not grab what lies at the new place. |
| Counter Intel Hits the Callers | Counter Intelligence drops a German support call on those who made it. Off: about 1200 px further on. |
| AI Soldiers Keep Intel | Germans and allied AI soldiers who pick up intel keep it. Off: it becomes an alarm kit, as in the game. |
| Every Soldier Spots Mines | Mines are spotted by each man on his own, not one every 10 seconds for the whole squad. |
| Defensive Positions Use The Shovel | Building a defensive position in Classic uses up the shovel. Off: one shovel builds any number. |

### Battle Conditions And Maps

| Option | What it does |
|---|---|
| Condition Vehicles on D-Day | Motorized Infantry and Stray Cat bring their vehicle on D-Day too. Off: it never comes there. |
| Standardization Takes All Guns | Standardization also takes the MG15 and the MP41. Off: these are overlooked. |
| Butter Bar After Flanking | Butter Bar drawn after flanking brings its lieutenant. Off: nobody comes and the map gives 0 xp. |
| Tactical Advantage Applies Once | Rerolled conditions count once. Off: bonuses and the change of map length count twice. |
| Rations Give Back Max Health | After flanking, max health returns to what it was. Off: K Rations or Warm Meal can change it for good. |
| No Reroll After A Retreat | Tactical Advantage is locked after the first try, as its text says. Off: it is open once more. |
| Rear Echelon Thins The Germans | Rear Echelon removes one German for each day behind. Off: it does nothing, as in the game. |
| Your Mortars Hold Their Fire | In a counterattack only German mortars shell your line. Off: your own mortar men do it too. |
| Workshops Cover Their Floor | On new maps a workshop gives cover up to its walls. Off: a strip along two walls gives none. |
| Pinch Maneuver Removes Ten | Pinch Maneuver removes 10 fortifications. Off: it strips the map of sandbags and trenches, as in the game. |
| Day Of Defeat Lowers Morale | Day of Defeat takes its 5 morale from the Germans. Off: they get the Allied bonus instead. |
| H-Hour Brings Its Tanks | H-Hour puts one German and one Allied vehicle on the map. Off: it brings none, as in the game. |
| Old And New Maps Change The Spread | Old Maps spreads friendly artillery and air strikes 10% wider, New Maps 10% less. Off: neither does anything. |
| D-Day Keeps Its XP | Secondary Duties and Butter Bar cost no xp on D-Day, where crate and lieutenant never come. Off: 0 xp. |
| Bunkers Fall In Three Blasts | One blast takes a concrete bunker one stage further. Off: a single blast can bring all of it down. |
| Bare Maps Keep Their Length | A map without scenery keeps its length on a restart. Off: its end moves off the map and you win at once. |
| No Gun At The D-Day Ramp | On D-Day the ZB60 and tobruks keep away from the ramp. Off: one can stand right beside it. |
| No Hidden Conditions In Classic | Classic ignores battle conditions it never shows. Off: two of them can still apply unseen. |
| Air Superiority Also In Counters | Air Superiority stops the German strafes of a counterattack too. Off: they come all the same. |
| Link Up Counts Once Made | A retreat after the link up costs no extra days and keeps it. Off: it is lost, as in the game. |
| No Germans From The Sea | On D-Day no Jägers of the last campaign come from behind. Off: they can come out of the water. |
| Maverick's Planes Come Once | Maverick gives its three planes once a map. Off: every new attempt adds three more, as in the game. |
| Earned Trust Doubles Once | Each man loses twice the morale for a casualty. Off: it doubles again for every man nearby. |
| No Ambush at the Start Line | On new maps, ambushes and barbed wire keep off the start line. Off: some stand right there. |
| Last Stand Bunker of Concrete | On new maps, the last stand bunker blocks sight and takes hits like concrete. Off: one hit ends it. |
| Bridges Clear Naval Guns | On new maps, a bridge that clears a naval gun's bunker removes the gun too. Off: it stays behind. |
| Rain Stays Out of Houses | Rain does not put out fires inside houses. Off: it does. |
| The Crucible Keeps the Tiger | With Tiger Hunt, The Crucible leaves the Tiger on the map. Off: it can remove it. |
| The Crucible Clears All Armor | The Crucible removes every German vehicle. Off: it can leave every second one standing. |
| Rations for Newcomers Too | Men who join during a mission get the max health of K Rations or Warm Meal too, until it ends. |
| Germans on the Whole Map | With Hail Mary or Tactical Opportunity the Germans are spread over the new length of the map. |
| No Trenches in Water | Your engineers cannot dig a trench in a river or pond. Off: they can, as in the game. |
| Mazocore Friends Arrive With You | Allies of a battle condition join when you enter its sector. Off: they wait ahead among the Germans. |
| Mazocore Men in Trees Join | A lone ally hiding in the trees joins once you reach him. Off: he stays in his tree for good. |
| No Bunkers at the Start Line | New maps have no German bunker, pillbox or naval gun within 1280 px of the start line. |
| Equal Omaha Tank Traps | The one Omaha tank trap with 50% cover gives 40%, like all others. Off: it keeps its 50%. |

### Ribbons

| Option | What it does |
|---|---|
| Ribbon Gives Magnum Rounds | Guns that come with magnum rounds through a ribbon have them. Off: only their sound. |
| Special Operations Is Earned | Commandos called with TP count for the Special Operations ribbon. Off: it can never be earned. |
| Armory Mastery And Command | 500 and 1000 weapon upgrades earn their ribbons. Off: only the first of the three can be earned. |
| D-Day Honor In Every Campaign | D-Day with Honor counts the dead of this campaign only. Off: those of the whole career. |
| Aachen Ribbons Save Days | All three Aachen ribbons can save the day of a retreat. Off: Siegfried with Honor does it for one. |
| Ardenne Merit Brings Its Sherman | Ardenne with Merit gives its 20% for a Sherman. Off: the plain ribbon gives it, Merit nothing. |
| Brest Ribbons Give Their Damage | Brest ribbons raise explosion damage. Off: the Outskirts of Brest ribbons do it instead. |
| Roer Ribbons Lift Your Men | The Roer ribbons restore the morale of the man who made the kill. Off: that of the dead German. |
| Assault Ribbon For Called Men | Men called with TP get the Assault Ribbon's +3 rifle skill too. Off: only those of the start. |
| Every Officer Gives Experience | Officers of blitzes and alarm kits give 500 xp when killed. Off: they give none. |
| Officers Shot In Cars Count | An officer shot in his staff car gives his experience and insignia. Off: he gives nothing. |
| St-Lo Uses No Other Replacement | A St-Lo ribbon replacement leaves the battle condition's alone. Off: it uses one of them up. |
| Field Artillery Counts Kills Only | The Field Artillery ribbon counts Germans killed by shells, not every body on the map with each shell. |
| Sector Ribbons on the Last Map | A sector's ribbon comes when its last map is won, not a map later or earlier; Heart of Germany at 300. |
| Gallantry Ribbon in Trench | In Trench a rescue with the Gallantry ribbon gives your soldiers its 1 xp, as its message says. |
| Lost Wings Turn Bronze | Failing the Airborne Challenge turns silver or gold wings bronze instead of taking them away. |
| Cologne Spares Extinguishers | The Cologne ribbon's chance not to use up a looted item also works for fire extinguishers. |
| Purple Heart From a Med Kit | A downed man brought back with a med kit earns the Purple Heart, as from a medic. |

## Unsure Or Intended (off)

### Vehicles

| Option | What it does |
|---|---|
| Goliaths Go Off at Once | A Goliath with an enemy in its blast goes off at once. Off: it waits for a chance, and may drive on. |
| Blocked Tanks Push Nobody | An Allied vehicle too close to fire leaves the other one alone. Off: each try shifts the other's course. |

### Ribbons

| Option | What it does |
|---|---|
| Keener Only for Won Missions | The Keener achievement (all four grades at A) is only given for a mission you won. |
| Raider Medal for Night Wins | The Raider Medal counts night missions a soldier won, not every start and retry of one. |

## Ribbon Effects

| Option | What it does | Starts |
|---|---|---|
| Combat Ribbon | Kill 100 enemies, +1 damage to all attacks. | on |
| Veteran Ribbon | Kill 1000 enemies, up to +10 damage to all attacks. | on |
| Kyoto Ribbon | Destroy 250 trees, destroyed trees have 1% to drop an item. | on |
| Urb Anatomy Ribbon | Gib 250 enemies, medics heal 5% faster. | on |
| Victory Ribbon | Command abilities timer set to 2 min instead of 30. 5% to proc per campaigns finished. | on |
| Ranger Grave Ribbon | Dig 250 shell scrapes in Classic. Future shell scrapes have 10% to not consume the shovel. | on |
| ShellShock Ribbon | Receive 1000 shells. Enemy arty and mortars will drop one less round. | on |

## Minor Changes

| Option | What it does | Starts |
|---|---|---|
| Broom Leaves Leaflets | The clean-up button no longer sweeps away enemy propaganda leaflets. | on |
| Portraits Keep to the Map | The second click on a portrait no longer moves the camera past the ends of the map. | on |
| Planes Dark at Night | Planes are as dark as the ground in night battles, instead of in full daylight. | on |
| Turrets Can Be Heard | Turrets make a sound while they turn, as they did before 1.0. Off: they are silent. | on |
| Idle Turrets Look Around | The turret of a vehicle without a target looks around now and then. Off: it stays where it was. | on |
| Only Shell Carriers Drop Shells | Halftracks without the 105 and the FFI car leave no tank shells. Off: their wrecks do. | on |
| No Small Rounds From Wrecks | Wrecks of the jeep, M20, ambulance and ZB60 leave no small rounds. They may stand for the load. | off |
| New Campaign Is on Schedule | On D-Day the main menu does not count the day itself. Off: a new Campaign is 1 day behind. | on |
| Intel Without Floating Texts | With floating texts off, what intel papers and interrogations found is announced instead of lost. | on |
| All Roofs Under the Mouse Fade | Every roof under the pointer fades, as a camouflage net over a pillbox. Off: only the nearest does. | on |
| Detected By Shows Once | The text that a vehicle has detected a man shows once, then not for 30 s. Off: for each vehicle. | on |
| Ranger Tab in Classic | In Classic, the panel of a soldier under the pointer shows a tab if he has had Ranger Training. | on |
