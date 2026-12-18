turf/tournydoor
	icon='turfs.dmi'
	icon_state="door2"
	density = 0
	name=""
	Enter(A)
		if(ismob(A))
			var/mob/M = A
			if(M.realplayer) M.loc = locate(175,33,7)
		else
			if(istype(A,/obj/)) return
turf/secretweaponentrance
	density=0
	opacity=1
	name=""
	icon = 'turfs.dmi'
	icon_state = "CS1"
	Enter(A)
		if(ismob(A))
			var/mob/M = A
			if(M.realplayer)
				if(M.dir==WEST) M.loc=locate(3,106,6)
				else M.loc=locate(6,106,6)
				M.safe=1
		else
			if(istype(A,/obj/)) return
turf
	TargetLoop
		layer=10
		Enter(A)
			if(istype(A,/obj/targetpractice/))
				var/obj/O=A
				if(istype(O,/obj/targetpractice/TargetF)) O.loc=locate(O.x+16,O.y,O.z)
				if(istype(O,/obj/targetpractice/TargetM)) O.loc=locate(O.x-14,O.y,O.z)
				if(istype(O,/obj/targetpractice/TargetB)||istype(O,/obj/targetpractice/TargetG)) O.loc=locate(O.x+12,O.y,O.z)

turf/godentrance
	density=1
	Enter(mob/M)
		if(istype(M,/mob)&&M.realplayer&&M.level>=1400&&M.stam>=M.Mstam)
			M.inhyren=0
			M.loc=locate(/turf/godexit)
		else return 0
turf/godexit
	density=1
	Enter(mob/M)
		if(istype(M,/mob)&&M.realplayer&&M.level>=1400)
			M.inhyren=0
			M.loc=locate(/turf/godentrance)
		else return 0
turf/redgodtag
	icon='redtag.dmi'
	icon_state="god"
turf/bluegodtag
	icon='bluetag.dmi'
	icon_state="god"
turf/arrows
	icon='reidir.dmi'
	density=1
	north
		icon_state="north"
	west
		icon_state="west"
	east
		icon_state="east"
	south
		icon_state="south"
turf/proc/wallexplodeftw()
	var
		icon/savicon=src.icon
		savstate=src.icon_state
		savopacity=src.opacity
	src.icon='wallexplode.dmi'
	src.icon_state=""
	src.opacity=0
	src.density=0
	spawn(600) if(src)
		src.icon=savicon
		src.icon_state=savstate
		src.opacity=savopacity
		src.density=1
turf/trohans_turf
	icon='turfs.dmi'
	icon_state="wall"
	density=1
	opacity=1
	destructablewall=1
turf/survival
	name=""
	urahara
	city
	abandonedstorage
turf/minigame/inviswall
	icon='minigame.dmi'
	density=1
	Enter(A)
		if(istype(A,/mob/)) return 0
		if(istype(A,/obj/minigame/cerolauncher/cero1)) return 1
		else if(istype(A,/obj/)) del(A)

turf/ambushzone
	cantshunpo=1
	ambushtrip
		density = 0
		name=""
		Entered(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.canbeambushed=1
			else if(istype(A,/obj/)) return 1
		Exited(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.canbeambushed=0
			else if(istype(A,/obj/)) return 1
turf
	monitorleftup
		icon='monitor.dmi'
		icon_state="leftup"
		density=1
	monitorrightup
		icon='monitor.dmi'
		icon_state="rightup"
		density=1
	monitorrightdown
		icon='monitor.dmi'
		icon_state="rightdown"
		density=1
obj
	worldviewer
		density=0
	monitorrleftdown
		icon='monitor.dmi'
		icon_state="leftdown"
		verb
			Operate()
				set src in oview(2)
				if(!usr.viewingearth)
					var/obj/worldviewer/O = new(locate(73,123,1))
					O.owner=usr
					usr.client.eye=O
					usr.viewingearth=1
					usr<<"Only your view has changed, click the monitor icon to go back to your view."
					usr.client.perspective=EYE_PERSPECTIVE
					for(var/obj/monitorhud/M in world) usr.client.screen+=M
				else
					usr.viewingearth=0
					for(var/obj/monitorhud/M in world) usr.client.screen-=M
					usr.client.eye=usr
					for(var/obj/worldviewer/O in world) if(O.owner==usr) del(O)
	monitorhud
		icon='cards.dmi'
		icon_state="monitor"
		screen_loc="1,1"
		mouse_opacity=2
		Click()
			usr.viewingearth=0
			usr.client.eye=usr
			for(var/obj/worldviewer/O in world) if(O.owner==usr) del(O)
			usr.client.screen-=src
turf
	hollowspawn
	hollowspawn2
	hollowend
		density=1
		Enter(A)
			if(ismob(A)) del(A)
turf
	var/active=1
	var/diggable=0
	var/beendug=0
	trapdoor
		icon='trapdoor.dmi'
		icon_state="unused"
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(holdinghougyoku!=M.name&&M.realplayer)
					if(M.IShollow||(M.defender&&lasnochesinvasion&&!invasionregis))
						if(!M.trapdelay&&!src.active)
							if(M.espadarank!="")
								src.active=1
								M.trapdelay=1
								M<<"One minute set delay."
								spawn(600) if(M) M.trapdelay=0
								src.icon_state="unused"
								src.density=0
							else
								src.active=1
								M.trapdelay=1
								M<<"Two minute trap set delay."
								spawn(1200) if(M) M.trapdelay=0
								src.icon_state="unused"
								src.density=0
					else if(src.active)
						src.icon_state="used"
						M<<"You've slipped into a trap door!"
						M.loc=locate(97,74,2)
						src.active=0
						src.density=1
				if(!src.active) return
				else return 1
	invastrapdoor
		icon='trapdoor.dmi'
		icon_state="unused"
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(holdinghougyoku!=M.name&&M.realplayer)
					if(M.IShollow||(M.defender&&lasnochesinvasion&&!invasionregis))
						if(!M.trapdelay&&!src.active)
							if(M.espadarank!="")
								src.active=1
								M.trapdelay=1
								M<<"One minute set delay."
								spawn(600) if(M) M.trapdelay=0
								src.icon_state="unused"
								src.density=0
							else
								src.active=1
								M.trapdelay=1
								M<<"Two minute trap set delay."
								spawn(1200) if(M) M.trapdelay=0
								src.icon_state="unused"
								src.density=0
					else if(src.active)
						src.icon_state="used"
						M<<"You've slipped into a trap door!"
						M.loc=locate(rand(145,179),rand(67,90),13)
						src.active=0
						src.density=1
				if(!src.active) return
				else return 1
	bookretrieve
		density=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(usr.findakane==2&&M.realplayer)
					usr.findakane=3
					usr<<"<font size=3><font color=red>You've retrieved Akane's book."
					usr.objective="You've retrieved Akane's book, now head back to him."
				return 0
	densething
		density=1
		indestructable=1
obj/var/yusuck=10
turf/var/owner
obj/targetthing
	icon='target.dmi'
	name=""
	density=1
turf
	cantshunpo
		cantshunpo=1
	house
		icon = 'house1.bmp'
		density = 1
	GrassMiddle
		icon='turfs.dmi'
		icon_state="grass"
		name=""
		diggable=1
	NewGrass
		icon='turfs.dmi'
		icon_state="newgrass"
		name=""
		diggable=1
	Fork
		icon='turfs.dmi'
		icon_state="fork"
		name=""
		density=1
	Swords
		icon='swords.dmi'
		name=""
		density=1
	BarberPole
		icon='turfs.dmi'
		icon_state="barberpole"
		name=""
		density=1
	Squad1
		icon='SquadHouseNumbers.dmi'
		icon_state = "1"
		name=""
		density=1
	Squad2
		icon='SquadHouseNumbers.dmi'
		icon_state = "2"
		name=""
		density=1
	Squad3
		icon='SquadHouseNumbers.dmi'
		icon_state = "3"
		name=""
		density=1
	Squad4
		icon='SquadHouseNumbers.dmi'
		icon_state = "4"
		name=""
		density=1
	Squad5
		icon='SquadHouseNumbers.dmi'
		icon_state = "5"
		name=""
		density=1
	Squad6
		icon='SquadHouseNumbers.dmi'
		icon_state = "6"
		name=""
		density=1
	Squad7
		icon='SquadHouseNumbers.dmi'
		icon_state = "7"
		name=""
		density=1
	Squad8
		icon='SquadHouseNumbers.dmi'
		icon_state = "8"
		name=""
		density=1
	Squad9
		icon='SquadHouseNumbers.dmi'
		icon_state = "9"
		name=""
		density=1
	Squad10
		icon='SquadHouseNumbers.dmi'
		icon_state = "10"
		name=""
		density=1
	Squad11
		icon='SquadHouseNumbers.dmi'
		icon_state = "11"
		name=""
		density=1
	Squad12
		icon='SquadHouseNumbers.dmi'
		icon_state = "12"
		name=""
		density=1
	Squad13
		icon='SquadHouseNumbers.dmi'
		icon_state = "13"
		name=""
		density=1
	GrassLeft
		icon='turfs.dmi'
		icon_state="grassedgeL"
		name=""
	GrassRight
		icon='turfs.dmi'
		icon_state="grassedgeR"
		name=""
	GrassUp
		icon='turfs.dmi'
		icon_state="grassedgeT"
		name=""
	GrassDown
		icon='turfs.dmi'
		icon_state="grassedgeB"
		name=""
	cross
		icon='turfs.dmi'
		icon_state="cross"
		name=""
	Blanket1
		icon='turfs.dmi'
		icon_state="blanket1"
		name=""
	Blanket2
		icon='turfs.dmi'
		icon_state="blanket2"
		name=""
	Blanket3
		icon='turfs.dmi'
		icon_state="blanket3"
		name=""
	Blanket4
		icon='turfs.dmi'
		icon_state="blanket4"
		name=""
	floor7
		icon='turfs.dmi'
		icon_state="floor7"
		name=""
	bedbottom
		icon='bed.dmi'
		icon_state="1"
		name=""
		density=1
	bedtop
		icon='bed.dmi'
		name=""
	Dirt
		icon='turfs.dmi'
		icon_state="dirt"
		name=""
		diggable=1
	NewDirt
		icon='turfs.dmi'
		icon_state="newdirt"
		name=""
		diggable=1
	Chair13
		icon='turfs.dmi'
		icon_state="chair13"
		name=""
	Chair14
		icon='turfs.dmi'
		icon_state="chair14"
		name=""
	NewBench
		icon='turfs.dmi'
		icon_state="newbench"
		name=""
	Mailbox
		icon='turfs.dmi'
		icon_state="mailbox"
		name=""
		density=1
	floor
		icon='turfs.dmi'
		icon_state="floor"
		name=""
	floor2
		icon='turfs.dmi'
		icon_state="floor3"
		name=""
	floor22
		icon='turfs.dmi'
		icon_state="floor3"
		name=""
		density=1
		opacity=1
	floor3
		icon='turfs.dmi'
		icon_state="floor2"
		name=""
	Eyes
		icon='turfs.dmi'
		icon_state="eyes"
		name=""
	Portal
	 icon='turfs.dmi'
	 icon_state="portal"
	 name=""
turf
	densify
		density = 1
		indestructable=1
		name=""
	opacify
		opacity = 1
		density = 1
		indestructable=1
		layer=999
		name=""
		Enter(A)
			if(ismob(A)) return 0
			else
				if(istype(A,/obj/)) walk(0,A)
	undenseOpacify
		opacity = 1
		indestructable=1
		layer=999
		name=""
	SandMiddle
		icon = 'turfs.dmi'
		icon_state = "sand"
		name=""
		diggable=1
	NewSand
		icon = 'turfs.dmi'
		icon_state = "newsand"
		name=""
		diggable=1
	sandLeft
		icon='turfs.dmi'
		icon_state="sandedgeL"
		name=""
	sandRight
		icon='turfs.dmi'
		name=""
		icon_state="sandedgeR"
	sandUp
		name=""
		icon='turfs.dmi'
		icon_state="sandedgeT"
	sandDown
		name=""
		icon='turfs.dmi'
		icon_state="sandedgeB"

	DsandLeft
		icon='turfs.dmi'
		icon_state="sandedgeL"
		name=""
		density=1
	DsandRight
		icon='turfs.dmi'
		name=""
		icon_state="sandedgeR"
		density=1
	DsandUp
		name=""
		icon='turfs.dmi'
		icon_state="sandedgeT"
		density=1
	DsandDown
		name=""
		icon='turfs.dmi'
		icon_state="sandedgeB"
		density=1
	Dirt
		name=""
		density = 0
		icon = 'turfs.dmi'
		icon_state = "dirt"
	Water
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "water"
	NewWater
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "newwater"
	Water2
		name=""
		icon='turfs.dmi'
		icon_state="water"
	NewWater2
		name=""
		icon = 'turfs.dmi'
		icon_state = "newwater"
	Black
		density = 1
		name=""
		icon = 'black.dmi'
		opacity=1
	Black2
		name=""
		icon = 'black.dmi'
	Lava
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "lava"
	swamp
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "swamp"
	swampgrass
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "swampgrass"
	Lava1
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "lava2"
	Lava2
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "halflava"
	CoolFloor1
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "coolfloor1"
	CoolFloor2
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "coolfloor2"
	CoolWall1
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "coolwall1"
	CoolWallBall
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "coolwall1"
	Coolsteps
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "stepsomfg"
		name=""
	Demonsand
		density = 0
		diggable=1
		icon = 'turfs.dmi'
		icon_state = "demonsand"
		name=""
	Bush
	 density = 1
	 name=""
	 icon = 'turfs.dmi'
	 icon_state = "bush"
	hospital
	 density = 0
	 layer=MOB_LAYER+99
	 icon = 'Hospital1.png'
	 name=""
	 density=1
	uraharahouse
	 density = 0
	 layer=MOB_LAYER+99
	 icon = 'uraharahouse.dmi'
	 name=""
	 density=1
	vaizardhideout
	 density = 0
	 layer=MOB_LAYER+99
	 icon = 'vaizardhideout.dmi'
	 name=""
	 density=1
	streetlamp1
	 density = 0
	 layer=MOB_LAYER+99
	 icon = 'streetlight.dmi'
	 name=""
	 icon_state = "1"
	streetlamp2
	 density = 0
	 layer=MOB_LAYER+99
	 icon = 'streetlight.dmi'
	 name=""
	 icon_state = "2"
	treebush
	 density = 0
	 layer=MOB_LAYER+99
	 icon = 'treeBLN3.dmi'
	 name=""
	 icon_state = "full"
	treepine
	 icon = 'treeBLN2.dmi'
	 density=0
	 layer=MOB_LAYER+99
	 name=""
	Well
	 density = 1
	 icon = 'turfs.dmi'
	 icon_state = "well"
	 name=""
	Flower2
	 icon = 'turfs.dmi'
	 name=""
	 icon_state = "flower2"
	 diggable=1
	WFenceLeftSide
	 density = 1
	 icon = 'turfs.dmi'
	 name=""
	 icon_state = "Wfenceleftside"
	 destructablewall=1
	WFenceRightSide
	 density = 1
	 icon = 'turfs.dmi'
	 name=""
	 icon_state = "WFencerightside"
	 destructablewall=1
	Rocks1
	 density = 0
	 icon = 'turfs.dmi'
	 name=""
	 icon_state = "rocks1"
	Rocks2
	 density = 0
	 icon = 'turfs.dmi'
	 name=""
	 icon_state = "rocks2"
	WaterfallTop
	 density = 1
	 name=""
	 icon = 'turfs.dmi'
	 icon_state = "waterfalltop"
	WaterFallBot
	 density = 1
	 icon = 'turfs.dmi'
	 name=""
	 icon_state = "waterfallbot"



turf/school
	locker
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "lockers"
	scdesk
		name=""
		density = 1
		icon = 'turfs.dmi'
		icon_state = "scdesk"
	chalk
		density = 1
		icon = 'turfs.dmi'
		name=""
		icon_state = "chalk"
	chalkleft
		density = 1
		icon = 'turfs.dmi'
		name=""
		icon_state = "chalkleft"
	chalkmid
		density = 1
		icon = 'turfs.dmi'
		name=""
		icon_state = "chalkmid"
	chalkright
		density = 1
		icon = 'turfs.dmi'
		name=""
		icon_state = "chalkright"
	book
		density=1
		icon = 'turfs.dmi'
		name=""
		icon_state = "book1"
	chairnorth
		density=0
		icon = 'turfs.dmi'
		name=""
		icon_state="chair2"
		layer=MOB_LAYER+99
turf
	Dock2
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "dock2"
	Dock3
		density = 0
		icon = 'turfs.dmi'
		name=""
		icon_state = "dock3"
	RoadMid
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "road1"
	RoadLineUpDown
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "road2"
	RoadLineLeftRight
		density = 0
		name = ""
		icon = 'turfs.dmi'
		icon_state = "road3"
	RoadLeftEdge
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "RoadLeftV"
	RoadUpEdge
		density = 0
		name = ""
		icon = 'turfs.dmi'
		icon_state = "Road Left-H"
	RoadDownEdge
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "Road Right-H"
	RoadRightEdge
		density = 0
		name=""
		icon = 'turfs.dmi'
		icon_state = "RoadRightV"
	citywall
		density = 1
		icon = 'turfs.dmi'
		name=""
		icon_state = "citywall1"
	bench1
		icon = 'turfs.dmi'
		name=""
		icon_state = "bench1"
	bench2
		icon = 'turfs.dmi'
		icon_state = "bench2"
		name=""
	trash
		density = 1
		name=""
		icon = 'turfs.dmi'
		icon_state = "trash"
	flowers
		icon = 'turfs.dmi'
		icon_state = "flowers"
		name=""
		density=0
		diggable=1
	sidewalk
		icon = 'turfs.dmi'
		icon_state = "sidewalk"
		name=""
	SoulSocietyFloor
		icon = 'turfs.dmi'
		icon_state = "sand"
		name=""
		diggable=1
	SSFloor
		icon = 'turfs.dmi'
		name=""
		icon_state = "floor4"
	Colinfloor
		icon = 'turfs.dmi'
		name=""
		icon_state = "colinfloor"
	Colinwall
		icon = 'turfs.dmi'
		name=""
		icon_state = "colinwall"
	wallOpacity
		icon = 'turfs.dmi'
		name=""
		icon_state = "wall"
		density = 1
		opacity = 1
	wall
		icon = 'turfs.dmi'
		name=""
		icon_state = "wall"
		density = 1
		opacity=1
	wallfake
		icon = 'turfs.dmi'
		name=""
		icon_state = "wall"
		density = 0
		cantshunpo=1
		opacity=1
	wall1
		icon = 'turfs.dmi'
		name=""
		icon_state = "wall"
		density = 1
	chair
		icon = 'turfs.dmi'
		name=""
		icon_state = "chair"
	light1
		icon = 'turfs.dmi'
		name=""
		icon_state = "light1"
		density = 1
	light2
		icon = 'turfs.dmi'
		icon_state = "light2"
		name=""
		density=1
	fencemiddlebottom
		icon = 'turfs.dmi'
		icon_state = "fence1"
		name=""
		density = 1
		destructablewall=1
	fenceleftbottom
		icon = 'turfs.dmi'
		icon_state = "fenceleft"
		name=""
		density = 1
		destructablewall=1
	fencerightbottom
		icon = 'turfs.dmi'
		icon_state = "fenceright"
		density = 1
		name=""
		destructablewall=1
	fenceleftmid
		icon = 'turfs.dmi'
		icon_state = "fenceleftside"
		name=""
		density = 1
		destructablewall=1
	fencerightmid
		icon = 'turfs.dmi'
		icon_state = "fencerightside"
		density = 1
		name=""
		destructablewall=1
	fenceleftedge
		icon = 'turfs.dmi'
		icon_state = "fenceleftedge"
		density = 1
		name=""
		destructablewall=1
	fencerightedge
		icon = 'turfs.dmi'
		icon_state = "fencerightedge"
		name=""
		density = 1
		destructablewall=1
	ladder1
		icon = 'turfs.dmi'
		icon_state = "ladder1"
		name=""
	closedS
		icon = 'turfs.dmi'
		icon_state = "closedS1"
		name=""
		density = 1
	block
		icon = 'turfs.dmi'
		icon_state = "blockS1"
		name=""
		density = 0
	Parking1
		icon = 'turfs.dmi'
		icon_state = "parking1"
		name=""
	Parking2
		icon = 'turfs.dmi'
		name=""
		icon_state = "parking2"
	rail1
		icon = 'turfs.dmi'
		icon_state = "rail1"
		name=""
		density=1
	RoadS1
		icon = 'turfs.dmi'
		icon_state = "stopS1"
		name=""
	RoadS2
		icon = 'turfs.dmi'
		icon_state = "stopS2"
		name=""
	RoadS3
		icon = 'turfs.dmi'
		icon_state = "stopS3"
		name=""
	RoadS4
		icon = 'turfs.dmi'
		icon_state = "stopS4"
		name=""
	RoadS6
		icon = 'turfs.dmi'
		icon_state = "stopS5"
		name=""
	RoadS1
		icon = 'turfs.dmi'
		name=""
		icon_state = "stopS6"
	RoadS7
		icon = 'turfs.dmi'
		name=""
		icon_state = "stopS7"
	RoadS8
		icon = 'turfs.dmi'
		name=""
		icon_state = "stopS8"
	RoadS9
		icon = 'turfs.dmi'
		icon_state = "stopS9"
		name=""
	RoadS10
		icon = 'turfs.dmi'
		name=""
		icon_state = "stopS10"
	RoadS11
		icon = 'turfs.dmi'
		icon_state = "stopS11"
		name=""
	RoadS12
		icon = 'turfs.dmi'
		name=""
		icon_state = "stopS12"
	rail2
		icon = 'turfs.dmi'
		name=""
		icon_state = "rail2"
		layer = MOB_LAYER+1
	rail3
		icon = 'turfs.dmi'
		icon_state = "rail3"
		name=""
		layer = MOB_LAYER+1
	SideWalkz1
		icon = 'turfs.dmi'
		icon_state = "sidewalk"
		name=""
	SideWalkZ2
		icon = 'turfs.dmi'
		name=""
		icon_state = "sidewalk"
	Basketball1
		icon = 'turfs.dmi'
		icon_state = "bb1"
		name=""
		density = 1
	Basketball2
		icon = 'turfs.dmi'
		icon_state = "bb2"
		name=""
		density=1
	Basketball3
		icon = 'turfs.dmi'
		icon_state = "bb3"
		name=""
	Basketball4
		icon = 'turfs.dmi'
		name=""
		icon_state = "bb4"
	Basketball5
		name=""
		icon = 'turfs.dmi'
		icon_state = "bb5"
		density=1
	Trafficsign1
		name=""
		icon = 'turfs.dmi'
		icon_state = "trf1"
		density = 1
	Trafficsign2
		name=""
		icon = 'turfs.dmi'
		icon_state = "trf2"
		layer = MOB_LAYER+1
	Firehydrant
		name=""
		icon = 'turfs.dmi'
		icon_state = "firehy"
		density = 1
	NewsStand1
		name=""
		icon = 'turfs.dmi'
		icon_state = "newstand1"
		density = 1
	NewsStand2
		name=""
		icon = 'turfs.dmi'
		icon_state = "newstand2"
		density = 1
	CarFrontBlue
		name=""
		icon = 'turfs.dmi'
		icon_state = "carfront"
		density = 1
	CarBackBlue
		name=""
		icon = 'turfs.dmi'
		icon_state = "carback"
		density = 1
	CarFrontRed
		name=""
		icon = 'turfs.dmi'
		icon_state = "carfront2"
		density = 1
	CarBackRed
		name=""
		icon = 'turfs.dmi'
		icon_state = "carback2"
		density = 1
	CarFrontYellow
		name=""
		icon = 'turfs.dmi'
		icon_state = "carfront3"
		density = 1
	CarBackYellow
		name=""
		icon = 'turfs.dmi'
		icon_state = "carback3"
		density = 1
	CarFrontBlack
		icon = 'turfs.dmi'
		name=""
		icon_state = "carfront1"
		density = 1
	CarBackBlack
		icon = 'turfs.dmi'
		icon_state = "carback1"
		name=""
		density = 1
	SoulSocietyWallBottom
		icon='turfs.dmi'
		icon_state="SSwall"
		name=""
		density=1
	SoulSocietyWallTop
		name=""
		icon='turfs.dmi'
		icon_state="SSroof"
		density=0
		layer=MOB_LAYER+100
	SoulSocietyWallBottomLeft
		icon='turfs.dmi'
		name=""
		icon_state="SSwallleft"
		density=1
	SoulSocietyWallBottomRight
		icon='turfs.dmi'
		name=""
		icon_state="SSwallright"
		density=1
	SoulSocietyWallLeft
		icon='turfs.dmi'
		name=""
		icon_state="SSroofsideleft"
		density=1
	SoulSocietyWallRight
		icon='turfs.dmi'
		icon_state="SSroofsideright"
		density=1
		name=""
	SoulSocietyWallTLeft
		icon='turfs.dmi'
		icon_state="SSroofleft"
		density=1
		name=""
	SoulSocietyWallTRight
		icon='turfs.dmi'
		icon_state="SSroofright"
		density=1
		name=""
	FenceMiddle
		icon='turfs.dmi'
		icon_state="WFencemid"
		name=""
		density=1
		destructablewall=1
	FenceLeft
		icon='turfs.dmi'
		icon_state="WFenceleft"
		name=""
		density=1
		destructablewall=1
	FenceRight
		icon='turfs.dmi'
		icon_state="WFenceright"
		name=""
		density=1
		destructablewall=1
	Pot
		icon='turfs.dmi'
		icon_state="pot"
		density=1
		name=""
	Barrel
		icon='turfs.dmi'
		icon_state="barrel"
		name=""
		density=1
	Plant
		icon='turfs.dmi'
		icon_state="plant"
		density=1
		name=""
	treepalm
		icon='treeBLN.dmi'
		density=0
		layer=MOB_LAYER+99
		name=""
	treedead
		icon='treeBLN3.dmi'
		icon_state="none"
		density=0
		layer=MOB_LAYER+99
		name=""
	TableTopRight
		icon='turfs.dmi'
		icon_state="tabletopright"
		density=1
		name=""
	TableTopRightSafe
		icon='turfs.dmi'
		icon_state="tabletopright"
		density=0
		name=""
	TableBottomRight
		icon='turfs.dmi'
		icon_state="tablebottomright"
		name=""
	TableTopLeft
		icon='turfs.dmi'
		icon_state="tabletopleft"
		density=1
		name=""
	TableTopLeftSafe
		icon='turfs.dmi'
		icon_state="tabletopleft"
		density=0
		name=""
	TableBottomLeft
		icon='turfs.dmi'
		icon_state="tablebottomleft"
		name=""
turf/building
	Building1
		icon='turfs.dmi'
		name=""
		icon_state="0,0"
		density=1
	Building2
		icon='turfs.dmi'
		icon_state="1,0"
		name=""
		density=1
	Building3
		name=""
		icon='turfs.dmi'
		icon_state="2,0"
		density=1
	Building4
		name=""
		icon='turfs.dmi'
		icon_state="3,0"
		density=1
	Building5
		name=""
		icon='turfs.dmi'
		icon_state="4,0"
		density=1
	Building6
		name=""
		icon='turfs.dmi'
		icon_state="5,0"
		density=1
	Building7
		name=""
		icon='turfs.dmi'
		icon_state="0,1"
		density=1
	Building8
		name=""
		icon='turfs.dmi'
		icon_state="1,1"
		density=1
	Building9
		name=""
		icon='turfs.dmi'
		icon_state="2,1"
		density=1
	Building10
		name=""
		icon='turfs.dmi'
		icon_state="3,1"
		density=1
	Building11
		name=""
		icon='turfs.dmi'
		icon_state="4,1"
		density=1
	Building12
		name=""
		icon='turfs.dmi'
		icon_state="5,1"
		density=1
	Building13
		name=""
		icon='turfs.dmi'
		icon_state="0,2"
		density=1
	Building14
		name=""
		icon='turfs.dmi'
		icon_state="1,2"
		density=1
	Building15
		name=""
		icon='turfs.dmi'
		icon_state="2,2"
		density=1
	Building16
		name=""
		icon='turfs.dmi'
		icon_state="3,2"
		density=1
	Building17
		name=""
		icon='turfs.dmi'
		icon_state="4,2"
		density=1
	Building18
		name=""
		icon='turfs.dmi'
		icon_state="5,2"
		density=1
	Building19
		name=""
		icon='turfs.dmi'
		icon_state="0,3"
		density=1
	Building20
		name=""
		icon='turfs.dmi'
		icon_state="1,3"
		density=1
	Building21
		name=""
		icon='turfs.dmi'
		icon_state="2,3"
		density=1
	Building22
		name=""
		icon='turfs.dmi'
		icon_state="3,3"
		density=1
	Building23
		name=""
		icon='turfs.dmi'
		icon_state="4,3"
		density=1
	Building24
		name=""
		icon='turfs.dmi'
		icon_state="5,3"
		density=1
	Building25
		name=""
		icon='turfs.dmi'
		icon_state="0,4"
		density=1
	Building26
		name=""
		icon='turfs.dmi'
		icon_state="1,4"
		density=1
	Building27
		name=""
		icon='turfs.dmi'
		icon_state="2,4"
		density=1
	Building28
		name=""
		icon='turfs.dmi'
		icon_state="3,4"
		density=1
	Building29
		name=""
		icon='turfs.dmi'
		icon_state="4,4"
		density=1
	Building30
		name=""
		icon='turfs.dmi'
		icon_state="5,4"
		density=1
	Building31
		name=""
		icon='turfs.dmi'
		icon_state="0,5"
		density=1
	Building32
		name=""
		icon='turfs.dmi'
		icon_state="1,5"
		density=1
	Building33
		name=""
		icon='turfs.dmi'
		icon_state="2,5"
		density=1
	Building34
		name=""
		icon='turfs.dmi'
		icon_state="3,5"
		density=1
	Building35
		name=""
		icon='turfs.dmi'
		icon_state="4,5"
		density=1
	Building36
		name=""
		icon='turfs.dmi'
		icon_state="5,5"
		density=1
	Building37
		name=""
		icon='turfs.dmi'
		icon_state="0,6"
		density=1
	Building38
		name=""
		icon='turfs.dmi'
		icon_state="1,6"
		density=1
	Building39
		name=""
		icon='turfs.dmi'
		icon_state="2,6"
		density=1
	Building40
		name=""
		icon='turfs.dmi'
		icon_state="3,6"
		density=1
	Building41
		name=""
		icon='turfs.dmi'
		icon_state="4,6"
		density=1
	Building42
		name=""
		icon='turfs.dmi'
		icon_state="5,6"
		density=1
turf/townhouse
	House1
		icon='turfs.dmi'
		icon_state="0,0h"
		density=1
		name=""
	House2
		icon='turfs.dmi'
		icon_state="1,0h"
		density=0
		name=""
	House3
		icon='turfs.dmi'
		icon_state="2,0h"
		name=""
		density=1
	House4
		icon='turfs.dmi'
		icon_state="3,0h"
		name=""
		density=1
	House5
		name=""
		icon='turfs.dmi'
		icon_state="0,1h"
		density=1
	House6
		icon='turfs.dmi'
		icon_state="1,1h"
		name=""
		density=1
	House7
		icon='turfs.dmi'
		icon_state="2,1h"
		density=1
		name=""
	House8
		icon='turfs.dmi'
		icon_state="3,1h"
		name=""
		density=1
	House9
		icon='turfs.dmi'
		icon_state="0,2h"
		name=""
		density=1
	House10
		icon='turfs.dmi'
		icon_state="1,2h"
		name=""
		density=1
		name=""
	House11
		icon='turfs.dmi'
		icon_state="2,2h"
		density=1
		name=""
	House12
		icon='turfs.dmi'
		icon_state="3,2h"
		density=1
		name=""
	House13
		icon='turfs.dmi'
		icon_state="4,2h"
		density=1
		name=""
	House14
		icon='turfs.dmi'
		icon_state="0,3h"
		name=""
		density=1
	House15
		icon='turfs.dmi'
		icon_state="1,3h"
		name=""
		density=1
	House16
		icon='turfs.dmi'
		icon_state="2,3h"
		name=""
		density=1
	House17
		icon='turfs.dmi'
		icon_state="3,3h"
		density=1
		name=""
	House18
		icon='turfs.dmi'
		icon_state="0,4h"
		name=""
		density=1
	House19
		icon='turfs.dmi'
		icon_state="1,4h"
		name=""
		density=1
	House20
		icon='turfs.dmi'
		icon_state="2,4h"
		name=""
		density=1
	House21
		icon='turfs.dmi'
		icon_state="missing1h"
		name=""
		density=1

turf/Wbuilding
    SSbuilding1
        icon='turfs.dmi'
        icon_state="0,0w"
        density=1
        name=""
    SSbuilding2
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="1,0w"
    SSbuilding3
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="2,0w"
    SSbuilding4
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="3,0w"
    SSbuilding5
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="4,0w"
    SSbuilding6
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="0,1w"
    SSbuilding7
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="1,1w"
    SSbuilding8
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="2,1w"
    SSbuilding9
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="3,1w"
    SSbuilding10
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="4,1w"
    SSbuilding11
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="0,2w"
    SSbuilding12
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="1,2w"
    SSbuilding13
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="2,2w"
    SSbuilding14
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="3,2w"
    SSbuilding15
        name=""
        density=1
        icon='turfs.dmi'
        icon_state="4,2w"
    SSbuilding16
        density=1
        name=""
        icon='turfs.dmi'
        icon_state="0,3w"
    SSbuilding17
        density=1
        name=""
        icon='turfs.dmi'
        icon_state="1,3w"
    SSbuilding18
        density=1
        name=""
        icon='turfs.dmi'
        icon_state="2,3w"
    SSbuilding19
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="3,3w"
    SSbuilding20
        density=1
        icon='turfs.dmi'
        icon_state="4,3w"
        name=""
    SSbuilding21
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="0,4w"
    SSbuilding22
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="1,4w"
    SSbuilding23
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="2,4w"
    SSbuilding24
        density=1
        name=""
        icon='turfs.dmi'
        icon_state="3,4w"
    SSbuilding25
        density=1
        icon='turfs.dmi'
        icon_state="4,4w"
        name=""
    SSbuilding26
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="0,5w"
    SSbuilding27
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="1,5w"
    SSbuilding28
        density=1
        icon='turfs.dmi'
        name=""
        icon_state="2,5w"
    SSbuilding29
        density=1
        icon='turfs.dmi'
        icon_state="3,5w"
        name=""
    SSbuilding30
        density=1
        name=""
        icon='turfs.dmi'
        icon_state="4,5w"
    SSbuilding31
        density=1
        icon='turfs.dmi'
        icon_state="0,6w"
        name=""
    SSbuilding32
        density=1
        icon='turfs.dmi'
        icon_state="1,6w"
        name=""
    SSbuilding33
        density=1
        icon='turfs.dmi'
        icon_state="2,6w"
        name=""
    SSbuilding34
        density=1
        icon='turfs.dmi'
        icon_state="3,6w"
        name=""
    SSbuilding35
        density=1
        icon='turfs.dmi'
        icon_state="4,6w"
        name=""
    SSbuilding36
        density=1
        icon='turfs.dmi'
        icon_state="6,0w"
        name=""
    SSbuilding37
        density=1
        icon='turfs.dmi'
        icon_state="6,6w"
        name=""
    SSbuilding38
        density=1
        icon='turfs.dmi'
        icon_state="6,1w"
        name=""
turf/SoulSocietyH
	SShouse1
		density=1
		name=""
		icon='turfs.dmi'
		icon_state="0,0ss"
	SShouse2
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="1,0ss"
	SShouse3
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,0ss"
	SShouse4
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,0ss"
	SShouse5
		name=""
		density=0
		icon='turfs.dmi'
		icon_state="4,0ss"
	SShouse6
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,0ss"
	SShouse7
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,0ss"
	SShouse8
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="7,0ss"
	SShouse9
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="8,0ss"
	SShouse10
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="0,1ss"
	SShouse11
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="1,1ss"
	SShouse12
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,1ss"
	SShouse13
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,1ss"
	SShouse14
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="4,1ss"
	SShouse15
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,1ss"
	SShouse16
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,1ss"
	SShouse17
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="7,1ss"
	SShouse18
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="8,1ss"
	SShouse19
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="0,2ss"
	SShouse20
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="1,2ss"
	SShouse21
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,2ss"
	SShouse22
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,2ss"
	SShouse23
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="4,2ss"
	SShouse24
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,2ss"
	SShouse25
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,2ss"
	SShouse26
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="7,2ss"
	SShouse27
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="8,2ss"
	SShouse28
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="0,3ss"
	SShouse29
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="1,3ss"
	SShouse30
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,3ss"
	SShouse31
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,3ss"
	SShouse32
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="4,3ss"
	SShouse33
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,3ss"
	SShouse34
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,3ss"
	SShouse35
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="7,3ss"
	SShouse36
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="8,3ss"
	SShouse37
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="1,4ss"
	SShouse38
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,4ss"
	SShouse39
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,4ss"
	SShouse40
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="4,4ss"
	SShouse41
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,4ss"
	SShouse42
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,4ss"
	SShouse43
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="7,4ss"
	SShouse44
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="1,5ss"
	SShouse45
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,5ss"
	SShouse46
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,5ss"
	SShouse47
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="4,5ss"
	SShouse48
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,5ss"
	SShouse49
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,5ss"
	SShouse50
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="7,5ss"
	SShouse51
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="2,6ss"
	SShouse52
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="3,6ss"
	SShouse53
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="4,6ss"
	SShouse54
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="5,6ss"
	SShouse55
		name=""
		density=1
		icon='turfs.dmi'
		icon_state="6,6ss"
turf/buildinggray
	Building1
		name=""
		icon='turfs.dmi'
		icon_state="0,0g"
		density=1
	Building2
		name=""
		icon='turfs.dmi'
		icon_state="1,0g"
		density=1
	Building3
		name=""
		icon='turfs.dmi'
		icon_state="2,0g"
		density=1
	Building4
		name=""
		icon='turfs.dmi'
		icon_state="3,0g"
		density=1
	Building5
		name=""
		icon='turfs.dmi'
		icon_state="4,0g"
		density=1
	Building6
		name=""
		icon='turfs.dmi'
		icon_state="5,0g"
		density=1
	Building7
		name=""
		icon='turfs.dmi'
		icon_state="0,1g"
		density=1
	Building8
		icon='turfs.dmi'
		icon_state="1,1g"
		name=""
		density=1
	Building9
		icon='turfs.dmi'
		name=""
		icon_state="2,1g"
		density=1
	Building10
		icon='turfs.dmi'
		icon_state="3,1g"
		name=""
		density=1
	Building11
		icon='turfs.dmi'
		icon_state="4,1g"
		density=1
		name=""
	Building12
		icon='turfs.dmi'
		name=""
		icon_state="5,1g"
		density=1
	Building13
		icon='turfs.dmi'
		icon_state="0,2g"
		name=""
		density=1
	Building14
		icon='turfs.dmi'
		icon_state="1,2g"
		density=1
		name=""
	Building15
		icon='turfs.dmi'
		icon_state="2,2g"
		name=""
		density=1
	Building16
		icon='turfs.dmi'
		icon_state="3,2g"
		density=1
		name=""
	Building17
		icon='turfs.dmi'
		icon_state="4,2g"
		name=""
		density=1
	Building18
		icon='turfs.dmi'
		icon_state="5,2g"
		name=""
		density=1
	Building19
		icon='turfs.dmi'
		icon_state="0,3g"
		name=""
		density=1
	Building20
		icon='turfs.dmi'
		icon_state="1,3g"
		name=""
		density=1
	Building21
		icon='turfs.dmi'
		icon_state="2,3g"
		name=""
		density=1
	Building22
		icon='turfs.dmi'
		icon_state="3,3g"
		name=""
		density=1
	Building23
		icon='turfs.dmi'
		icon_state="4,3g"
		name=""
		density=1
	Building24
		icon='turfs.dmi'
		icon_state="5,3g"
		density=1
		name=""
	Building25
		icon='turfs.dmi'
		icon_state="0,4g"
		name=""
		density=1
	Building26
		icon='turfs.dmi'
		icon_state="1,4g"
		name=""
		density=1
	Building27
		icon='turfs.dmi'
		icon_state="2,4g"
		name=""
		density=1
	Building28
		icon='turfs.dmi'
		icon_state="3,4g"
		density=1
		name=""
	Building29
		icon='turfs.dmi'
		icon_state="4,4g"
		density=1
		name=""
	Building30
		icon='turfs.dmi'
		icon_state="5,4g"
		density=1
		name=""
	Building31
		name=""
		icon='turfs.dmi'
		icon_state="0,5g"
		density=1
	Building32
		name=""
		icon='turfs.dmi'
		icon_state="1,5g"
		density=1
	Building33
		name=""
		icon='turfs.dmi'
		icon_state="2,5g"
		density=1
	Building34
		name=""
		icon='turfs.dmi'
		icon_state="3,5g"
		density=1
	Building35
		name=""
		icon='turfs.dmi'
		icon_state="4,5g"
		density=1
	Building36
		name=""
		icon='turfs.dmi'
		icon_state="5,5g"
		density=1
	Building37
		name=""
		icon='turfs.dmi'
		icon_state="0,6g"
		density=1
	Building38
		name=""
		icon='turfs.dmi'
		icon_state="1,6g"
		density=1
	Building39
		name=""
		icon='turfs.dmi'
		icon_state="2,6g"
		density=1
	Building40
		name=""
		icon='turfs.dmi'
		icon_state="3,6g"
		density=1
	Building41
		name=""
		icon='turfs.dmi'
		icon_state="4,6g"
		density=1
	Building42
		name=""
		icon='turfs.dmi'
		icon_state="5,6g"
		density=1
turf/Wbuilding3
	Wbuilding1
		name=""
		icon='turfs.dmi'
		icon_state="0,0www"
		density=1
	Wbuilding2
		name=""
		icon='turfs.dmi'
		icon_state="1,0www"
		density=1
	Wbuilding3
		name=""
		icon='turfs.dmi'
		icon_state="2,0www"
		density=1
	Wbuilding4
		name=""
		icon='turfs.dmi'
		icon_state="0,1www"
		density=1
	Wbuilding5
		name=""
		icon='turfs.dmi'
		icon_state="1,1www"
		density=1
	Wbuilding6
		name=""
		icon='turfs.dmi'
		icon_state="2,1www"
		density=1
	Wbuilding7
		name=""
		icon='turfs.dmi'
		icon_state="0,2www"
		density=1
	Wbuilding8
		name=""
		icon='turfs.dmi'
		icon_state="1,2www"
		density=1
	Wbuilding9
		name=""
		icon='turfs.dmi'
		icon_state="2,2www"
		density=1
	Wbuilding10
		name=""
		icon='turfs.dmi'
		icon_state="0,3www"
		density=1
	Wbuilding11
		name=""
		icon='turfs.dmi'
		icon_state="1,3www"
		density=1
	Wbuilding12
		name=""
		icon='turfs.dmi'
		icon_state="2,3www"
		density=1
	Wbuilding13
		name=""
		icon='turfs.dmi'
		icon_state="0,4www"
		density=1
	Wbuilding14
		name=""
		icon='turfs.dmi'
		icon_state="1,4www"
		density=1
	Wbuilding15
		name=""
		icon='turfs.dmi'
		icon_state="2,4www"
		density=1
	Wbuilding16
		name=""
		icon='turfs.dmi'
		icon_state="0,5www"
		density=1
	Wbuilding17
		name=""
		icon='turfs.dmi'
		icon_state="1,5www"
		density=1
	Wbuilding18
		name=""
		icon='turfs.dmi'
		icon_state="2,5www"
		density=1
	Wbuilding19
		name=""
		icon='turfs.dmi'
		icon_state="0,6www"
		density=1
	Wbuilding20
		name=""
		icon='turfs.dmi'
		icon_state="1,6www"
		density=1
	Wbuilding21
		name=""
		icon='turfs.dmi'
		icon_state="2,6www"
		density=1
	Wbuilding22
		name=""
		icon='turfs.dmi'
		icon_state="0,7www"
		density=1
	Wbuilding23
		name=""
		icon='turfs.dmi'
		icon_state="1,7www"
		density=1
	Wbuilding24
		name=""
		icon='turfs.dmi'
		icon_state="2,7www"
		density=1
	Wbuilding25
		name=""
		icon='turfs.dmi'
		icon_state="0,8www"
		density=1
	Wbuilding26
		name=""
		icon='turfs.dmi'
		icon_state="1,8www"
		density=1
	Wbuilding27
		name=""
		icon='turfs.dmi'
		icon_state="2,8www"
		density=1
	Wbuilding28
		name=""
		icon='turfs.dmi'
		icon_state="0,9www"
		density=1
	Wbuilding29
		name=""
		icon='turfs.dmi'
		icon_state="1,9www"
		density=1
	Wbuilding30
		name=""
		icon='turfs.dmi'
		icon_state="2,9www"
		density=1
turf/buildingRed
	Building1
		name=""
		icon='turfs.dmi'
		icon_state="0,0r"
		density=1
	Building2
		name=""
		icon='turfs.dmi'
		icon_state="1,0r"
		density=1
	Building3
		name=""
		icon='turfs.dmi'
		icon_state="2,0r"
		density=1
	Building4
		name=""
		icon='turfs.dmi'
		icon_state="3,0r"
	Building5
		name=""
		icon='turfs.dmi'
		icon_state="4,0r"
		density=1
	Building6
		name=""
		icon='turfs.dmi'
		icon_state="5,0r"
		density=1
	Building7
		name=""
		icon='turfs.dmi'
		icon_state="0,1r"
		density=1
	Building8
		name=""
		icon='turfs.dmi'
		icon_state="1,1r"
		density=1
	Building9
		name=""
		icon='turfs.dmi'
		icon_state="2,1r"
		density=1
	Building10
		name=""
		icon='turfs.dmi'
		icon_state="3,1r"
		density=1
	Building11
		name=""
		icon='turfs.dmi'
		icon_state="4,1r"
		density=1
	Building12
		name=""
		icon='turfs.dmi'
		icon_state="5,1r"
		density=1
	Building13
		name=""
		icon='turfs.dmi'
		icon_state="0,2r"
		density=1
	Building14
		name=""
		icon='turfs.dmi'
		icon_state="1,2r"
		density=1
	Building15
		name=""
		icon='turfs.dmi'
		icon_state="2,2r"
		density=1
	Building16
		name=""
		icon='turfs.dmi'
		icon_state="3,2r"
		density=1
	Building17
		name=""
		icon='turfs.dmi'
		icon_state="4,2r"
		density=1
	Building18
		name=""
		icon='turfs.dmi'
		icon_state="5,2r"
		density=1
	Building19
		name=""
		icon='turfs.dmi'
		icon_state="0,3r"
		density=1
	Building20
		name=""
		icon='turfs.dmi'
		icon_state="1,3r"
		density=1
	Building21
		name=""
		icon='turfs.dmi'
		icon_state="2,3r"
		density=1
	Building22
		name=""
		icon='turfs.dmi'
		icon_state="3,3r"
		density=1
	Building23
		name=""
		icon='turfs.dmi'
		icon_state="4,3r"
		density=1
	Building24
		name=""
		icon='turfs.dmi'
		icon_state="5,3r"
		density=1
	Building25
		icon='turfs.dmi'
		name=""
		icon_state="0,4r"
		density=1
	Building26
		name=""
		icon='turfs.dmi'
		icon_state="1,4r"
		density=1
	Building27
		name=""
		icon='turfs.dmi'
		icon_state="2,4r"
		density=1
	Building28
		name=""
		icon='turfs.dmi'
		icon_state="3,4r"
		density=1
	Building29
		name=""
		icon='turfs.dmi'
		icon_state="4,4r"
		density=1
	Building30
		name=""
		icon='turfs.dmi'
		icon_state="5,4r"
		density=1
	Building31
		name=""
		icon='turfs.dmi'
		icon_state="0,5r"
		density=1
	Building32
		name=""
		icon='turfs.dmi'
		icon_state="1,5r"
		density=1
	Building33
		name=""
		icon='turfs.dmi'
		icon_state="2,5r"
		density=1
	Building34
		name=""
		icon='turfs.dmi'
		icon_state="3,5r"
		density=1
	Building35
		name=""
		icon='turfs.dmi'
		icon_state="4,5r"
		density=1
	Building36
		name=""
		icon='turfs.dmi'
		icon_state="5,5r"
		density=1
	Building37
		name=""
		icon='turfs.dmi'
		icon_state="0,6r"
		density=1
	Building38
		name=""
		icon='turfs.dmi'
		icon_state="1,6r"
		density=1
	Building39
		name=""
		icon='turfs.dmi'
		icon_state="2,6r"
		density=1
	Building40
		name=""
		icon='turfs.dmi'
		icon_state="3,6r"
		density=1
	Building41
		name=""
		icon='turfs.dmi'
		icon_state="4,6r"
		density=1
	Building42
		name=""
		icon='turfs.dmi'
		icon_state="5,6r"
		density=1
turf/buildingYellow
	Building1
		name=""
		icon='turfs.dmi'
		icon_state="0,0y"
		density=1
	Building2
		name=""
		icon='turfs.dmi'
		icon_state="1,0y"
		density=1
	Building3
		name=""
		icon='turfs.dmi'
		icon_state="2,0y"
		density=1
	Building4
		name=""
		icon='turfs.dmi'
		icon_state="3,0y"
		density=0
	Building5
		name=""
		icon='turfs.dmi'
		icon_state="4,0y"
		density=1
	Building6
		name=""
		icon='turfs.dmi'
		icon_state="5,0y"
		density=1
	Building7
		name=""
		icon='turfs.dmi'
		icon_state="0,1y"
		density=1
	Building8
		name=""
		icon='turfs.dmi'
		icon_state="1,1y"
		density=1
	Building9
		name=""
		icon='turfs.dmi'
		icon_state="2,1y"
		density=1
	Building10
		name=""
		icon='turfs.dmi'
		icon_state="3,1y"
		density=1
	Building11
		name=""
		icon='turfs.dmi'
		icon_state="4,1y"
		density=1
	Building12
		name=""
		icon='turfs.dmi'
		icon_state="5,1y"
		density=1
	Building13
		name=""
		icon='turfs.dmi'
		icon_state="0,2y"
		density=1
	Building14
		name=""
		icon='turfs.dmi'
		icon_state="1,2y"
		density=1
	Building15
		name=""
		icon='turfs.dmi'
		icon_state="2,2y"
		density=1
	Building16
		name=""
		icon='turfs.dmi'
		icon_state="3,2y"
		density=1
	Building17
		name=""
		icon='turfs.dmi'
		icon_state="4,2y"
		density=1
	Building18
		name=""
		icon='turfs.dmi'
		icon_state="5,2y"
		density=1
	Building19
		name=""
		icon='turfs.dmi'
		icon_state="0,3y"
		density=1
	Building20
		name=""
		icon='turfs.dmi'
		icon_state="1,3y"
		density=1
	Building21
		name=""
		icon='turfs.dmi'
		icon_state="2,3y"
		density=1
	Building22
		name=""
		icon='turfs.dmi'
		icon_state="3,3y"
		density=1
	Building23
		name=""
		icon='turfs.dmi'
		icon_state="4,3y"
		density=1
	Building24
		name=""
		icon='turfs.dmi'
		icon_state="5,3y"
		density=1
	Building25
		name=""
		icon='turfs.dmi'
		icon_state="0,4y"
		density=1
	Building26
		name=""
		icon='turfs.dmi'
		icon_state="1,4y"
		density=1
	Building27
		name=""
		icon='turfs.dmi'
		icon_state="2,4y"
		density=1
	Building28
		name=""
		icon='turfs.dmi'
		icon_state="3,4y"
		density=1
	Building29
		name=""
		icon='turfs.dmi'
		icon_state="4,4y"
		density=1
	Building30
		name=""
		icon='turfs.dmi'
		icon_state="5,4y"
		density=1
	Building31
		name=""
		icon='turfs.dmi'
		icon_state="0,5y"
		density=1
	Building32
		name=""
		icon='turfs.dmi'
		icon_state="1,5y"
		density=1
	Building33
		name=""
		icon='turfs.dmi'
		icon_state="2,5y"
		density=1
	Building34
		name=""
		icon='turfs.dmi'
		icon_state="3,5y"
		density=1
	Building35
		name=""
		icon='turfs.dmi'
		icon_state="4,5y"
		density=1
	Building36
		name=""
		icon='turfs.dmi'
		icon_state="5,5y"
		density=1
	Building37
		name=""
		icon='turfs.dmi'
		icon_state="0,6y"
		density=1
	Building38
		name=""
		icon='turfs.dmi'
		icon_state="1,6y"
		density=1
	Building39
		name=""
		icon='turfs.dmi'
		icon_state="2,6y"
		density=1
	Building40
		name=""
		icon='turfs.dmi'
		icon_state="3,6y"
		density=1
	Building41
		name=""
		icon='turfs.dmi'
		icon_state="4,6y"
		density=1
	Building42
		name=""
		icon='turfs.dmi'
		icon_state="5,6y"
		density=1
turf
	CaptainRoom
		name=""
		density=1
		opacity=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.captain||M.fukutaichou) return 1
				else
					if(M.dir==WEST) return 1
					else
						M<<"This is a room only for captains and lieutenants."
						return 0

			else
				if(istype(A,/obj/)) return
	PortalTO
		icon = 'turfs.dmi'
		icon_state = "portal"
		name=""
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.IShollow)
					M.loc = locate(100,120,1)
			else
				if(istype(A,/obj/)) return
	PortalFROM
		icon = 'turfs.dmi'
		name=""
		icon_state = "portal"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.IShollow)
					M.loc = locate(63,15,2)
			else
				if(istype(A,/obj/)) return
	ToEarth
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ISshinigami&&!M.representative&&M.Seat!=1)
						if(M.hasclothes["hellbutterfly"]<1)
							M<<"You require a fresh hell butterfly to go anywhere but back to Soul Society."
							return
					M.safe=0
					M<<"You have gone through the path that leads to Earth! You have started your five minute delay on being able to use a portal again."
					M.overlays-='hbindicater.dmi'
					M.overlays-='hbindicater.dmi'
					spawn(3000) if(M) M.travelling=0
					if(M.spawnedE&&M.spawnedE.len) M.loc=locate(M.spawnedE[1],M.spawnedE[2],M.spawnedE[3])
					else M.loc = locate(72,122,1)
			else
				if(istype(A,/obj/)) return
	ToEarthSS
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.ISshinigami)
					M.loc = locate(78,5,1)
					return
			else
				if(istype(A,/obj/)) return
	ToSSEarth
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.ISshinigami)
					M.loc = locate(65,4,4)
					return
			else
				if(istype(A,/obj/)) return
	ToHM
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ISshinigami&&!M.representative&&M.Seat!=1)
						if(M.hasclothes["hellbutterfly"]<1)
							M<<"You require a fresh hell butterfly to go anywhere but back to Soul Society."
							return
					M.safe=0
					M.overlays-='hbindicater.dmi'
					M.overlays-='hbindicater.dmi'
					M<<"You have gone through the path that leads to Hueco Mundo. You have started your five minute delay on being able to use a portal again."
					spawn(3000) if(M) M.travelling=0
					if(M.spawnedHM&&M.spawnedHM.len) M.loc=locate(M.spawnedHM[1],M.spawnedHM[2],M.spawnedHM[3])
					else M.loc = locate(50,2,2)
			else
				if(istype(A,/obj/)) return
	ToSS
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(!M.ininvasion)
						M.safe=0
						M<<"You have gone through the path that leads to Soul Society! You have started your five minute delay on being able to use a portal again."
						spawn(3000) if(M) M.travelling=0
						if(M.died) M.soulburied=1
						M.overlays-='hbindicater.dmi'
						M.overlays-='hbindicater.dmi'
						if(M.spawnedSS&&M.spawnedSS.len) M.loc=locate(M.spawnedSS[1],M.spawnedSS[2],M.spawnedSS[3])
						else M.loc = locate(94,43,3)
					else M<<"You were currently part of an invasion, wait until it ends to venture here."
			else
				if(istype(A,/obj/)) return
	INbarber
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(!seireiteiinvasion)
						M.loc = locate(8,189,7)
						return
					else usr<<"Not during an invasion."
			else
				if(istype(A,/obj/)) return
	OUTbarber
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(114,166,3)
					return
			else
				if(istype(A,/obj/)) return
	INbarber2
		name=""
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(8,175,7)
					return
			else
				if(istype(A,/obj/)) return
	OUTbarber2
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(47,152,5)
					return
			else
				if(istype(A,/obj/)) return
	INbarber3
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(8,161,7)
					return
			else
				if(istype(A,/obj/)) return
	OUTbarber3
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(31,109,1)
					return
			else
				if(istype(A,/obj/)) return
	CityWallCrush
		icon = 'turfs.dmi'
		icon_state = "citywallcrush"
		name=""
		density = 1
	ladder1TO
		icon = 'turfs.dmi'
		icon_state = "ladder1"
		name=""
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(134,177,8)
			else
				if(istype(A,/obj/)) return
	ladder1FROM
		icon = 'turfs.dmi'
		name=""
		icon_state = "ladder1"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(88,160,8)
			else
				if(istype(A,/obj/)) return
	ladder2_TO_LOST
		icon = 'turfs.dmi'
		name=""
		icon_state = "ladder1"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(49,168,8)
			else
				if(istype(A,/obj/)) return
	aizeninvasTO
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M=A
				if(M.realplayer) M.loc=locate(148,116,13)
	aizeninvasFROM
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M=A
				if(M.realplayer) M.loc=locate(148,103,13)
	aizenTO
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(87,116,8)
					if(!messagerelayed)
						if(!M.IShollow) for(var/mob/L in world) if(L.realplayer&&L in players&&L.IShollow) L<<"<font color=green><font size=2><b>Enemies have entered Las Noches."
						messagerelayed=1
						M.inlasnoches=1
						spawn(600) messagerelayed=0
			else
				if(istype(A,/obj/)) return
	aizenFROM
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.inlasnoches=0
					M.loc = locate(70,86,2)
			else
				if(istype(A,/obj/)) return
	barTO
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(178,187,7)
			else
				if(istype(A,/obj/)) return
	barFROM
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(149,142,5)
			else
				if(istype(A,/obj/)) return
	seireTO
		density = 1
		name=""
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.ISshinigami&&!M.representative||!SeireiteiDoor&&!M.died)
					if(M.dir==NORTH) M.y+=2
					if(M.dir==SOUTH) M.y-=2
				else
					if(M.died)
						if(M.realplayer&&schooltime)
							if(M.dir==NORTH) M.y+=2
							if(M.dir==SOUTH) M.y-=2
						else
							if(M.realplayer&&!schooltime) M<<"You are rejected by the guards, they tell you to be on time next recruitment."
							return
			else
				if(istype(A,/obj/)) return
	ToRukongai
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(96,198,5)
			else
				if(istype(A,/obj/)) return
	FromRukongai
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(96,3,3)
			else
				if(istype(A,/obj/)) return
	ToForest
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(156,198,4)
			else
				if(istype(A,/obj/)) return
	FromForest
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(155,2,1)
			else
				if(istype(A,/obj/)) return
	ToUtopia
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(199,78,9)
			else
				if(istype(A,/obj/)) return
	FromUtopia
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(2,60,1)
			else
				if(istype(A,/obj/)) return
	TrainingIN
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&holdinghougyoku!="[M.name]")
					M.loc = locate(22,3,7)
					M.safe=1
			else
				if(istype(A,/obj/)) return
	TrainingOUT
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(107,70,4)
					M.safe=1
			else
				if(istype(A,/obj/)) return
	DeadSpawn
		density=0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(canliveagain)
						if(!M.allowedtogo)
							if(M.died||M.temphollow) M.loc=locate(9,104,6)
							if(M.IShollow&&!M.temphollow)
								if(M.spawnedHM&&M.spawnedHM.len) M.loc=locate(M.spawnedHM[1],M.spawnedHM[2],M.spawnedHM[3])
								else M.loc=locate(82,63,2)
							if(M.ISshinigami&&!M.representative)
								if(M.spawnedSS&&M.spawnedSS.len) M.loc=locate(M.spawnedSS[1],M.spawnedSS[2],M.spawnedSS[3])
								else M.loc=locate(95,45,3)
							if((M.ISshinigami&&M.representative)||M.ISquincy||M.ISweaponist||M.ISsado||M.ISinoue||(M.Position=="Human"&&!M.died))
								if(M.spawnedE&&M.spawnedE.len) M.loc=locate(M.spawnedE[1],M.spawnedE[2],M.spawnedE[3])
								else
									switch(rand(1,7))
										if(1) M.loc = locate(90,17,7)
										if(2) M.loc = locate(100,17,7)
										if(3) M.loc = locate(109,17,7)
										if(4) M.loc = locate(122,17,7)
										if(5) M.loc = locate(131,17,7)
										if(6) M.loc = locate(141,17,7)
										if(7) M.loc = locate(151,17,7)
						else
							var/dmin=(M.leavetime/60)
							var/dsec=(M.leavetime%60)
							if(M.leavetime>59) M<<"You're respawn is still under delay for [round(dmin)]min, [dsec]sec."
							if(M.leavetime<=59) M<<"You're respawn is still under delay for [dsec]sec."
							M.safe=1
					else
						M<<"A GM has disallowed anyone from leaving after death at this time."
						M.safe=1
				else del(M)
			else if(istype(A,/obj/)) del(A)
	wallhidden
		icon = 'turfs.dmi'
		icon_state = "wall"
		name=""
		density = 0
		cantshunpo=1
		opacity=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) return 1
				else return
			else
				if(istype(A,/obj/)) return
	sparleave
		name=""
		density = 0
		opacity=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.sparlearn1) return 1
				else usr<<"You cannot leave this area until you speak to the help NPC!"
			else
				if(istype(A,/obj/)) return
	kitchenleave
		name=""
		density = 0
		opacity=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.foodlearn) return 1
				else usr<<"You cannot leave this area until you eat some food, you're starving!(Food is a good health source, and a minor experience source.)"
			else
				if(istype(A,/obj/)) return
	trainleave
		name=""
		density = 0
		opacity=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.trainlearn) return 1
				else usr<<"You cannot leave this area until you try that training post! (Go up to it and hit Initiate Log Training, then hit the sides that light up with the Hit verb for a good source of stamina, it's as simple as that!)"
			else
				if(istype(A,/obj/)) return
	classenter
		icon='turfs.dmi'
		icon_state="schooldoorc"
		name=""
		density = 1
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&!M.ISshinigami&&!M.IShollow&&!M.ISquincy&&!M.representative&&!M.invisibility&&!M.isvaizard&&getinclass) return 1
				else
					if(M.dir==WEST)
						usr<<"You are late! No point in entering now. (Or school might not of started yet.)"
						return 0
					if(M.dir==EAST) return 1
			else
				if(istype(A,/obj/)) return
	schoolmissionenter
		icon='turfs.dmi'
		icon_state="schooldoorc"
		name=""
		density=1
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.level>=200&&M.level<=400)
					if(M.dir==WEST) M.loc=locate(47,82,7)
					if(M.dir==EAST) M.loc=locate(49,82,7)
				else if(M.dir==EAST) M.loc=locate(49,82,7)

			else
				if(istype(A,/obj/)) return
	inseat
		name=""
		cantshunpo=1
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&!M.ISshinigami&&!M.IShollow&&!M.ISquincy&&!M.representative&&!M.invisibility&&!M.isvaizard)
					if(schooltime) M.inseat=1
					return 1
				else return 1
			else
				if(istype(A,/obj/)) return
	wallhidden2
		icon = 'turfs.dmi'
		icon_state = "wall"
		name=""
		density = 0
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.aizenpos||M.realplayer&&M.aizenhelper) return 1
				else return
			else
				if(istype(A,/obj/)) return
	wallhidden3
		icon = 'turfs.dmi'
		icon_state = "wall"
		name=""
		density = 0
		cantshunpo=1
		opacity=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.isvaizard&&M.Lmask)
					if(M.y==68&&M.x==181||M.x==182) M.loc=locate(M.x,66,7)
					else if(M.y==66&&M.x==181||M.x==182) M.loc=locate(M.x,68,7)
				else return 0
			else
				if(istype(A,/obj/)) return
	wallhidden5
		icon = 'turfs.dmi'
		icon_state = "wall"
		name=""
		density = 0
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&exit1open==1) return 1
				if(M.realplayer&&!exit1open==1&&M.x==10&&M.y==158&&M.z==7) return 1
				else return 0
			else
				if(istype(A,/obj/)) return
	wallhidden7
		icon = 'turfs.dmi'
		icon_state = "wall"
		name=""
		density = 0
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&exit1open==2) return 1
				else return
			else
				if(istype(A,/obj/)) return
	wallhidden8
		icon = 'turfs.dmi'
		icon_state = "wall"
		name=""
		density = 0
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&exit1open==3) return 1
				else return
			else
				if(istype(A,/obj/)) return
	wallhidden6
		name=""
		density = 0
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.key=="ABK Is Awesome") return 1
				else return
			else
				if(istype(A,/obj/)) return
	wallhidden4
		name=""
		density = 0
		opacity=1
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.level<350) return 1
				else
					if(M.dir==WEST) return 1
					else return 0
			else
				if(istype(A,/obj/)) return
	Training1IN
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&holdinghougyoku!="[M.name]")
					M.loc = locate(69,3,7)
					M.safe=1
			else
				if(istype(A,/obj/)) return
	Training1OUT
		name=""
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(17,15,5)
					M.safe=1
			else
				if(istype(A,/obj/)) return
	touraharatrain
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(172,23,2)
			else
				if(istype(A,/obj/)) return
	fromuraharatrain
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(12,143,7)
				if(!messagerelayed)
					if(M.ISshinigami&&!M.representative||M.IShollow) for(var/mob/L in world) if(L.realplayer&&L in players&&(L.representative||!L.ISshinigami&&!L.IShollow)) L<<"<font color=green><font size=2><b>Enemies have entered Urahara's."
					messagerelayed=1
					spawn(600) messagerelayed=0
			else
				if(istype(A,/obj/)) return
	tourahara
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(14,96,7)
					M<<"Can you find the secret entrance to Urahara's basement!? A hint... two are around barrels.. the other.. isn't."
			else
				if(istype(A,/obj/)) return
	fromurahara
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(38,182,1)
			else
				if(istype(A,/obj/)) return
	tomenos
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(161,67,8)
			else
				if(istype(A,/obj/)) return
	frommenos
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(96,6,2)
			else
				if(istype(A,/obj/)) return
	tohospital
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(115,3,7)
			else
				if(istype(A,/obj/)) return
	tosven
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.key == "Sven90") M.loc = locate(184,2,8)
			else
				if(istype(A,/obj/)) return
	fromhospital
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(121,137,1)
			else
				if(istype(A,/obj/)) return
	toabandon
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.familyquest<6&&M.familyquest>=3)
					M.loc = locate(12,121,8)
			else
				if(istype(A,/obj/)) return
	fromabandon
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(97,151,1)
			else
				if(istype(A,/obj/)) return
	toABKCAVE
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&(M.canenterabk||gmcave))
					M<<"Granted access, Welcome, To the ABK Cave."
					M.loc = locate(114,3,2)
			else
				if(istype(A,/obj/)) return
	fromABKCAVE
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(9,63,2)
			else
				if(istype(A,/obj/)) return
	tohollowhell
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(2,100,11)
			else
				if(istype(A,/obj/)) return
	fromhollowhell
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(199,98,1)
			else
				if(istype(A,/obj/)) return
	Pumpkin_Turf_Decor
		density = 0
		name=""
		icon='holidaydecor.dmi'
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(!M.hastreat1)
						M<<"<font color=#ffa500><b><font size=3>You've been granted a special Halloween trick or treat of 4 skill point and 4000 experience."
						M.hastreat1=1
						M.skillpoints+=2
						M.exp+=2000
					return 1
			else
				if(istype(A,/obj/)) return 1
	HuecoHougyokuRetrieve
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&holdinghougyoku=="[M.name]"&&M.IShollow)
					world<<"<font color=green><b><font size=2>The Hougyoku is now under possession of Hueco Mundo and cannot be recaptured for a half hour."
					hougyoku="HuecoMundo"
					var/obj/Hougyoku/H=new()
					H.loc=locate(83,180,8)
					hougyokucaptured=1
					spawn(18000)
						world<<"<font color=green><font size=2><b>The Hougyoku is available for capture."
						hougyokucaptured=0
						hougyokuguards=2
					if(usr.killedguard)
						M.exp+=10000
						M<<"+10000"
						usr.killedguard=0
						M.LevelUp()
					else
						M.exp+=5000
						M<<"+5000"
						M.LevelUp()
					for(var/mob/L in players) if(L.thereforcapture)
						L.thereforcapture=0
						if(L in oview(M))
							if(L.killedguard)
								L.exp+=10000
								L<<"+10000"
							else
								L.exp+=5000
								L<<"+5000"
							spawn() L.LevelUp()
							if(!L.certify1&&!L.certify2)
								L.certify1=1
								L<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!L.certify2)
								L.certify2=1
								L<<"<font color=silver>Achievement! You've upgraded on certification."
					M.LevelUp()
					var/helptext="<center><u>~Retrieved by [M.name]~</u></center><hr><font size=2>Enhancements for Hueco Mundo with possession of Hougyoku include a never closing Garganta (when it happens to open, it won't close), hightened security in Las Noches, the ability to generate player Arrancar. Minus three minutes on death box cooldown."
					storytext=helptext
					if(!M.certify1&&!M.certify2)
						M.certify1=1
						M<<"<font color=silver>Achievement! You've upgraded on certification."
					else if(!M.certify2)
						M.certify2=1
						M<<"<font color=silver>Achievement! You've upgraded on certification."
					holdinghougyoku="None"
					BanSave()
			else
				if(istype(A,/obj/)) return
	SSHougyokuRetrieve
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&holdinghougyoku=="[M.name]"&&M.ISshinigami&&!M.representative)
					world<<"<font color=green><b><font size=2>The Hougyoku is now under possession of Seireitei and cannot be recaptured for a half hour."
					hougyoku="Seireitei"
					var/obj/Hougyoku/H=new()
					H.loc=locate(100,66,8)
					hougyokucaptured=1
					spawn(18000)
						world<<"<font color=green><font size=2><b>The Hougyoku is available for capture."
						hougyokucaptured=0
						hougyokuguards=2
					if(usr.killedguard)
						M.exp+=10000
						M<<"+10000"
						usr.killedguard=0
					else
						M.exp+=5000
						M<<"+5000"
					M.LevelUp()
					for(var/mob/L in players) if(L.thereforcapture)
						L.thereforcapture=0
						if(L in oview(M))
							if(L.killedguard)
								L.exp+=10000
								L<<"+10000"
							else
								L.exp+=5000
								L<<"+5000"
							spawn() L.LevelUp()
							if(!L.certify1&&!L.certify2)
								L.certify1=1
								L<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!L.certify2)
								L.certify2=1
								L<<"<font color=silver>Achievement! You've upgraded on certification."
					M.LevelUp()
					var/helptext="<center><u>~Retrieved by [M.name]~</u></center><hr><font size=2>Enhancements for Seireitei with possession of Hougyoku include a never closing Portal (when it happens to open, it wont close), hightened security in Seireitei. Minus three minutes on death box cooldown. When a Shinigami (not representative) player kills a hollow it randomly counts double towards unpurified kills."
					storytext=helptext
					if(!M.certify1&&!M.certify2)
						M.certify1=1
						M<<"<font color=silver>Achievement! You've upgraded on certification."
					else if(!M.certify2)
						M.certify2=1
						M<<"<font color=silver>Achievement! You've upgraded on certification."
					holdinghougyoku="None"
					BanSave()
			else
				if(istype(A,/obj/)) return
	EarthHougyokuRetrieve
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&holdinghougyoku=="[M.name]"&&(M.ISinoue||M.ISsado||M.ISweaponist||M.ISquincy||M.representative))
					world<<"<font color=green><b><font size=2>The Hougyoku is now under possession of Earth and cannot be recaptured for a half hour."
					hougyoku="Earth"
					var/obj/Hougyoku/H=new()
					H.loc=locate(194,10,2)
					holdinghougyoku="None"
					hougyokucaptured=1
					spawn(18000)
						world<<"<font color=green><font size=2><b>The Hougyoku is available for capture."
						hougyokucaptured=0
						hougyokuguards=2
					if(usr.killedguard)
						M.exp+=10000
						M<<"+10000"
						usr.killedguard=0
						M.LevelUp()
					else
						M.exp+=5000
						M<<"+5000"
						M.LevelUp()
					for(var/mob/L in players) if(L.thereforcapture)
						L.thereforcapture=0
						if(L in oview(M))
							if(L.killedguard)
								L.exp+=10000
								L<<"+10000"
							else
								L.exp+=5000
								L<<"+5000"
							spawn() L.LevelUp()
							if(!L.certify1&&!L.certify2)
								L.certify1=1
								L<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!L.certify2)
								L.certify2=1
								L<<"<font color=silver>Achievement! You've upgraded on certification."
					M.LevelUp()
					var/helptext="<center><u>~Retrieved by [M.name]~</u></center><hr><font size=2>Enhancements for Earth with possession of Hougyoku include a never closing Urahara dock Portal (when it happens to open, it won't close). Minus three minutes on death box cooldown. When a Human player kills a hollow it randomly counts double towards unpurified kills."
					storytext=helptext
					if(!M.certify1&&!M.certify2)
						M.certify1=1
						M<<"<font color=silver>Achievement! You've upgraded on certification."
					else if(!M.certify2)
						M.certify2=1
						M<<"<font color=silver>Achievement! You've upgraded on certification."
					BanSave()
			else
				if(istype(A,/obj/)) return
	PortalUrahara
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(!M.realplayer||M.logtraining||M.Frozen||M.doing||M.popup||M.died||M.level<100||M.ininvasion||M.defender) return
				if(M.ISsado||M.ISinoue||M.ISweaponist||M.ISquincy||(M.ISshinigami&&M.representative))
					if(!portalopen)
						M<<"The portal is closed."
						return
					if(!M.travelling)
						usr.popup=1
						M.travelling=1
						M<<"The gate opens and you head through."
						M.loc=locate(9,105,6)
						usr.popup=0
					else
						M<<"Five minute delay on world travel."
						usr.popup=0
						return
			else if(istype(A,/obj/)) return
	SSPortal
		density = 0
		name=""
		invisibility=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(!M.realplayer||M.logtraining||M.Frozen||M.doing||M.popup||M.level<100||M.ininvasion||M.defender) return
				if(M.joinedctf||M.ininvasion||M.defender) return
				if(!ssportalopen)
					M<<"The portal is closed."
					return
				if(!M.travelling)
					if(M.ISshinigami&&!M.representative)
						if(M.Seat==1)
							M<<"The gate opens and you head through."
							M.travelling=1
							M.overlays+='hbindicater.dmi'
							M.hasclothes["hellbutterfly"]-=1
							if(M.z==1) M.loc=locate(9,10,6)
							else
								if(M.z==8) M.loc=locate(9,197,6)
								else
									if(M.z==3) M.loc=locate(197,105,6)
						else
							if(M.hasclothes["hellbutterfly"]>0)
								M.travelling=1
								M.overlays+='hbindicater.dmi'
								M.hasclothes["hellbutterfly"]-=1
								M<<"The gate opens and you head through."
								if(M.z==1) M.loc=locate(9,10,6)
								else
									if(M.z==8) M.loc=locate(9,197,6)
									else
										if(M.z==3) M.loc=locate(197,105,6)
							else
								M<<"You require a Hell Butterfly."
								return
					else M<<"Only Shinigami are allowed to travel through this portal."
				else
					M<<"Five minute delay on world travel."
					return
			else if(istype(A,/obj/)) return
	toexe
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(100,32,8)
					return
			else
				if(istype(A,/obj/)) return
	fromexe
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(97,199,3)
					return
			else
				if(istype(A,/obj/)) return
	INV
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(176,42,7)
					return
			else
				if(istype(A,/obj/)) return
	OUTV
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(175,20,1)
					return
			else
				if(istype(A,/obj/)) return
	INS
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(53,36,7)
					M<<"The only functional classroom is currently the first door to your left."
					return
			else
				if(istype(A,/obj/)) return
	OUTS
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(130,109,1)
					return
			else
				if(istype(A,/obj/)) return
	INhome
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.level<=250)
					M.loc = locate(15,37,7)
					return
			else
				if(istype(A,/obj/)) return
	OUThome
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(104,111,1)
					M.safe=1
					return
			else
				if(istype(A,/obj/)) return
	IN1
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="1")
					M.loc = locate(25,137,7)
					return
				else usr<<"You aren't in squad 1."
			else
				if(istype(A,/obj/)) return
	OUT1
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(146,145,3)
					return
			else
				if(istype(A,/obj/)) return
	IN2
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="2")
					M.loc = locate(57,137,7)
					return
				else usr<<"You aren't in squad 2."
			else
				if(istype(A,/obj/)) return
	OUT2
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(62,121,3)
					return
			else
				if(istype(A,/obj/)) return
	IN3
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="3")
					M.loc = locate(57,170,7)
					return
				else usr<<"You aren't in squad 3."
			else
				if(istype(A,/obj/)) return
	OUT3
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(154,67,3)
					return
			else
				if(istype(A,/obj/)) return
	IN4
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="4")
					M.loc = locate(25,170,7)
					return
				else usr<<"You aren't in squad 4."
			else
				if(istype(A,/obj/)) return
	OUT4
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(108,96,3)
					return
			else
				if(istype(A,/obj/)) return
	IN5
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="5")
					M.loc = locate(89,170,7)
					return
				else usr<<"You aren't in squad 5."
			else
				if(istype(A,/obj/)) return
	OUT5
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(165,93,3)
					return
			else
				if(istype(A,/obj/)) return
	IN6
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="6")
					M.loc = locate(89,137,7)
					return
				else usr<<"You aren't in squad 6."
			else
				if(istype(A,/obj/)) return
	OUT6
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(133,128,3)
					return
			else
				if(istype(A,/obj/)) return
	IN7
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="7")
					M.loc = locate(89,104,7)
					return
				else usr<<"You aren't in squad 7."
			else
				if(istype(A,/obj/)) return
	OUT7
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(62,78,3)
					return
			else
				if(istype(A,/obj/)) return
	IN8
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="8")
					M.loc = locate(121,170,7)
					return
				else usr<<"You aren't in squad 8."
			else
				if(istype(A,/obj/)) return
	OUT8
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(62,137,3)
					return
			else
				if(istype(A,/obj/)) return
	IN9
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="9")
					M.loc = locate(121,137,7)
					return
				else usr<<"You aren't in squad 9."
			else
				if(istype(A,/obj/)) return
	OUT9
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(123,96,3)
					return
			else
				if(istype(A,/obj/)) return
	IN10
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="10")
					M.loc = locate(121,104,7)
					return
				else usr<<"You aren't in squad 10."
			else
				if(istype(A,/obj/)) return
	OUT10
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(59,67,3)
					return
			else
				if(istype(A,/obj/)) return
	IN11
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="11")
					M.loc = locate(153,170,7)
					return
				else usr<<"You aren't in squad 11."
			else
				if(istype(A,/obj/)) return
	OUT11
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(125,85,3)
					return
			else
				if(istype(A,/obj/)) return
	IN12
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="12")
					M.loc = locate(153,137,7)
					return
				else usr<<"You aren't in squad 12."
			else
				if(istype(A,/obj/)) return
	OUT12
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(75,109,3)
					return
			else
				if(istype(A,/obj/)) return
	IN13
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.squadnum=="13")
					M.loc = locate(153,104,7)
					return
				else usr<<"You aren't in squad 13."
			else
				if(istype(A,/obj/)) return
	OUT13
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(155,85,3)
					return
			else
				if(istype(A,/obj/)) return
	INweakpit
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.level<=550&&!M.gigai)
					M.loc = locate(87,111,8)
					return
				else
					if(M.realplayer) usr<<"You're too strong for this area, 550 and under allowed."
					if(M.gigai) usr<<"Nice try."
			else
				if(istype(A,/obj/)) return
	OUTweakpit
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(4,4,2)
					return
			else
				if(istype(A,/obj/)) return
	housein1
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(9,82,7)
			else
				if(istype(A,/obj/)) return
	houseout1
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(156,128,1)
			else
				if(istype(A,/obj/)) return
	housein2
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(93,90,7)
			else
				if(istype(A,/obj/)) return
	houseout2
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(164,128,1)
			else
				if(istype(A,/obj/)) return
	housein3
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(93,76,7)
			else
				if(istype(A,/obj/)) return
	houseout3
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(172,128,1)
			else
				if(istype(A,/obj/)) return
	housein4
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(93,62,7)
			else
				if(istype(A,/obj/)) return
	houseout4
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(156,120,1)
			else
				if(istype(A,/obj/)) return
	housein5
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(109,90,7)
			else
				if(istype(A,/obj/)) return
	houseout5
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(164,120,1)
			else
				if(istype(A,/obj/)) return
	housein6
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(109,76,7)
			else
				if(istype(A,/obj/)) return
	houseout6
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(172,120,1)
			else
				if(istype(A,/obj/)) return
	housein7
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(109,62,7)
			else
				if(istype(A,/obj/)) return
	houseout7
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(156,112,1)
			else
				if(istype(A,/obj/)) return
	housein8
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(125,90,7)
			else
				if(istype(A,/obj/)) return
	houseout8
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(164,112,1)
			else
				if(istype(A,/obj/)) return
	housein9
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(125,76,7)
			else
				if(istype(A,/obj/)) return
	houseout9
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(172,112,1)
			else
				if(istype(A,/obj/)) return
	housein10
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(125,62,7)
			else
				if(istype(A,/obj/)) return
	houseout10
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(156,104,1)
			else
				if(istype(A,/obj/)) return
	housein11
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(141,90,7)
			else
				if(istype(A,/obj/)) return
	houseout11
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(164,104,1)
			else
				if(istype(A,/obj/)) return
	housein12
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(141,76,7)
			else
				if(istype(A,/obj/)) return
	houseout12
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(172,104,1)
			else
				if(istype(A,/obj/)) return
	housein13
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(141,62,7)
			else
				if(istype(A,/obj/)) return
	houseout13
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(66,91,1)
			else
				if(istype(A,/obj/)) return
	housein14
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(192,103,7)
			else
				if(istype(A,/obj/)) return
	houseout14
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(67,81,1)
			else
				if(istype(A,/obj/)) return
	housein15
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(192,117,7)
			else
				if(istype(A,/obj/)) return
	houseout15
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(67,71,1)
			else
				if(istype(A,/obj/)) return
	housein16
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(192,131,7)
			else
				if(istype(A,/obj/)) return
	houseout16
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(67,62,1)
			else
				if(istype(A,/obj/)) return
	housein17
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(192,145,7)
			else
				if(istype(A,/obj/)) return
	houseout17
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(58,91,1)
			else
				if(istype(A,/obj/)) return
	housein18
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(192,159,7)
			else
				if(istype(A,/obj/)) return
	houseout18
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer) M.loc = locate(58,81,1)
			else
				if(istype(A,/obj/)) return
	SSjailin
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&!M.ininvasion&&!M.defender)
					M.loc = locate(151,96,7)
					M.injailroom=1
			else
				if(istype(A,/obj/)) return
	SSjailout
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc = locate(82,166,3)
					M.injailroom=0
			else
				if(istype(A,/obj/)) return
//Guild Houses
	triforcelvl1
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					M.loc=locate(3,198,12)
					M<<"You've entered Triforce Santuary Lvl 1."
					M.safe=1
					M.ghpdly=1
					spawn(600) if(M) M.ghpdly=0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	triforcelvl2
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if((GH1Owners=="[M.guildname]"&&GH2Owners=="[M.guildname]")||(GH1Owners=="[M.guildname]"&&GH3Owners=="[M.guildname]")||(GH2Owners=="[M.guildname]"&&GH3Owners=="[M.guildname]"))
						M.loc=locate(3,3,12)
						M<<"You've entered Triforce Santuary Lvl 2."
						M.safe=1
						M.ghpdly=1
						spawn(600) if(M) M.ghpdly=0
					else
						usr<<"Your guilds triforce is not powerful enough to allow entry, you need two peices."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	triforcelvl3
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(GH1Owners=="[M.guildname]"&&GH2Owners=="[M.guildname]"&&GH3Owners=="[M.guildname]")
						M.loc=locate(198,198,12)
						M<<"You've entered Triforce Santuary Lvl 3."
						M.safe=1
						M.ghpdly=1
						spawn(600) if(M) M.ghpdly=0
					else
						usr<<"Your guilds triforce is not powerful enough to allow entry, you need all three peices."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	triforcelvlexit
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return 0
					M.loc=locate(67,32,8)
					M<<"You've entered Triforce Santuary."
					M.safe=1
				else return 0
			else
				if(istype(A,/obj/)) return 0
	triforceportalenter
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if((M.inhouse==1&&GH1Raiders=="[M.guildname]")||(M.inhouse==2&&GH2Raiders=="[M.guildname]")||(M.inhouse==3&&GH3Raiders=="[M.guildname]"))
						M<<"This isn't your Guild House."
						return 0
					else
						if((M.inhouse==1&&GH1Raiders)||(M.inhouse==2&&GH2Raiders)||(M.inhouse==3&&GH3Raiders))
							M<<"Your Guild House is being raided, defend it."
							return 0
						else
							if(GH1Defenders.Find(M.client.computer_id)) GH1Defenders-=M.client.computer_id
							if(GH2Defenders.Find(M.client.computer_id)) GH2Defenders-=M.client.computer_id
							if(GH3Defenders.Find(M.client.computer_id)) GH3Defenders-=M.client.computer_id
							M.loc=locate(67,32,8)
							M<<"You've entered Triforce Santuary."
							M.safe=1
							M.ghpdly=1
							spawn(600) if(M) M.ghpdly=0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	triforceportalexit
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					switch(M.inhouse)
						if(1)
							if(GH1Owners=="[M.guildname]")
								if(!GH1Defenders.Find(M.client.computer_id)) GH1Defenders+=M.client.computer_id
								M.loc=locate(48,26,8)
							else
								M<<"[GH1Owners] now owns Hueco Mundo GH, unfortunate for you."
								M.loc=locate(8,193,8)
								M.safe=1
								return
						if(2)
							if(GH2Owners=="[M.guildname]")
								if(!GH2Defenders.Find(M.client.computer_id)) GH2Defenders+=M.client.computer_id
								M.loc=locate(125,26,8)
							else
								M<<"[GH2Owners] now owns Earth GH, unfortunate for you."
								M.loc=locate(8,193,8)
								M.safe=1
								return
						if(3)
							if(GH3Owners=="[M.guildname]")
								if(!GH3Defenders.Find(M.client.computer_id)) GH3Defenders+=M.client.computer_id
								M.loc=locate(48,55,8)
							else
								M<<"[GH3Owners] now owns Soul Society GH, unfortunate for you."
								M.loc=locate(8,193,8)
								M.safe=1
								return
					M<<"You've entered [M.inhouse==1?"Hueco Mundo":M.inhouse==2?"Earth":M.inhouse==3?"Soul Society":"Error"] GH."
					M.ghpdly=1
					spawn(600) if(M) M.ghpdly=0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	GH1in
		density = 0
		cantshunpo=1
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(!M.inguild)
						M<<"You need to be in a guild."
						return 0
					if(M.level<500)
						M<<"You need to be above Lv.500"
						return 0
					if(M.joinedctf||M.defender||M.ininvasion||M.insurvival||holdinghougyoku=="[M.name]"||M.insantaevent)
						M<<"You can't be signed for an event or holding the hougyoku."
						return 0
					if(GH1Defenders.Find(M.client.computer_id)&&GH1Raiders!="")
						M<<"You have already died during this raid."
						return 0
					if(GH1Invaders.Find(M.client.computer_id))
						M<<"You have already died during this raid."
						return 0
					if(GH1Owners=="[M.guildname]")
						if(!GH1Defenders.Find(M.client.computer_id))
							M.inhouse=1
							GH1Defenders+=M.client.computer_id
							M.loc=locate(38,3,8)
							M<<"You've entered Hueco Mundo Guild House."
						else M<<"You already have a character in this Guild House."
					else
						if(!GH1delay)
							if(GH1Raiders==""||GH1Raiders=="[M.guildname]")
								if((M.inguild==3&&GH1Raiders=="")||(M.inguild==4&&GH1Raiders==""))
									if(M.inguild==3)
										var/countg=0
										for(var/mob/G in players) if(G&&G.guildname==M.guildname) countg++
										if(countg>=1)
											if(GH2Raiders=="[M.guildname]"||GH3Raiders=="[M.guildname]")
												M<<"Your guild is currently raiding [GH2Raiders=="[M.guildname]"?"Earth":"Soul Society"] GH."
												return
											if(!GH1Invaders.Find(M.client.computer_id)) GH1Invaders+=M.client.computer_id
											M.inhouse=1
											M.loc=locate(38,3,8)
											GH1Raiders="[M.guildname]"
											world<<"<font color=green><b><font size=2>[M.guildname] is invading the Hueco Mundo GH."
											for(var/mob/W in players) if(W&&W.realplayer&&!W.ghindicater&&W.inguild&&GH1Owners=="[W.guildname]")
												W.overlays+='!in.dmi'
												W.ghindicater=1
										else M<<"You need three members online to do this."
									else
										var/count4GO=0
										for(var/mob/GO in players) if(GO&&GO.guildname==M.guildname&&GO.inguild==3)
											count4GO++
										if(!count4GO)
											var/countg=0
											for(var/mob/G in players) if(G&&G.guildname==M.guildname) countg++
											if(countg>=3)
												if(GH2Raiders=="[M.guildname]"||GH3Raiders=="[M.guildname]")
													M<<"Your guild is currently raiding [GH2Raiders=="[M.guildname]"?"Earth":"Soul Society"] GH."
													return
												if(!GH1Invaders.Find(M.client.computer_id)) GH1Invaders+=M.client.computer_id
												M.inhouse=1
												M.loc=locate(38,3,8)
												GH1Raiders="[M.guildname]"
												world<<"<font color=green><b><font size=2>[M.guildname] is invading the Hueco Mundo GH."
												for(var/mob/W in players) if(W&&W.realplayer&&!W.ghindicater&&W.inguild&&GH1Owners=="[W.guildname]")
													W.overlays+='!in.dmi'
													W.ghindicater=1
											else M<<"You need three members online to do this."
										else usr<<"Your Guild Leader is online, only he can raid."
								else
									if(GH1Raiders=="[M.guildname]")
										if(!GH1Invaders.Find(M.client.computer_id)) GH1Invaders+=M.client.computer_id
										M.inhouse=1
										M.loc=locate(38,3,8)
									else M<<"You have to be the Guild Leader to invade."
							else M<<"Hueco Mundo GH is already being invaded."
						else M<<"Hueco Mundo GH is still under delay."
				else return 0
			else
				if(istype(A,/obj/)) del(A)
	GH1out
		density = 0
		cantshunpo=1
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(GH1Owners=="[M.guildname]")
						if(GH1Raiders=="")
							if(GH1Defenders.Find(M.client.computer_id)) GH1Defenders-=M.client.computer_id
							M.inhouse=0
							M.loc=locate(93,74,2)
						else
							M<<"Your Guild House is being raided, defend it."
							return 0
					if(GH1Raiders=="[M.guildname]")
						M<<"You cannot leave while raiding."
						return 0
					else
						if(GH1Defenders.Find(M.client.computer_id)) GH1Defenders-=M.client.computer_id
						if(GH1Invaders.Find(M.client.computer_id)) GH1Invaders-=M.client.computer_id
						M.inhouse=0
						M.loc=locate(93,74,2)
				else return 0
			else
				if(istype(A,/obj/)) return
	GH1portal1//HM to Earth
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if(GH2Owners=="[M.guildname]")
						if(GH1Raiders=="")
							if(GH2Defenders.Find(M.client.computer_id)&&GH2Raiders!="")
								M<<"You have already died during that raid."
								return 0
							else
								if(GH1Defenders.Find(M.client.computer_id)) GH1Defenders-=M.client.computer_id
								GH2Defenders+=M.client.computer_id
								M.inhouse=2
								M.loc=locate(114,26,8)
								M<<"You've entered Earth Guild House."
								M.ghpdly=1
								spawn(600) if(M) M.ghpdly=0
						else
							if(GH1Raiders=="[M.guildname]") M<<"You're invaded this Guild House, finish it."
							else M<<"Your Guild House is being raided, defend it."
							return 0
					else
						M<<"This isn't your Guild House."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	GH1portal2//HM to SS
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if(GH3Owners=="[M.guildname]")
						if(GH1Raiders=="")
							if(GH3Defenders.Find(M.client.computer_id)&&GH3Raiders!="")
								M<<"You have already died during that raid."
								return 0
							else
								if(GH1Defenders.Find(M.client.computer_id)) GH1Defenders-=M.client.computer_id
								GH3Defenders+=M.client.computer_id
								M.inhouse=3
								M.loc=locate(37,55,8)
								M<<"You've entered Soul Society Guild House."
								M.ghpdly=1
								spawn(600) if(M) M.ghpdly=0
						else
							if(GH1Raiders=="[M.guildname]") M<<"You're invaded this Guild House, finish it."
							else M<<"Your Guild House is being raided, defend it."
							return 0
					else
						M<<"This isn't your Guild House."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	GH2in
		density = 0
		cantshunpo=1
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(!M.inguild)
						M<<"You need to be in a guild."
						return 0
					if(M.level<500)
						M<<"You need to be above Lv.500"
						return 0
					if(M.joinedctf||M.defender||M.ininvasion||M.insurvival||holdinghougyoku=="[M.name]"||M.insantaevent)
						M<<"You can't be signed for an event or holding the hougyoku."
						return 0
					if(GH2Defenders.Find(M.client.computer_id)&&GH2Raiders!="")
						M<<"You have already died during this raid."
						return 0
					if(GH2Invaders.Find(M.client.computer_id))
						M<<"You have already died during this raid."
						return 0
					if(GH2Owners=="[M.guildname]")
						if(!GH2Defenders.Find(M.client.computer_id))
							M.inhouse=2
							GH2Defenders+=M.client.computer_id
							M.loc=locate(115,3,8)
							M<<"You've entered Earth Guild House."
						else M<<"You already have a character in this Guild House."
					else
						if(!GH2delay)
							if(GH2Raiders==""||GH2Raiders=="[M.guildname]")
								if((M.inguild==3&&GH2Raiders=="")||(M.inguild==4&&GH2Raiders==""))
									if(M.inguild==3)
										var/countg=0
										for(var/mob/G in players) if(G&&G.guildname==M.guildname) countg++
										if(countg>=3)
											if(GH1Raiders=="[M.guildname]"||GH3Raiders=="[M.guildname]")
												M<<"Your guild is currently raiding [GH1Raiders=="[M.guildname]"?"Hueco Mundo":"Soul Society"] GH."
												return
											if(!GH2Invaders.Find(M.client.computer_id)) GH2Invaders+=M.client.computer_id
											M.inhouse=2
											M.loc=locate(115,3,8)
											GH2Raiders="[M.guildname]"
											world<<"<font color=green><b><font size=2>[M.guildname] is invading the Earth GH."
											for(var/mob/W in players) if(W&&W.realplayer&&!W.ghindicater&&W.inguild&&GH2Owners=="[W.guildname]")
												W.overlays+='!in.dmi'
												W.ghindicater=1
										else M<<"You need three members online to do this."
									else
										var/count4GO=0
										for(var/mob/GO in players) if(GO&&GO.guildname==M.guildname&&GO.inguild==3)
											count4GO++
										if(!count4GO)
											var/countg=0
											for(var/mob/G in players) if(G&&G.guildname==M.guildname) countg++
											if(countg>=3)
												if(GH1Raiders=="[M.guildname]"||GH3Raiders=="[M.guildname]")
													M<<"Your guild is currently raiding [GH1Raiders=="[M.guildname]"?"Hueco Mundo":"Soul Society"] GH."
													return
												if(!GH2Invaders.Find(M.client.computer_id)) GH2Invaders+=M.client.computer_id
												M.inhouse=2
												M.loc=locate(115,3,8)
												GH2Raiders="[M.guildname]"
												world<<"<font color=green><b><font size=2>[M.guildname] is invading the Earth GH."
												for(var/mob/W in players) if(W&&W.realplayer&&!W.ghindicater&&W.inguild&&GH2Owners=="[W.guildname]")
													W.overlays+='!in.dmi'
													W.ghindicater=1
											else M<<"You need three members online to do this."
								else
									if(GH2Raiders=="[M.guildname]")
										if(!GH2Invaders.Find(M.client.computer_id)) GH2Invaders+=M.client.computer_id
										M.inhouse=2
										M.loc=locate(115,3,8)
									else M<<"You have to be the Guild Leader to invade."
							else M<<"Earth GH is already being invaded."
						else M<<"Earth GH is still under delay."
				else return 0
			else
				if(istype(A,/obj/)) del(A)
	GH2out
		density = 0
		cantshunpo=1
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(GH2Owners=="[M.guildname]")
						if(GH2Raiders=="")
							if(GH2Defenders.Find(M.client.computer_id)) GH2Defenders-=M.client.computer_id
							M.inhouse=0
							M.loc=locate(175,31,1)
						else
							M<<"Your Guild House is being raided, defend it."
							return 0
					if(GH2Raiders=="[M.guildname]")
						M<<"You cannot leave while raiding."
						return 0
					else
						if(GH2Defenders.Find(M.client.computer_id)) GH2Defenders-=M.client.computer_id
						if(GH2Invaders.Find(M.client.computer_id)) GH2Invaders-=M.client.computer_id
						M.inhouse=0
						M.loc=locate(175,31,1)
				else return 0
			else
				if(istype(A,/obj/)) return
	GH2portal1//Earth to HM
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if(GH1Owners=="[M.guildname]")
						if(GH2Raiders=="")
							if(GH1Defenders.Find(M.client.computer_id)&&GH1Raiders!="")
								M<<"You have already died during that raid."
								return 0
							else
								if(GH2Defenders.Find(M.client.computer_id)) GH2Defenders-=M.client.computer_id
								GH1Defenders+=M.client.computer_id
								M.inhouse=1
								M.loc=locate(37,26,8)
								M<<"You've entered Hueco Mundo Guild House."
								M.ghpdly=1
								spawn(600) if(M) M.ghpdly=0
						else
							if(GH2Raiders=="[M.guildname]") M<<"You're invaded this Guild House, finish it."
							else M<<"Your Guild House is being raided, defend it."
							return 0
					else
						M<<"This isn't your Guild House."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	GH2portal2//Earth to SS
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if(GH3Owners=="[M.guildname]")
						if(GH2Raiders=="")
							if(GH3Defenders.Find(M.client.computer_id)&&GH3Raiders!="")
								M<<"You have already died during that raid."
								return 0
							else
								if(GH2Defenders.Find(M.client.computer_id)) GH2Defenders-=M.client.computer_id
								GH3Defenders+=M.client.computer_id
								M.inhouse=3
								M.loc=locate(38,55,8)
								M<<"You've entered Soul Society Guild House."
								M.ghpdly=1
								spawn(600) if(M) M.ghpdly=0
						else
							if(GH2Raiders=="[M.guildname]") M<<"You're invaded this Guild House, finish it."
							else M<<"Your Guild House is being raided, defend it."
							return 0
					else
						M<<"This isn't your Guild House."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	GH3in
		density = 0
		cantshunpo=1
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(!M.inguild)
						M<<"You need to be in a guild."
						return 0
					if(M.level<500)
						M<<"You need to be above Lv.500"
						return 0
					if(M.joinedctf||M.defender||M.ininvasion||M.insurvival||holdinghougyoku=="[M.name]"||M.insantaevent)
						M<<"You can't be signed for an event or holding the hougyoku."
						return 0
					if(GH3Defenders.Find(M.client.computer_id)&&GH3Raiders!="")
						M<<"You have already died during this raid."
						return 0
					if(GH3Invaders.Find(M.client.computer_id))
						M<<"You have already died during this raid."
						return 0
					if(GH3Owners=="[M.guildname]")
						if(!GH3Defenders.Find(M.client.computer_id))
							M.inhouse=3
							GH3Defenders+=M.client.computer_id
							M.loc=locate(38,32,8)
							M<<"You've entered Soul Society Guild House."
						else M<<"You already have a character in this Guild House."
					else
						if(!GH3delay)
							if(GH3Raiders==""||GH3Raiders=="[M.guildname]")
								if((M.inguild==3&&GH3Raiders=="")||(M.inguild==4&&GH3Raiders==""))
									if(M.inguild==3)
										var/countg=0
										for(var/mob/G in players) if(G&&G.guildname==M.guildname) countg++
										if(countg>=3)
											if(GH1Raiders=="[M.guildname]"||GH2Raiders=="[M.guildname]")
												M<<"Your guild is currently raiding [GH1Raiders=="[M.guildname]"?"Hueco Mundo":"Earth"] GH."
												return
											if(!GH3Invaders.Find(M.client.computer_id)) GH3Invaders+=M.client.computer_id
											M.inhouse=3
											M.loc=locate(38,32,8)
											GH3Raiders="[M.guildname]"
											world<<"<font color=green><b><font size=2>[M.guildname] is invading the Soul Society GH."
											for(var/mob/W in players) if(W&&W.realplayer&&!W.ghindicater&&W.inguild&&GH3Owners=="[W.guildname]")
												W.overlays+='!in.dmi'
												W.ghindicater=1
										else M<<"You need three members online to do this."
									else
										var/count4GO=0
										for(var/mob/GO in players) if(GO&&GO.guildname==M.guildname&&GO.inguild==3)
											count4GO++
										if(!count4GO)
											var/countg=0
											for(var/mob/G in players) if(G&&G.guildname==M.guildname) countg++
											if(countg>=3)
												if(GH1Raiders=="[M.guildname]"||GH2Raiders=="[M.guildname]")
													M<<"Your guild is currently raiding [GH1Raiders=="[M.guildname]"?"Hueco Mundo":"Earth"] GH."
													return
												if(!GH3Invaders.Find(M.client.computer_id)) GH3Invaders+=M.client.computer_id
												M.inhouse=3
												M.loc=locate(38,32,8)
												GH3Raiders="[M.guildname]"
												world<<"<font color=green><b><font size=2>[M.guildname] is invading the Soul Society GH."
												for(var/mob/W in players) if(W&&W.realplayer&&!W.ghindicater&&W.inguild&&GH3Owners=="[W.guildname]")
													W.overlays+='!in.dmi'
													W.ghindicater=1
											else M<<"You need three members online to do this."
								else
									if(GH3Raiders=="[M.guildname]")
										if(!GH3Invaders.Find(M.client.computer_id)) GH3Invaders+=M.client.computer_id
										M.inhouse=3
										M.loc=locate(38,32,8)
									else M<<"You have to be the Guild Leader to invade."
							else M<<"Soul Society GH is already being invaded."
						else M<<"Soul Society GH is still under delay."
				else return 0
			else
				if(istype(A,/obj/)) del(A)
	GH3out
		density = 0
		cantshunpo=1
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(GH3Owners=="[M.guildname]")
						if(GH3Raiders=="")
							if(GH3Defenders.Find(M.client.computer_id)) GH3Defenders-=M.client.computer_id
							M.inhouse=0
							M.loc=locate(77,166,5)
						else
							M<<"Your Guild House is being raided, defend it."
							return 0
					if(GH3Raiders=="[M.guildname]")
						M<<"You cannot leave while raiding."
						return 0
					else
						if(GH3Defenders.Find(M.client.computer_id)) GH3Defenders-=M.client.computer_id
						if(GH3Invaders.Find(M.client.computer_id)) GH3Invaders-=M.client.computer_id
						M.inhouse=0
						M.loc=locate(77,166,5)
				else return 0
			else
				if(istype(A,/obj/)) return
	GH3portal1//SS to HM
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if(GH1Owners=="[M.guildname]")
						if(GH3Raiders=="")
							if(GH1Defenders.Find(M.client.computer_id)&&GH1Raiders!="")
								M<<"You have already died during that raid."
								return 0
							else
								if(GH3Defenders.Find(M.client.computer_id)) GH3Defenders-=M.client.computer_id
								GH1Defenders+=M.client.computer_id
								M.inhouse=1
								M.loc=locate(38,26,8)
								M<<"You've entered Hueco Mundo Guild House."
								M.ghpdly=1
								spawn(600) if(M) M.ghpdly=0
						else
							if(GH3Raiders=="[M.guildname]") M<<"You're invaded this Guild House, finish it."
							else M<<"Your Guild House is being raided, defend it."
							return 0
					else
						M<<"This isn't your Guild House."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
	GH3portal2//SS to Earth
		density = 0
		cantshunpo=1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer)
					if(M.ghpdly)
						usr<<"You're on your one minute guild house portal delay."
						return
					if(GH2Owners=="[M.guildname]")
						if(GH3Raiders=="")
							if(GH2Defenders.Find(M.client.computer_id)&&GH2Raiders!="")
								M<<"You have already died during that raid."
								return 0
							else
								if(GH3Defenders.Find(M.client.computer_id)) GH3Defenders-=M.client.computer_id
								GH2Defenders+=M.client.computer_id
								M.inhouse=2
								M.loc=locate(115,26,8)
								M<<"You've entered Earth Guild House."
								M.ghpdly=1
								spawn(600) if(M) M.ghpdly=0
						else
							if(GH3Raiders=="[M.guildname]") M<<"You're invaded this Guild House, finish it."
							else M<<"Your Guild House is being raided, defend it."
							return 0
					else
						M<<"This isn't your Guild House."
						return 0
				else return 0
			else
				if(istype(A,/obj/)) return 0
//Tutorial
	starterhospout
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client) M.loc = locate(16,172,8)
			else
				if(istype(A,/obj/)) return
	starterbarberin
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client) M.loc = locate(175,156,7)
			else
				if(istype(A,/obj/)) return
	starterbarberout
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client) M.loc = locate(9,172,8)
			else
				if(istype(A,/obj/)) return
	startertanin
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client) M.loc = locate(173,190,7)
			else
				if(istype(A,/obj/)) return
	startertanout
		density = 0
		name=""
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client) M.loc = locate(22,172,8)
			else
				if(istype(A,/obj/)) return
mob
	Crucifix
		density=1
		NPC=1
		name="Crucifix"
		icon='crucifix.dmi'

turf/flag
	RedS
		icon='flagstand.dmi'
		icon_state="redstand"
		density=0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.blueflag&&!M.redflag&&M.redteam&&!RedTeamFlag)
					usr<<"\red Your team needs their flag!"
					return
				if(M.realplayer&&M.redflag&&!M.blueflag&&M.redteam&&!RedTeamFlag)
					world<<output("<font color=red>[M] has returned the Red Teams flag!", "eventoutput.eventoutput")
					M.redflag=0
					M.overlays-='redflagtag.dmi'
					RedTeamFlag=1
					for(var/obj/flag/FlagR/FR in world)
						FR.loc=locate(41,174,10)
						FR.invisibility=0
				else
					if(M.realplayer&&M.blueflag&&M.redteam&&RedTeamFlag)
						if(RedTeamScore>=2)
							BlueTeamScore=0
							RedTeamScore=0
							RedTeamFlag=1
							BlueTeamFlag=1
							M.overlays-='blueflagtag.dmi'
							ctf=0
							ctfjoined.Cut()
							for(var/obj/flag/FlagB/FB in world)
								FB.loc=locate(149,159,10)
								FB.invisibility=0
							for(var/obj/flag/FlagR/FR in world)
								FR.loc=locate(41,174,10)
								FR.invisibility=0
							for(var/turf/ctfground/CG in world)
								CG.icon_state="regular"
								CG.density=0
							for(var/mob/CTF in players) if(CTF.realplayer)
								CTF.hasclothes["invincibilitypill"]=0
								CTF.hasclothes["speedpill"]=0
								CTF.Stats2()
								CTF<<output("<b><font color=red size=2>[M] has scored, Red Team wins!", "eventoutput.eventoutput")
								if(CTF.watching)
									CTF.watching=0
									CTF.overlays-='watching.dmi'
									CTF.client.eye=CTF
									CTF.client.perspective=EYE_PERSPECTIVE
								CTF.redflag=0
								CTF.blueflag=0
								CTF.overlays-='redflagtag.dmi'
								CTF.overlays-='blueflagtag.dmi'
								if(CTF.joinedctf)
									CTF.loc=locate(8,193,8)
									CTF.safe=1
									CTF.joinedctf=0
									if(CTF.redteam)
										CTF<<"+[(CTF.level*8)] experience."
										CTF<<"+2 skill points."
										CTF.exp+=(CTF.level*8)
										CTF.skillpoints+=2
										CTF.ctfwins+=1
										CTF.redteam=0
										CTF.overlays-=image('redtag.dmi',icon_state="[CTF.level>=1400?"god":"normal"]")
										if(CTF.trohanquest==1&&!CTF.trohanquestCTF) CTF.trohanquestCTF=1
									if(CTF.blueteam)
										CTF<<"+[(CTF.level*4)] experience."
										CTF.exp+=(CTF.level*4)
										CTF.blueteam=0
										CTF.overlays-=image('bluetag.dmi',icon_state="[CTF.level>=1400?"god":"normal"]")
							spawn() Events()
						else
							if(RedTeamScore<=1&&M.blueflag&&!BlueTeamFlag)
								RedTeamScore+=1
								M.blueflag=0
								M.overlays-='blueflagtag.dmi'
								BlueTeamFlag=1
								world<<output("<font color=red>[M] has scored for the Red Team!<br><font color=red><b>Red Team:</b> [RedTeamScore]/3.<br><font color=blue><b>Blue Team:</b> [BlueTeamScore]/3.<br><font color=green><b>Effects:</b> [ctfgroundeffects?"On, blue lava enabled.":"Off."]", "eventoutput.eventoutput")
								for(var/obj/flag/FlagB/FB in world)
									FB.loc=locate(149,159,10)
									FB.invisibility=0
								if(ctfgroundeffects)
									for(var/turf/ctfground/CG in world)
										CG.icon_state="blue"
										CG.density=1
			else if(istype(A,/obj/)) del(A)

turf/flag
	BlueS
		icon='flagstand.dmi'
		icon_state="bluestand"
		density=0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.realplayer&&M.redflag&&!M.blueflag&&M.blueteam&&!BlueTeamFlag)
					usr<<"\blue Your team needs their flag!"
					return
				if(M.realplayer&&M.blueflag&&!M.redflag&&M.blueteam&&!BlueTeamFlag)
					world<<output("<font color=blue>[M] has returned the Blue Teams flag!", "eventoutput.eventoutput")
					M.blueflag=0
					M.overlays-='blueflagtag.dmi'
					BlueTeamFlag=1
					for(var/obj/flag/FlagB/FB in world)
						FB.loc=locate(149,159,10)
						FB.invisibility=0
				else
					if(M.realplayer&&M.redflag&&M.blueteam&&BlueTeamFlag)
						if(BlueTeamScore>=2)
							BlueTeamScore=0
							RedTeamScore=0
							RedTeamFlag=1
							BlueTeamFlag=1
							M.overlays-='redflagtag.dmi'
							ctf=0
							ctfjoined.Cut()
							for(var/obj/flag/FlagB/FB in world)
								FB.loc=locate(149,159,10)
								FB.invisibility=0
							for(var/obj/flag/FlagR/FR in world)
								FR.loc=locate(41,174,10)
								FR.invisibility=0
							for(var/turf/ctfground/CG in world)
								CG.icon_state="regular"
								CG.density=0
							for(var/mob/CTF in players) if(CTF.realplayer)
								CTF.hasclothes["invincibilitypill"]=0
								CTF.hasclothes["speedpill"]=0
								CTF.Stats2()
								CTF<<output("<b><font color=blue size=2>[M] has scored, Blue Team wins!", "eventoutput.eventoutput")
								if(CTF.watching)
									CTF.watching=0
									CTF.overlays-='watching.dmi'
									CTF.client.eye=CTF
									CTF.client.perspective=EYE_PERSPECTIVE
								CTF.redflag=0
								CTF.blueflag=0
								CTF.overlays-='redflagtag.dmi'
								CTF.overlays-='blueflagtag.dmi'
								if(CTF.joinedctf)
									CTF.loc=locate(8,193,8)
									CTF.safe=1
									CTF.joinedctf=0
									if(CTF.blueteam)
										CTF<<"+[(CTF.level*8)] experience."
										CTF<<"+2 skill points."
										CTF.exp+=(CTF.level*8)
										CTF.skillpoints+=2
										CTF.ctfwins+=1
										CTF.blueteam=0
										CTF.overlays-=image('bluetag.dmi',icon_state="[CTF.level>=1400?"god":"normal"]")
										if(CTF.trohanquest==1&&!CTF.trohanquestCTF) CTF.trohanquestCTF=1
									if(CTF.redteam)
										CTF<<"+[(CTF.level*4)] experience."
										CTF.exp+=(CTF.level*4)
										CTF.redteam=0
										CTF.overlays-=image('redtag.dmi',icon_state="[CTF.level>=1400?"god":"normal"]")
							spawn() Events()
						else
							if(BlueTeamScore<=1&&M.redflag&&!RedTeamFlag)
								BlueTeamScore+=1
								M.redflag=0
								M.overlays-='redflagtag.dmi'
								RedTeamFlag=1
								world<<output("<font color=blue>[M] has scored for the Blue Team!<br><font color=red><b>Red Team:</b> [RedTeamScore]/3.<br><font color=blue><b>Blue Team:</b> [BlueTeamScore]/3.<br><font color=green><b>Effects:</b> [ctfgroundeffects?"On, red lava enabled.":"Off."]", "eventoutput.eventoutput")
								for(var/obj/flag/FlagR/FR in world)
									FR.loc=locate(41,174,10)
									FR.invisibility=0
								if(ctfgroundeffects)
									for(var/turf/ctfground/CG in world)
										CG.icon_state="red"
										CG.density=1
			else
				if(istype(A,/obj/))
					if(istype(A,/obj/Bankai/RenjiTrail)) return
					else del(A)
turf
	FakeSS2Portal
		density=1
		icon='portal2.dmi'
		icon_state="open"
		name=""
		invisibility=1
	groundsnow
		name=""
		icon='Snow.dmi'
		icon_state="ground"
		diggable=1
	specialwater
		name=""
		icon='turfs.dmi'
		icon_state="water"
		diggable=1
	specialentrance
		name=""
		icon = 'turfs.dmi'
		icon_state = "bb3"
		diggable=1
	flysnow
		name=""
		layer=MOB_LAYER+100
		icon='Snow.dmi'
		icon_state="flysnow"
		diggable=1
	ctfground
		density=0
		icon='ctfground.dmi'
		icon_state="regular"
		name=""