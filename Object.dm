mob/var
	tmp
		speedpill=0
		pilldelay=0
		usingcellphone=0
		digging=0
		hasdug=0
		beingraped=0
		eviserating=0
		eatingramen=0
		eatingsalad=0
		eatingriceballs=0
		drinking=0
	list
		wearingclothes=list(shirt=0,goggles=0,pants=0,shades=0,scarf=0,labcoat=0,shoes=0,headband=0,trainee=0,shinigami1=0,eyepatch=0,
			sheath=0,komamura=0,shinigami2=0,mayurihat=0,uraharahat=0,uraharasuit=0,shinigami4=0,cap1=0,cap2=0,suit=0,espada=0,ninja=0,
			shunsuicape=0,shunsuihat=0,shinigami3=0,armband=0,gloves=0,cape=0,santa=0,quincy=0,fireworkgun=0,arrmask1=0,arrmask2=0,
			arrmask3=0,arrmask4=0,arrmask5=0,arrmask6=0,arrmask7=0,arrmask8=0,arrmask9=0,arrmask10=0,arrmask11=0,arrmask12=0,
			arrmask13=0,arrmask14=0,arrmask15=0,arrmask16=0,arrmask17=0,arrmask18=0,kanonjicane=0,soccerball=0,ururugun=0,
			kendo=0,fightinggloves=0,onarrmask1=0,onarrmask2=0,sanrei=0)

		hasclothes=list(shirt=0,goggles=0,pants=0,shades=0,scarf=0,labcoat=0,shoes=0,headband=0,trainee=0,shinigami1=0,eyepatch=0,
			sheath=0,komamura=0,shinigami2=0,mayurihat=0,uraharahat=0,uraharasuit=0,shinigami4=0,cap=0,suit=0,espada=0,ninja=0,onarrmask1=0,
			shunsuicape=0,shunsuihat=0,shinigami3=0,armband=0,gloves=0,cape=0,santa=0,quincy=0,fireworkgun=0,arrmask1=0,arrmask2=0,
			arrmask3=0,arrmask4=0,arrmask5=0,arrmask6=0,arrmask7=0,arrmask8=0,arrmask9=0,arrmask10=0,arrmask11=0,arrmask12=0,
			arrmask13=0,arrmask14=0,arrmask15=0,arrmask16=0,arrmask17=0,arrmask18=0,respecorb=0,kendo=0,fightinggloves=0,
			jintabat=0,ururugun=0,soccerball=0,fatiguepill=0,reiatsupill=0,healthpill=0,enhancepill=0,shovel=0,kanonjicane=0,
			zanpakutou=0,zanpakutouzangetsu=0,zanpakutounnoitora=0,hellbutterfly=0,cellphone=0,bombos=0,ether=0,quake=0,
			fireworklauncher=0,ramen=0,salad=0,riceball=0,sake=0,HC=0,invincibilitypill=0,speedpill=0,sanrei=0,onarrmask2=0)
obj/var
	NV = "Wear"
	path3
	TOwner
	hitting=0
	tmp
		kamex=0
		kamey=0
		thit=0
		stopped=0
		hitcount=0
obj/NPCWalk
	density=0
obj
	var/incriment=0
	Yen_Drop
		icon='crystals.dmi'
		icon_state="yen"
		New()
			..()
			spawn(200) del(src)
		verb/Get()
			set src in oview(1)
			set category=null
			if(src.owner!=usr)
				usr<<"This doesn't belong to you!"
				return
			if(usr.loc!=src.loc) return
			var/randomnum=rand(2,8)
			if(src.incriment<=0) usr.yen+=randomnum
			else
				randomnum=incriment
				usr.yen+=randomnum
			usr<<"+[randomnum] Yen."
			del(src)

	Egg_Drop
		icon='eggs.dmi'
		New()
			..()
			spawn(200) del(src)
		verb/Get()
			set src in oview(1)
			set category=null
			if(src.owner!=usr)
				usr<<"This doesn't belong to you!"
				return
			if(usr.loc!=src.loc) return
			var/randomnum=rand(10,20)
			if(src.incriment<=0) usr.yen+=randomnum
			else
				randomnum=incriment
				usr.yen+=randomnum
			usr<<"<b><font size=3><FONT COLOR=#f5deb3>H</FONT><FONT COLOR=#f3dcb7>a</FONT><FONT COLOR=#f0d9bb>p</FONT><FONT COLOR=#edd5be>p</FONT><FONT COLOR=#ead2c2>y</FONT><FONT COLOR=#e7cfc6> </FONT><FONT COLOR=#e4ccca>E</FONT><FONT COLOR=#e1c9ce>a</FONT><FONT COLOR=#dec5d1>s</FONT><FONT COLOR=#dbc2d5>t</FONT><FONT COLOR=#d8bfd8>e</FONT><FONT COLOR=#dac5dc>r</FONT><FONT COLOR=#ddcbdf> </FONT><FONT COLOR=#dfd1e3>f</FONT><FONT COLOR=#e1d7e7>r</FONT><FONT COLOR=#e3ddea>o</FONT><FONT COLOR=#e6e2ee>m</FONT><FONT COLOR=#e8e8f1> </FONT><FONT COLOR=#eaeef5>B</FONT><FONT COLOR=#ecf4f9>L</FONT><FONT COLOR=#effafc>N</FONT><FONT COLOR=#f0ffff>!</FONT>"
			usr<<"+[randomnum] Yen."
			switch(rand(1,3))
				if(1)
					usr<<"+1 SP"
					usr.skillpoints+=1
				if(2)
					var/randomexp=rand(100,500)
					usr<<"+[randomexp] experience."
					usr.exp+=randomexp
					usr.LevelUp()
				if(3)
					usr<<"You've been completely restored."
					usr.stam=usr.Mstam
					usr.reiryoku=usr.Mreiryoku
					usr.wound=0
			del(src)

	Health_Crystal
		icon='crystals.dmi'
		icon_state="red"
		New()
			..()
			spawn(200) del(src)
		verb/Get()
			set src in oview(1)
			set category=null
			if(!usr.insurvival)
				if(src.owner!=usr)
					usr<<"This doesn't belong to you!"
					return
				if(usr.loc!=src.loc) return
				if(usr.stam<usr.Mstam)
					usr.stam+=round(usr.Mstam/8)
					usr<<"+[round(usr.Mstam/8)]"
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			else
				usr.hitpoints+=5
				usr<<"+5 HP"
				if(usr.hitpoints>30) usr.hitpoints=30
			del(src)

	Reiatsu_Crystal
		icon='crystals.dmi'
		icon_state="blue"
		name="Reiryoku Crystal"
		New()
			..()
			spawn(200) del(src)
		verb/Get()
			set src in oview(1)
			set category=null
			if(!usr.insurvival)
				if(src.owner!=usr)
					usr<<"This doesn't belong to you!"
					return
				if(usr.loc!=src.loc) return
				if(usr.reiryoku<usr.Mreiryoku)
					usr.reiryoku+=round(usr.Mreiryoku/5)
					usr<<"+[round(usr.Mreiryoku/5)]"
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			else if(usr.reiryoku<usr.Mreiryoku)
				usr.reiryoku+=round(usr.Mreiryoku/5)
				usr<<"+[round(usr.Mreiryoku/5)]"
				if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			del(src)

	Fatigue_Crystal
		icon='crystals.dmi'
		icon_state="green"
		New()
			..()
			spawn(200) del(src)
		verb/Get()
			set src in oview(1)
			set category=null
			if(!usr.insurvival)
				if(src.owner!=usr)
					usr<<"This doesn't belong to you!"
					return
				if(usr.loc!=src.loc) return
				var/fatigueloss=rand(10,30)
				usr<<"-[fatigueloss]%"
				usr.fatigue-=fatigueloss
				if(usr.fatigue<0) usr.fatigue=0
			else
				var/fatigueloss=rand(10,30)
				usr<<"-[fatigueloss]%"
				usr.fatigue-=fatigueloss
				if(usr.fatigue<0) usr.fatigue=0
			del(src)

	Wound_Crystal
		icon='crystals.dmi'
		icon_state="gold"
		New()
			..()
			spawn(200) del(src)
		verb/Get()
			set src in oview(1)
			set category=null
			if(src.owner!=usr)
				usr<<"This doesn't belong to you!"
				return
			if(usr.loc!=src.loc) return
			var/woundloss=rand(2,8)
			usr<<"-[woundloss]%"
			usr.wound-=woundloss
			if(usr.wound<0) usr.wound=0
			del(src)

	Respecorb
		name="Respec Orb"
		icon='respecorb.dmi'
		verb/Get()
			set src in oview(1)
			set category=null
			if(usr.hasclothes["respecorb"]==1)
				usr<<"You have one already."
				return
			usr.hasclothes["respecorb"]=1
			del(src)
		Click()
			if(usr.knockedout||usr.invaizard||usr.inshikai||usr.inbankai||usr.goingshikai||usr.goingbankai||usr.animating||usr.inrelease||usr.Frozen) return
			if(usr.hasclothes["respecorb"]==1)
				view(usr)<<"<font color=green size=2>[usr] has unleashed the Respec Orb!"
				usr<<"-New Statistics-<br>  Strength: [usr.Mstrength] to [round((usr.powerups*10)+10)]<br>  Reiatsu: [usr.Mreiatsu] to [round((usr.powerups*10)+10)]<br>  Defense: [usr.Mdefense] to [round((usr.powerups*10)+10)]<br>  Reiryoku: [usr.Mreiatsu] to [round((usr.powerups*10)+10)]<br>  EXP Points: [usr.battlelevel] to [(usr.powerups*20)]"
				usr.hasclothes["respecorb"]=0
				usr.Frozen=1
				usr.Mstrength=round((usr.powerups*10)+10)
				usr.Mreiatsu=round((usr.powerups*10)+10)
				usr.Mdefense=round((usr.powerups*10)+10)
				usr.Mreiryoku=round((usr.powerups*10)+10)
				usr.battlelevel=((usr.powerups*20))
				usr.Mstam=round(1000+usr.Mdefense+(usr.powerups*130))
				usr.stam=usr.Mstam
				usr.strength=usr.Mstrength
				usr.reiatsu=usr.Mreiatsu
				usr.defense=usr.Mdefense
				usr.reiryoku=usr.Mreiryoku
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				var/amount=8
				usr.dir=SOUTH
				usr.LvlUp()
				while(amount)
					if(!amount) break
					usr.dir=turn(usr.dir,90)
					usr.quincyhit()
					amount--
					sleep(2)
				usr.dir=SOUTH
				usr.LvlUp()
				usr.Frozen=0

	Stamina_Pill
		icon='pills.dmi'
		invisibility=1
		icon_state="r"
		verb/Get()
			set src in oview(1)
			set category=null
			if(usr.squadnum!="12") return
			if(usr.hasclothes["fatiguepill"]==1||usr.hasclothes["reiatsupill"]==1||usr.hasclothes["healthpill"]==1)
				usr<<"You may only carry one pill at a time."
				return
			usr.hasclothes["healthpill"]=1
			del(src)
		Click()
			if(usr.hasclothes["healthpill"]==1)
				if(!usr.pilldelay)
					if(usr.stam<usr.Mstam)
						usr.stam+=round(usr.Mstam/8)
						if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
						usr.hasclothes["healthpill"]=0
						usr.fatigue+=10
						usr<<"+[round(usr.Mstam/8)]"
						usr.pilldelay=1
						spawn(600) if(usr) usr.pilldelay=0
					else usr<<"You don't need this right now."
				else usr<<"Minute delay on pill uses."

	Reiatsu_Pill
		icon='pills.dmi'
		icon_state="b"
		invisibility=1
		name="Reiryoku Pill"
		verb/Get()
			set src in oview(1)
			set category=null
			if(usr.squadnum!="12") return
			if(usr.hasclothes["fatiguepill"]==1||usr.hasclothes["reiatsupill"]==1||usr.hasclothes["healthpill"]==1)
				usr<<"You may only carry one pill at a time."
				return
			usr.hasclothes["reiatsupill"]=1
			del(src)
		Click()
			if(usr.hasclothes["reiatsupill"]==1)
				if(!usr.pilldelay)
					if(usr.reiryoku<usr.Mreiryoku)
						usr.reiryoku+=round(usr.Mreiryoku/5)
						if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
						usr.hasclothes["reiatsupill"]=0
						usr.fatigue+=10
						usr<<"+[round(usr.Mreiryoku/5)]"
						usr.pilldelay=1
						spawn(600) if(usr) usr.pilldelay=0
					else usr<<"You don't need this right now."
				else usr<<"Minute delay on pill uses."

	Fatigue_Pill
		icon='pills.dmi'
		invisibility=1
		icon_state="g"
		verb/Get()
			set src in oview(1)
			set category=null
			if(usr.squadnum!="12") return
			if(usr.hasclothes["fatiguepill"]==1||usr.hasclothes["reiatsupill"]==1||usr.hasclothes["healthpill"]==1)
				usr<<"You may only carry one pill at a time."
				return
			usr.hasclothes["fatiguepill"]=1
			del(src)
		Click()
			if(usr.hasclothes["fatiguepill"]==1)
				if(!usr.pilldelay)
					if(usr.fatigue>0)
						var/fatigueloss=rand(10,30)
						usr.fatigue-=fatigueloss
						if(usr.fatigue<0) usr.fatigue=0
						usr<<"-[fatigueloss]%"
						usr.hasclothes["fatiguepill"]=0
						usr.pilldelay=1
						spawn(600) if(usr) usr.pilldelay=0
					else usr<<"You don't need this right now."
				else usr<<"Minute delay on pill uses."

	Enhancing_Pill
		icon='pills.dmi'
		invisibility=1
		icon_state="o"
		verb/Get()
			set src in oview(1)
			set category=null
			if(usr.squadnum!="4") return
			if(usr.hasclothes["enhancepill"]==1)
				usr<<"You may only carry one pill at a time."
				return
			usr.hasclothes["enhancepill"]=1
			usr<<"This pill will boost your stats for two minutes. Careful, it has a random fatigue cost at the end."
			del(src)
		Click()
			if(usr.hougpower) return
			if(usr.hasclothes["enhancepill"]==1&&!usr.inshikai&&!usr.inbankai&&!usr.invaizard)
				if(!usr.pilldelay)
					usr.hasclothes["enhancepill"]=0
					usr.strength+=(usr.Mstrength*1.5)
					usr.defense+=(usr.Mdefense*1.5)
					usr.reiatsu+=(usr.Mreiatsu*1.5)
					usr.reiryokuupgrade+=(usr.Mreiryoku*1.5)
					usr.pilldelay=2
					spawn(1200) if(usr)
						usr.pilldelay=1
						usr.strength=usr.Mstrength
						usr.defense=usr.Mdefense
						usr.reiatsu=usr.Mreiatsu
						usr.reiryokuupgrade=0
						usr.fatigue=min(100,(usr.fatigue+rand(25,50)))
					spawn(1800) if(usr) usr.pilldelay=0
				else usr<<"Three minute delay on pill use, after side-effects."
			else usr<<"Cannot use this in shikai or bankai."

	Invincibility_Pill
		icon='pills.dmi'
		invisibility=1
		icon_state="i"
		verb/Get()
			set src in oview(1)
			set category=null
			if(!ctf) return
			if(usr.level<450)
				if(usr.hasclothes["invincibilitypill"]==1||usr.hasclothes["speedpill"]==1) usr<<"You may only carry one pill at a time."
				else
					usr<<"You've obtained the Invincibility Pill."
					usr.hasclothes["invincibilitypill"]=1
			else usr<<"Only those under level 450 can use this."
		Click()
			if(!ctf)
				usr.hasclothes["invincibilitypill"]=0
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				return
			if(usr.redflag||usr.blueflag)
				usr<<"You're carrying a flag right now!"
				return
			if(usr.hasclothes["invincibilitypill"]==1)
				if(!usr.pilldelay)
					usr.pilldelay=1
					spawn(600) if(usr) usr.pilldelay=0
					usr.parrying=1
					usr.overlays+='invincibility.dmi'
					usr<<"You've become invincible for 45 seconds."
					spawn(450) if(usr)
						usr.parrying=0
						usr.overlays-='invincibility.dmi'
						usr.hasclothes["invincibilitypill"]=0
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				else usr<<"Minute delay on pill uses."

	Speed_Pill
		icon='pills.dmi'
		invisibility=1
		icon_state="s"
		verb/Get()
			set src in oview(1)
			set category=null
			if(!ctf) return
			if(usr.level<450)
				if(usr.hasclothes["invincibilitypill"]==1||usr.hasclothes["speedpill"]==1) usr<<"You may only carry one pill at a time."
				else
					usr<<"You've obtained the Speed Pill."
					usr.hasclothes["speedpill"]=1
			else usr<<"Only those under level 450 can use this."
		Click()
			if(!ctf)
				usr.hasclothes["speedpill"]=0
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				return
			if(usr.redflag||usr.blueflag)
				usr<<"You're carrying a flag right now!"
				return
			if(usr.hasclothes["speedpill"]==1)
				if(!usr.pilldelay)
					usr.pilldelay=1
					spawn(600) if(usr) usr.pilldelay=0
					usr.speedpill=1
					usr.overlays+='speed.dmi'
					usr<<"You've become faster for 45 seconds. (Does not make you faster with flag)"
					spawn(450) if(usr)
						usr.speedpill=0
						usr.overlays-='speed.dmi'
						usr.hasclothes["speedpill"]=0
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				else usr<<"One minute delay on pill uses."

obj/clothes
	Shirt
		name = "Shirt"
		icon = 'BleachShirt.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing||usr.hasclothes["shirt"]==0)return
			usr.colorizing=1
			var/icon/I
			if(usr.wearingclothes["shirt"]==1)
				if(usr.gender!="female")
					usr.overlays-='BleachShirt.dmi'
					I=new('BleachShirt.dmi')
				else
					usr.overlays-='BLN Fem Shirt.dmi'
					I=new('BLN Fem Shirt.dmi')
				usr.wearingclothes["shirt"]=0
			else
				usr.color_shirt=input(usr,"","",usr.color_shirt) as color
				ASSERT(usr)
				if(usr.gender!="female") I=new('BleachShirt.dmi')
				else I=new('BLN Fem Shirt.dmi')
				usr.wearingclothes["shirt"]=1
			if(I)
				I.icon+="[usr.color_shirt]"
				if(usr.wearingclothes["shirt"]==1) usr.overlays+=I
				else usr.overlays-=I
				del(I)
			usr.colorizing=0
			usr<<"You [usr.wearingclothes["shirt"]==1?"wear":"remove"] the [src.name]."

	Shades
		name = "Shades"
		icon = 'Shades.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["shades"]==1)
				if(usr.wearingclothes["shades"]==1)
					usr.overlays -= 'Shades.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["shades"]=0
				else
					usr.wearingclothes["shades"]=1
					usr.overlays+='Shades.dmi'
					usr << "You wear the [src.name]."

	KomamuraHelm
		name = "Komamura Helmet"
		icon = 'komamurahelm.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["komamura"]==1)
				if(!usr.talking)
					if(usr.wearingclothes["komamura"]==1)
						usr.overlays-='komamurahelm.dmi'
						usr.wearingclothes["komamura"]=0
					else
						usr.overlays+='komamurahelm.dmi'
						usr.wearingclothes["komamura"]=1
					usr<<"You [usr.wearingclothes["komamura"]==1?"wear":"remove"] the [src.name]."
					if(usr.Hair!="Bald")
						var/icon/I
						switch(usr.Hair)
							if("Emo") I=new('Emohair.dmi')
							if("Lisa") I=new('hair lisa.dmi')
							if("Aizen") I=new('Aizen - Complete.dmi')
							if("Asano") I=new('Asano - Complete.dmi')
							if("Isshen") I=new('Isshen - Complete.dmi')
							if("Gin") I=new('hair gin.dmi')
							if("Jidanbou") I=new('Jidanbou - Complete.dmi')
							if("Matsumoto") I=new('Matsumoto - Complete.dmi')
							if("Sanna") I=new('Sanna - Complete.dmi')
							if("Tetsuzaemon") I=new('Tetsuzaemon - Complete.dmi')
							if("Ururu") I=new('Ururu - Complete.dmi')
							if("Yoruichi") I=new('Yoruichi - Complete.dmi')
							if("Pigtails") I=new('Chick hair.dmi')
							if("Rukia") I=new('hair rukia.dmi')
							if("Ichigo") I=new('hair ichigo.dmi')
							if("Hinamori") I=new('hair hinamori.dmi')
							if("New One") I=new('hair amelie.dmi')
							if("Toushirou") I=new('hair toushirou.dmi')
							if("Renji") I=new('hair renji.dmi')
							if("Ukitake") I=new('hair ukitake.dmi')
							if("Kenpachi") I=new('hair kenpachi.dmi')
							if("Ishida") I=new('hair ishida.dmi')
							if("Sado") I=new('hair sado.dmi')
							if("Kira") I=new('hair kira.dmi')
							if("Afro") I=new('hair afro.dmi')
							if("Tousen") I=new('hair tousen.dmi')
							if("Harribel") I=new('hair harribel.dmi')
							if("Kukaku") I=new('hair kukaku.dmi')
							if("Byakuya") I=new('hair byakuya.dmi')
							if("Shinji") I=new('hair shinji.dmi')
						if(I)
							I.icon+="[usr.color_hair]"
							if(usr.wearingclothes["komamura"]==1) usr.overlays+=I
							else usr.overlays-=I
							del(I)

	Goggles
		name = "Goggles"
		icon = 'tousengoggles.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["goggles"]==1)
				if(usr.wearingclothes["goggles"]==1)
					usr.overlays -= 'tousengoggles.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["goggles"]=0
				else
					usr.wearingclothes["goggles"]=1
					usr.overlays+='tousengoggles.dmi'
					usr << "You wear the [src.name]."

	ShunsuiCape
		name = "Shunsui Cape"
		icon = 'shunsuicape.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["shunsuicape"]==1)
				if(usr.wearingclothes["shunsuicape"]==1)
					usr.overlays -= 'shunsuicape.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["shunsuicape"]=0
				else
					usr.wearingclothes["shunsuicape"]=1
					usr.overlays+='shunsuicape.dmi'
					usr << "You wear the [src.name]."

	ShunsuiHat
		name = "Shunsui Hat"
		icon = 'shunsuihat.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["shunsuihat"]==1)
				if(usr.wearingclothes["shunsuihat"]==1)
					usr.overlays -= 'shunsuihat.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["shunsuihat"]=0
				else
					usr.wearingclothes["shunsuihat"]=1
					usr.overlays+='shunsuihat.dmi'
					usr << "You wear the [src.name]."

	MayuriHat
		name = "Mayuri Hat"
		icon = 'mayurihat.dmi'
		NV="Wear"
		layer=MOB_LAYER+1
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["mayurihat"]==1)
				if(usr.wearingclothes["mayurihat"]==1)
					usr.overlays -= /obj/clothes/MayuriHat
					usr << "You remove the [src.name]."
					usr.wearingclothes["mayurihat"]=0
				else
					usr.wearingclothes["mayurihat"]=1
					usr.overlays+=/obj/clothes/MayuriHat
					usr << "You wear the [src.name]."
	UraharaHat
		name = "Urahara Hat"
		icon = 'uraharahat.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["uraharahat"]==1)
				if(usr.wearingclothes["uraharahat"]==1)
					usr.overlays -= 'uraharahat.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["uraharahat"]=0
				else
					usr.wearingclothes["uraharahat"]=1
					usr.overlays+='uraharahat.dmi'
					usr << "You wear the [src.name]."

	UraharaSuit
		name = "Urahara Suit"
		icon = 'uraharasuit.dmi'
		NV="Wear"
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["uraharasuit"]==1)
				if(usr.wearingclothes["uraharasuit"]==1)
					usr.overlays -= 'uraharasuit.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["uraharasuit"]=0
				else
					usr.wearingclothes["uraharasuit"]=1
					usr.overlays+='uraharasuit.dmi'
					usr << "You wear the [src.name]."

	Scarf
		name = "Scarf"
		NV="Wear"
		icon = 'NinjaScarfBlack.dmi'
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["scarf"]==1)
				usr.colorizing=1
				var/icon/I=new('NinjaScarfBlack.dmi')
				if(usr.wearingclothes["scarf"]==1)
					usr.wearingclothes["scarf"]=0
					usr.overlays-='NinjaScarfBlack.dmi'
				else
					usr.color_scarf=input(usr,"","",usr.color_scarf) as color
					ASSERT(usr)
					usr.wearingclothes["scarf"]=1
				if(I)
					I.icon+="[usr.color_scarf]"
					usr.overlays+=I
					if(usr.wearingclothes["scarf"]==1) usr.overlays+=I
					else usr.overlays-=I
					del(I)
				usr<<"You [usr.wearingclothes["scarf"]==1?"wear":"remove"] the [src.name]."
				usr.colorizing=0

	Gloves
		name = "Gloves"
		NV="Wear"
		icon = 'gloves.dmi'
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["gloves"]==1)
				usr.colorizing=1
				var/icon/I=new('gloves.dmi')
				if(usr.wearingclothes["gloves"]==1)
					usr.wearingclothes["gloves"]=0
					usr.overlays -= 'gloves.dmi'
				else
					usr.color_gloves=input(usr,"","",usr.color_gloves) as color
					ASSERT(usr)
					usr.wearingclothes["gloves"]=1
				if(I)
					I.icon+="[usr.color_gloves]"
					usr.overlays+=I
					if(usr.wearingclothes["gloves"]==1) usr.overlays+=I
					else usr.overlays-=I
					del(I)
				usr<<"You [usr.wearingclothes["gloves"]==1?"wear":"remove"] the [src.name]."
				usr.colorizing=0

	HeadBand
		name = "Headband"
		NV="Wear"
		icon = 'headband.dmi'
		worn = 0
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["headband"]==1)
				usr.colorizing=1
				var/icon/I=new('headband.dmi')
				if(usr.wearingclothes["headband"]==1)
					usr.wearingclothes["headband"]=0
					usr.overlays -= 'headband.dmi'
				else
					usr.color_headband=input(usr,"","",usr.color_headband) as color
					ASSERT(usr)
					usr.wearingclothes["headband"]=1
				if(I)
					I.icon+="[usr.color_headband]"
					if(usr.wearingclothes["headband"]==1) usr.overlays+=I
					else usr.overlays-=I
					del(I)
				usr<<"You [usr.wearingclothes["headband"]==1?"wear":"remove"] the [src.name]."
				usr.colorizing=0

	Pants
		name = "Pants"
		icon = 'BleachPants.dmi'
		worn = 0
		NV="Wear"
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["pants"]==1)
				if(usr.wearingclothes["pants"]!=0)
					var/icon/I
					if(usr.wearingclothes["pants"]==1)
						usr.overlays -= 'BleachPants.dmi'
						I=new('BleachPants.dmi')
					if(usr.wearingclothes["pants"]==2)
						usr.overlays -= 'Pants.dmi'
						I=new('Pants.dmi')
					if(I)
						I.icon += "[usr.color_pants]"
						usr.overlays-=I
						del(I)
					usr<<"You remove the [src.name]."
					usr.wearingclothes["pants"]=0
				else
					usr.colorizing=1
					var
						icon/I
						pick=0
					switch(alert("Which style?","Pants","Regular","Cancel","Baggy"))
						if("Regular") pick=1
						if("Cancel")
							usr.colorizing=0
							return
						if("Baggy") pick=2
					usr.color_pants=input(usr,"","",usr.color_pants) as color
					ASSERT(usr)
					if(pick==1)
						usr.wearingclothes["pants"]=1
						I=new('BleachPants.dmi')
					if(pick==2)
						usr.wearingclothes["pants"]=2
						I=new('Pants.dmi')
					if(I)
						I.icon+="[usr.color_pants]"
						usr.overlays+=I
						del(I)
					usr.colorizing=0
					usr<<"You wear the [src.name]."

	Shoes
		name = "Shoes"
		icon = 'Bleachshoes.dmi'
		worn = 0
		NV="Wear"
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["shoes"]==1)
				usr.colorizing=1
				var/icon/I=new('Bleachshoes.dmi')
				if(usr.wearingclothes["shoes"]==1)
					usr.wearingclothes["shoes"]=0
					usr.overlays -= 'Bleachshoes.dmi'
				else
					usr.wearingclothes["shoes"]=1
					usr.color_shoes=input(usr,"","",usr.color_shoes) as color
					ASSERT(usr)
				if(I)
					I.icon+="[usr.color_shoes]"
					if(usr.wearingclothes["shoes"]==1) usr.overlays+=I
					else usr.overlays-=I
					del(I)
				usr<<"You [usr.wearingclothes["shoes"]==1?"wear":"remove"] the [src.name]."
				usr.colorizing=0

	Cape
		name = "Cape"
		icon = 'Cape.dmi'
		worn = 0
		NV="Wear"
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["cape"]==1)
				usr.colorizing=1
				var/icon/I=new('Cape.dmi')
				if(usr.wearingclothes["cape"]==1)
					usr.wearingclothes["cape"]=0
					usr.overlays -= 'Cape.dmi'
				else
					usr.color_cape=input(usr,"","",usr.color_cape) as color
					ASSERT(usr)
					usr.wearingclothes["cape"]=1
				if(I)
					I.icon+="[usr.color_cape]"
					if(usr.wearingclothes["cape"]==1) usr.overlays+=I
					else usr.overlays-=I
					del(I)
				usr<<"You [usr.wearingclothes["cape"]==1?"wear":"remove"] the [src.name]."
				usr.colorizing=0

	Sheath
		name = "Sheath"
		icon = 'toush.dmi'
		worn = 0
		NV="Wear"
		Click()
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["sheath"]==1)
				usr.fong=0
				usr.back=0
				usr.side=0
				if(usr.wearingclothes["sheath"]!=0)
					usr.overlays -= 'toush.dmi'
					usr.overlays -= 'reg.dmi'
					usr.overlays -= 'fong.dmi'
					usr.overlays -= 'toushL.dmi'
					usr.overlays -= 'regL.dmi'
					usr.overlays -= 'fongL.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["sheath"]=0
				else
					switch(input("How would you like to wear the sheath?") in list ("Back","Side","Assassin"))
						if("Back")
							usr.back=1
							usr.overlays+='toush.dmi'
							if(usr.ukitake||usr.shunsui) usr.overlays+='toushL.dmi'
							usr << "You wear the [src.name]."
							usr.wearingclothes["sheath"]=1
						if("Side")
							usr.side=1
							usr.overlays+='reg.dmi'
							if(usr.ukitake||usr.shunsui) usr.overlays+='regL.dmi'
							usr << "You wear the [src.name]."
							usr.wearingclothes["sheath"]=2
						if("Assassin")
							usr.fong=1
							usr.overlays+='fong.dmi'
							if(usr.ukitake||usr.shunsui) usr.overlays+='fongL.dmi'
							usr << "You wear the [src.name]."
							usr.wearingclothes["sheath"]=3

obj/accessory
	HellButterfly
		icon='hellbutterfly.dmi'
		NV = "Hell"
		name="Hell Butterfly"
		Click()
			if(usr.talkdelay||usr.reportafk||usr.popuphell) return
			if(!chat)
				usr<<"The world is muted."
				return
			if(usr.muted)
				usr<<"You are muted!"
				return
			if(usr.hasclothes["hellbutterfly"]==0)
				usr<<"You don't have a hell butterfly."
				return
			usr.popuphell=1
			var/list/hbpeople=list()
			for(var/mob/M in players)
				if(M.realplayer&&M!=usr&&M.ISshinigami&&!M.representative) hbpeople.Add(M)
			var/mob/M=input("What do you wish to tell a shinigami?","Hell Butterfly Message") in hbpeople + list("(Cancel)")
			if(!M) return
			if(M=="(Cancel)")
				usr.popuphell=0
				return
			var/MSG=input(usr,"What do you wish to say?","Hell Butterfly Message","(Cancel)") as text
			if(MSG=="(Cancel)")
				usr.popuphell=0
				return
			if(!M)
				usr.popuphell=0
				return
			if(!length(MSG))
				usr.popuphell=0
				return
			if(length(MSG)>=300) MSG=copytext(MSG,1,295) +"....."
			usr.talkdelay=1
			spawn(25) if(usr) usr.talkdelay=0
			var/obj/butterfly/B = new()
			B.loc=usr.loc
			B.owner=usr
			walk_away(B,usr)
			spawn(10) if(B&&usr&&M)
				var/tx=M.x
				var/ty=M.y
				switch(rand(1,2))
					if(1) tx+=rand(1,7)
					if(2) tx-=rand(1,7)
				switch(rand(1,2))
					if(1) ty+=rand(1,7)
					if(2) ty-=rand(1,7)
				if(tx<=0&&M.x<10) tx=1
				if(tx<=0&&M.x>190) tx=199
				if(tx<=0&&M.y<10) ty=1
				if(tx<=0&&M.y>190) ty=199
				B.loc=locate(tx,ty,M.z)
				walk_to(B,M)
				spawn(10) if(B&&usr&&M)
					M<<output("<font face=verdana><B><font color=#b22222>(Hell Butterfly) [usr]: <font color=#dc143c>[removeBreaks(html_encode(MSG))]", "OutputPane.battleoutput")
			usr.popuphell=0

obj
	butterfly
		icon='hellbutterfly.dmi'
		name="Hell Butterfly"
		invisibility=1
		density=0
		New()
			..()
			spawn(25) del(src)

	Sanrei_Glove
		icon='sanrei.dmi'
		worn=0
		NV = "Glove"
		Click()
			if(usr.IShollow) return
			if(usr.hasclothes["sanrei"]==1)
				if(usr.wearingclothes["sanrei"]==1)
					if(!usr.bowwield)
						if(usr.sanreiM>=100&&usr.certify2)
							usr.wearingclothes["sanrei"]=0
							usr.finalform=1
							usr.hasusedsanrei+=1
							usr.overlays -= 'sanrei.dmi'
							view(usr)<<"[usr] removes the Sanrei glove and experiences a massive increase."
							usr.reiryoku+=rand(500,1000)
						else usr<<"You cannot remove the glove until you master it and recieve certify two!"
					else usr<<"Not while wielding your current bow."
				else
					if(!usr.finalform&&usr.arrowM>=100&&!usr.finalbow)
						usr.wearingclothes["sanrei"]=1
						usr.overlays+='sanrei.dmi'
						usr << "You wear the [src.name]."
					else usr<<"Cannot do this yet."

	ShinigamiSuit
		name = "Shinigami Suit"
		icon = 'shinigamisuit.dmi'
		worn = 0
		NV = "SS"
		Click()
			if(usr.gigai)
				usr<<"Cannot tap into your soul's clothing inside your Gigai."
				return
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["shinigami"]==1)
				if(usr.wearingclothes["shinigami1"]==1||usr.wearingclothes["komamura"]==1||usr.wearingclothes["shinigami3"]==1||usr.wearingclothes["shinigami4"]==1)
					usr.overlays -= 'shinigamisuit.dmi'
					usr.overlays -= 'shinigamisuit.dmi'
					usr.overlays -= 'shinigamisuit1.dmi'
					usr.overlays -= 'shinigamisuit1.dmi'
					usr.overlays -= 'shinigamisuitfem.dmi'
					usr.overlays -= 'shinigamisuitfem2.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["shinigami"]=0
				else
					switch(input("Which Variation?.","Shinigami Clothing") in list ("Variation One","Variation Two","Female Variation One","Female Variation Two"))
						if("Variation One")
							usr.overlays+='shinigamisuit.dmi'
							usr.wearingclothes["shinigami"]=1
						if("Variation Two")
							usr.overlays+='shinigamisuit1.dmi'
							usr.wearingclothes["shinigami"]=2
						if("Female Variation One")
							usr.overlays+='shinigamisuitfem.dmi'
							usr.wearingclothes["shinigami"]=3
						if("Female Variation Two")
							usr.overlays+='shinigamisuitfem2.dmi'
							usr.wearingclothes["shinigami"]=4
					usr << "You wear the [src.name]."

	CaptainSuit
		name = "Captain Suit"
		icon = 'captainsuit.dmi'
		worn = 0
		NV = "CS"
		Click()
			if(usr.gigai)
				usr<<"Cannot tap into your soul's clothing inside your Gigai."
				return
			if(usr.inbankai)
				usr<<"Cannot edit this in bankai."
				return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["cap"]==1)
				if(usr.wearingclothes["cap"]==1)
					usr.overlays -= 'captainsuit.dmi'
					usr.overlays -= 'captainsuit2.dmi'
					usr.overlays -= 'captainsuit3.dmi'
					usr.overlays -= 'CaptainSuit Sleeved.dmi'
					usr.overlays -= 'CaptainSuit Sleeved.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["cap"]=0
				else
					switch(input("Which Variation?.","Captain Clothing") in list ("No Sleeves","Sleeved","Ragged","Slim"))
						if("No Sleeves")
							usr.overlays+='captainsuit.dmi'
							usr.wearingclothes["cap"]=1
						if("Sleeved")
							usr.overlays+='CaptainSuit Sleeved.dmi'
							usr.wearingclothes["cap"]=2
						if("Ragged")
							usr.overlays+='captainsuit3.dmi'
							usr.wearingclothes["cap"]=3
						if("Slim")
							usr.overlays+='captainsuit2.dmi'
							usr.wearingclothes["cap"]=4
					usr << "You wear the [src.name]."

	QuincySuit
		name = "Quincy Suit"
		icon = 'quincysuit.dmi'
		NV="QS"
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["quincy"]==1)
				if(usr.wearingclothes["quincy"]!=0)
					usr.overlays -= 'quincysuit.dmi'
					usr.overlays -= 'quincysuit2.dmi'
					usr.overlays-='quincysuit2fem.dmi'
					usr.overlays-='quincysuitfem.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["quincy"]=0
				else
					usr << "You wear the [src.name]."
					switch(input("Which Variation?.","Quincy Clothing") in list ("Dark","Light"))
						if("Dark")
							if(usr.gender!="female")
								usr.overlays+='quincysuit.dmi'
								usr.wearingclothes["quincy"]=1
							if(usr.gender=="female")
								usr.overlays+='quincysuitfem.dmi'
								usr.wearingclothes["quincy"]=2
						if("Light")
							if(usr.gender!="female")
								usr.overlays+='quincysuit2.dmi'
								usr.wearingclothes["quincy"]=3
							if(usr.gender=="female")
								usr.overlays+='quincysuit2fem.dmi'
								usr.wearingclothes["quincy"]=4

	SantaHat
		name = "Santa Hat"
		icon = 'santahat.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.colorizing)return
			if(usr.hasclothes["santa"]==1)
				if(usr.wearingclothes["santa"]==1)
					usr.wearingclothes["santa"]=0
					usr.overlays -= 'santahat.dmi'
					var/icon/I = new('santahat.dmi')
					I.icon += "[usr.color_santa]"
					usr.overlays-=I
					del(I)
				else
					usr.colorizing=1
					var/canwear=0
					if(text2num(time2text(world.timeofday,"MM")) == 12||text2num(time2text(world.timeofday,"MM")) == 01)canwear=1
					if(canwear)
						var/color = input(usr) as color
						ASSERT(usr)
						usr.wearingclothes["santa"]=1
						var/icon/I=new('santahat.dmi')
						I.icon += "[color]"
						usr.overlays += I
						usr.color_santa = color
						del(I)
					else usr<<"This is a seasonal hat only able to be worn in the months of december and january."
					usr.colorizing=0

	EspadaSuit
		name = "Espada Suit"
		icon = 'espadasuit.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["espada"]==1)
				if(usr.wearingclothes["espada"]!=0)
					usr.overlays-='espadasuit.dmi'
					usr.overlays-='espadasuit2.dmi'
					usr.overlays-='espadafem1.dmi'
					usr.wearingclothes["espada"]=0
					usr << "You remove the [src.name]."
				else
					usr << "You wear the [src.name]."
					switch(input("Which Variation?.","Espada Clothing") in list ("Open","Closed","Female"))
						if("Closed")
							usr.overlays+='espadasuit.dmi'
							usr.wearingclothes["espada"]=1
						if("Open")
							usr.overlays+='espadasuit2.dmi'
							usr.wearingclothes["espada"]=2
						if("Female")
							usr.overlays+='espadafem1.dmi'
							usr.wearingclothes["espada"]=3

	NinjaSuit
		name = "Ninja Suit"
		icon = 'uniform1.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["ninja"]==1)
				if(usr.wearingclothes["ninja"]!=0)
					usr.overlays -= 'uniform1.dmi'
					usr.overlays -= 'uniform2.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["ninja"]=0
				else
					usr << "You wear the [src.name]."
					switch(input("Which Variation?.","Clothing") in list ("Variation One","Variation Two"))
						if("Variation One")
							usr.overlays+='uniform1.dmi'
							usr.wearingclothes["ninja"]=1
						if("Variation Two")
							usr.overlays+='uniform2.dmi'
							usr.wearingclothes["ninja"]=2

	ArmBand
		name = "Lieutenant Arm Band"
		icon = 'armband.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["armband"]==1)
				if(usr.wearingclothes["armband"]==1)
					usr.overlays -= 'armband.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["armband"]=0
				else
					usr << "You wear the [src.name]."
					usr.overlays+='armband.dmi'
					usr.wearingclothes["armband"]=1

	LabCoat
		name = "Lab Coat"
		icon = 'labcoat.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["labcoat"]==1)
				if(usr.wearingclothes["labcoat"]==1)
					usr.overlays -= 'labcoat.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["labcoat"]=0
				else
					usr << "You wear the [src.name]."
					usr.overlays+='labcoat.dmi'
					usr.wearingclothes["labcoat"]=1

	Traineesuit
		name = "Training Suit"
		icon = 'R trainer.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["trainee"]==1)
				if(usr.wearingclothes["trainee"]!=0)
					usr.overlays -= 'R trainer.dmi'
					usr.overlays -= 'B trainer.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["trainee"]=0
				else
					usr << "You wear the [src.name]."
					if(usr.gender=="female")
						usr.overlays+='R trainer.dmi'
						usr.wearingclothes["trainee"]=1
					else
						usr.overlays+='B trainer.dmi'
						usr.wearingclothes["trainee"]=2

	Suit
		name = "Suit"
		icon = 'Suit.dmi'
		worn = 0
		Click()
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
				return
			if(usr.hasclothes["suit"]==1)
				if(usr.wearingclothes["suit"]==1)
					usr.overlays -= 'Suit.dmi'
					usr << "You remove the [src.name]."
					usr.wearingclothes["suit"]=0
				else
					usr << "You wear the [src.name]."
					usr.overlays+='Suit.dmi'
					usr.wearingclothes["suit"]=1

	Zanpakutou
		name = "Zanpakutou"
		icon = 'Zanpaktou.dmi'
		worn = 0
		NV = "Zanp"
		Click()
			if(usr.gigai)
				usr<<"Cannot tap into your soul's sword inside your Gigai."
				return
			if(usr.hasclothes["zanpakutou"]==1)
				if(usr.reiatsutraining)
					usr<<"Not while reiatsu training."
					return
				if(!usr.inbankai&&!usr.inshikai&&!usr.inscatter&&!usr.resting&&!usr.goingshikai&&!usr.inshunkou)
					if(usr.wieldingsword)
						usr.wieldingsword=0
						usr.icon_state=""
						if(usr.isarrancar&&usr.arrancartype=="destructive"&&!usr.hougpower)
							usr.strength-=round((usr.Mstrength*1.3)-usr.Mstrength)
							usr.defense-=round((usr.Mdefense*1.3)-usr.Mdefense)
						if(usr.strength<usr.Mstrength&&!usr.hougpower) usr.strength=usr.Mstrength
						usr.overlays -= 'Z_Kenpachi.dmi'
						usr.overlays -= 'Z_Kenpachi.dmi'
						usr.overlays -= 'Zanpaktou.dmi'
						usr.overlays-=/obj/Z_ZangetsuSheath
						usr.overlays-=/obj/Z_ZangetsuSheath
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays -= 'Zanpaktou.dmi'
						usr.overlays -= 'Z_Wabasuke.dmi'
						usr.overlays -= /obj/Z_Zabimaru
						usr.overlays-=/obj/Bankai/Toushiback
						usr.overlays-='Z_Tobiume.dmi'
						usr.overlays-=/obj/Bankai/Toushiback
						usr.underlays=list()
						usr.overlays-='Z_Tobiume.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr << "You sheath the [usr.swordname]."
					else
						usr.wieldingsword=1
						if(usr.isarrancar&&usr.arrancartype=="destructive"&&!usr.hougpower)
							usr.strength+=round((usr.Mstrength*1.3)-usr.Mstrength)
							usr.defense+=round((usr.Mdefense*1.3)-usr.Mdefense)
						usr.overlays -= 'Zanpaktou.dmi'
						usr.overlays -= 'Zanpaktou.dmi'
						usr.overlays -= 'Z_Kenpachi.dmi'
						usr.overlays-=/obj/Z_ZangetsuSheath
						usr.overlays-=/obj/Z_ZangetsuSheath
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays -= 'Z_Kenpachi.dmi'
						if(!usr.kenpachi)
							usr.overlays+='Zanpaktou.dmi'
							if(usr.ukitake||usr.shunsui) usr.overlays+='ZanpaktouL.dmi'
						else usr.overlays+='Z_Kenpachi.dmi'
						usr << "You unsheath the [usr.swordname]."
						if(usr.inscatter)
							for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
							for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
							usr.inscatter=0
							usr.inbankai=0
							usr.usingsenkei=0
							usr.playback=0
							usr.inkageyoshi=0
							usr.shikaicool=1
							spawn(50) if(usr) usr.shikaicool=0
				else usr<<"Not now."

	Staff
		name = "Cane"
		icon = 'kanonjicane.dmi'
		worn = 0
		Click()
			if(usr.hasclothes["kanonjicane"]==0) return
			if(usr.hougpower) return
			if(usr.reiatsutraining)
				usr<<"Not while reiatsu training."
				return
			if(usr.hasclothes["kanonjicane"]==1)
				if(usr.wearingclothes["jintabat"]==1||usr.wearingclothes["soccerball"]==1||usr.wearingclothes["ururugun"]==1||usr.wearingclothes["fightinggloves"]==1||usr.wearingclothes["kendo"]==1)
					usr<<"Not while wielding something else."
					return
				if(!usr.resting)
					if(usr.wearingclothes["kanonjicane"]==1)
						usr.attackspeed=11
						usr.wieldingsword=0
						usr.wearingclothes["kanonjicane"]=0
						usr.icon_state=""
						usr.overlays-='kanonjicane.dmi'
						usr << "You unequip the [src.name]."
						if(!usr.inshikai&&usr.reiatsu>usr.Mreiatsu)usr.reiatsu=usr.Mreiatsu
						if(!usr.inshikai&&usr.strength>usr.Mstrength)usr.strength=usr.Mstrength
					else
						usr.attackspeed=8
						usr.wieldingsword=1
						usr.wearingclothes["kanonjicane"]=1
						usr.overlays += 'kanonjicane.dmi'
						usr << "You equip the [src.name]."
						if(!usr.inshikai)
							var/increase=usr.Mstrength*1.05
							usr.strmult=1.05
							if(usr.power==1)
								increase=usr.Mstrength*1.1
								usr.strmult=1.1
							if(usr.power==2)
								increase=usr.Mstrength*1.2
								usr.strmult=1.2
							if(usr.power==3)
								increase=usr.Mstrength*1.3
								usr.strmult=1.3
							usr.strength=round(increase)
							if(usr.ability==0)
								usr.reiryokuupgrade=usr.Mreiryoku*1.05-usr.Mreiryoku
								usr.rei2mult=1.05
							if(usr.ability==1)
								usr.reiryokuupgrade=usr.Mreiryoku*1.1-usr.Mreiryoku
								usr.rei2mult=1.1
							if(usr.ability==2)
								usr.reiryokuupgrade=usr.Mreiryoku*1.2-usr.Mreiryoku
								usr.rei2mult=1.2
							if(usr.ability==3)
								usr.reiryokuupgrade=usr.Mreiryoku*1.3-usr.Mreiryoku
								usr.rei2mult=1.3
				else usr<<"Not now."

	Kendo_Sword
		name = "Kendo Sword"
		icon = 'kendosword.dmi'
		worn = 0
		Click()
			if(usr.hasclothes["kendo"]==0) return
			if(usr.hougpower) return
			if(usr.reiatsutraining)
				usr<<"Not while reiatsu training."
				return
			if(usr.hasclothes["kendo"]==1)
				if(usr.wearingclothes["jintabat"]==1||usr.wearingclothes["soccerball"]==1||usr.wearingclothes["ururugun"]==1||usr.wearingclothes["fightinggloves"]==1||usr.wearingclothes["kanonjicane"]==1)
					usr<<"Not while wielding something else."
					return
				if(!usr.resting)
					if(usr.wearingclothes["kendo"]==1)
						usr.attackspeed=11
						usr.wieldingsword=0
						usr.wearingclothes["kendo"]=0
						usr.icon_state=""
						usr.overlays-='kendosword.dmi'
						usr << "You unequip the [src.name]."
						if(!usr.inshikai&&usr.reiatsu>usr.Mreiatsu)usr.reiatsu=usr.Mreiatsu
						if(!usr.inshikai&&usr.strength>usr.Mstrength)usr.strength=usr.Mstrength
					else
						usr.attackspeed=8
						usr.wieldingsword=1
						usr.wearingclothes["kendo"]=1
						usr.icon_state="Sword Stance"
						usr.overlays += 'kendosword.dmi'
						usr << "You equip the [src.name]."
						if(!usr.inshikai)
							var/increase=usr.Mstrength*1.05
							usr.strmult=1.05
							if(usr.power==1)
								increase=usr.Mstrength*1.1
								usr.strmult=1.1
							if(usr.power==2)
								increase=usr.Mstrength*1.2
								usr.strmult=1.2
							if(usr.power==3)
								increase=usr.Mstrength*1.3
								usr.strmult=1.3
							usr.strength=round(increase)
							if(usr.ability==0)
								usr.reiatsu=usr.Mreiatsu*1.05
								usr.reimult=1.05
							if(usr.ability==1)
								usr.reiatsu=usr.Mreiatsu*1.1
								usr.reimult=1.1
							if(usr.ability==2)
								usr.reiatsu=usr.Mreiatsu*1.2
								usr.reimult=1.2
							if(usr.ability==3)
								usr.reiatsu=usr.Mreiatsu*1.3
								usr.reimult=1.3
				else usr<<"Not now."

	Fighting_Gloves
		name = "Fighting Gloves"
		icon = 'boxinggloves.dmi'
		worn = 0
		Click()
			if(usr.hasclothes["fightinggloves"]==0) return
			if(usr.hougpower) return
			if(usr.reiatsutraining)
				usr<<"Not while reiatsu training."
				return
			if(usr.hasclothes["fightinggloves"]==1)
				if(usr.wearingclothes["jintabat"]==1||usr.wearingclothes["soccerball"]==1||usr.wearingclothes["ururugun"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wearingclothes["kendo"]==1)
					usr<<"Not while wielding something else."
					return
				if(!usr.resting)
					if(usr.wearingclothes["fightinggloves"]==1)
						usr.attackspeed=11
						usr.wearingclothes["fightinggloves"]=0
						usr.icon_state=""
						usr.overlays-='boxinggloves.dmi'
						usr << "You unequip the [src.name]."
						if(!usr.inshikai&&usr.strength>usr.Mstrength)usr.strength=usr.Mstrength
						if(!usr.inshikai&&usr.defense>usr.Mdefense)usr.defense=usr.Mdefense
					else
						usr.wearingclothes["fightinggloves"]=1
						usr.overlays += 'boxinggloves.dmi'
						usr << "You equip the [src.name]."
						if(!usr.inshikai)
							var/increase=usr.Mstrength*1.05
							usr.strmult=1.05
							if(usr.power==1)
								increase=usr.Mstrength*1.1
								usr.strmult=1.1
							if(usr.power==2)
								increase=usr.Mstrength*1.2
								usr.strmult=1.2
							if(usr.power==3)
								increase=usr.Mstrength*1.3
								usr.strmult=1.3
							usr.strength=round(increase)
							var/increase2=usr.Mdefense*1.05
							usr.defmult=1.05
							if(usr.speed==1)
								increase2=usr.Mdefense*1.1
								usr.defmult=1.1
							if(usr.speed==2)
								increase2=usr.Mdefense*1.2
								usr.defmult=1.2
							if(usr.speed==3)
								increase2=usr.Mdefense*1.3
								usr.defmult=1.3
							usr.defense=round(increase2)
							usr.attackspeed=8
							if(usr.speed==1) usr.attackspeed=7
							if(usr.speed==2) usr.attackspeed=6
							if(usr.speed==3) usr.attackspeed=5
				else usr<<"Not now."

	Slugger
		name = "Slugger Bat"
		icon = 'jintabat.dmi'
		worn = 0
		Click()
			if(usr.hasclothes["jintabat"]==0) return
			if(usr.hougpower) return
			if(usr.reiatsutraining)
				usr<<"Not while reiatsu training."
				return
			if(usr.wearingclothes["soccerball"]==1||usr.wearingclothes["ururugun"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wearingclothes["fightinggloves"]==1||usr.wearingclothes["kendo"]==1)
				usr<<"Not while wielding something else."
				return
			if(!usr.resting)
				if(usr.wearingclothes["jintabat"]==1)
					usr.attackspeed=11
					usr.wieldingsword=0
					usr.wearingclothes["jintabat"]=0
					usr.icon_state=""
					usr.overlays-='jintabat.dmi'
					usr << "You unequip the [src.name]."
					if(!usr.inshikai&&usr.strength>usr.Mstrength)usr.strength=usr.Mstrength
				else
					usr.attackspeed=8
					usr.wieldingsword=1
					usr.wearingclothes["jintabat"]=1
					if(!usr.inshikai)
						var/increase=usr.Mstrength*1.3
						usr.strmult=1.3
						if(usr.power==1)
							increase=usr.Mstrength*1.4
							usr.strmult=1.4
						if(usr.power==2)
							increase=usr.Mstrength*1.5
							usr.strmult=1.5
						if(usr.power==3)
							increase=usr.Mstrength*1.6
							usr.strmult=1.6
						usr.strength=round(increase)
					usr.overlays += 'jintabat.dmi'
					usr << "You equip the [src.name]."
			else usr<<"Not now."

	SoccerBall
		name = "Soccer Ball"
		icon = 'soccerball.dmi'
		worn = 0
		Click()
			if(usr.hougpower) return
			if(usr.hasclothes["soccerball"]==0||usr.soccerfiring||usr.reiatsutraining) return
			if(usr.wearingclothes["ururugun"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wearingclothes["fightinggloves"]==1||usr.wearingclothes["kendo"]==1||usr.wearingclothes["jintabat"]==1)
				usr<<"Not while wielding something else."
				return
			if(!usr.resting)
				if(usr.wearingclothes["soccerball"]==1)
					usr.attackspeed=11
					usr.icon_state=""
					usr.wearingclothes["soccerball"]=0
					usr.overlays-='soccerball.dmi'
					for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
					usr << "You unequip the [src.name]."
				else
					usr.attackspeed=8
					usr.wearingclothes["soccerball"]=1
					usr.overlays += 'soccerball.dmi'
					usr << "You equip the [src.name]."
			else usr<<"Not now."

	RocketLauncher
		name = "Rocket Launcher"
		icon = 'ururugun.dmi'
		worn = 0
		Click()
			if(usr.hougpower) return
			if(usr.hasclothes["ururugun"]==0) return
			if(usr.reiatsutraining) return
			if(usr.wearingclothes["soccerball"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wearingclothes["fightinggloves"]==1||usr.wearingclothes["kendo"]==1||usr.wearingclothes["jintabat"]==1)
				usr<<"Not while wielding something else."
				return
			if(!usr.resting)
				if(usr.wearingclothes["ururugun"]==1)
					usr.attackspeed=11
					usr.icon_state=""
					usr.wearingclothes["ururugun"]=0
					if(!usr.inshikai&&usr.reiatsu>usr.Mreiatsu)usr.reiatsu=usr.Mreiatsu
					usr.reiryokuupgrade=0
					usr.overlays-='ururugun.dmi'
					usr << "You unequip the [src.name]."
				else
					usr.attackspeed=8
					if(!usr.inshikai)
						var/increase=usr.Mreiatsu*1.1
						usr.reimult=1.1
						if(usr.ability==1)
							increase=usr.Mreiatsu*1.2
							usr.reimult=1.2
						if(usr.ability==2)
							increase=usr.Mreiatsu*1.3
							usr.reimult=1.3
						if(usr.ability==3)
							increase=usr.Mreiatsu*1.4
							usr.reimult=1.4
						usr.reiatsu=round(increase)
						var/increase2=usr.Mdefense*1.1
						usr.defmult=1.1
						if(usr.speed==1)
							increase=usr.Mdefense*1.2
							usr.defmult=1.2
						if(usr.speed==2)
							increase=usr.Mdefense*1.3
							usr.defmult=1.3
						if(usr.speed==3)
							increase=usr.Mdefense*1.4
							usr.defmult=1.4
						usr.defense=round(increase2)
					usr.wearingclothes["ururugun"]=1
					usr.overlays += 'ururugun.dmi'
					usr << "You equip the [src.name]."
			else usr<<"Not now."

	CellPhone
		name = "Cell Phone"
		icon = 'cell.dmi'
		icon_state="on"
		worn=0
		Click()
			if(usr.hasclothes["cellphone"]==0) return
			switch(input(usr,"Which Cell phone action?","Cell Phone") in list ("Call","Answer","Turn On","Turn Off","Hang Up","Your Number","Edit Notes","View Notes"))
				if("Call")
					if(usr.usingcellphone)
						var/number = input("Type the phone number of someone you wish to call.") as num
						if(number==0)
							usr<<"Zero is not a phone number."
							return
						usr<<"You have initiated the call...(If you don't connect instantly then that number doesn't exist in this world, meaning they're offline or you typed the wrong number)"
						for(var/mob/M in players)
							if(M.realplayer&&number==M.phonenumber&&M.realworld)
								if(M.hasclothes["cellphone"]==0)
									usr<<"You don't get a signal."
									return
								if(!M.onphonewith)
									M.ringwho=usr
									usr.calling=M
									M<<"Your phone rings. Answer it by clicking it."
									usr<<"You have made a connection."
								else
									usr<<"Busy signal."
									usr.calling=null
									return
					else usr<<"Turn your phone on to do so."
				if("Answer")
					usr<<"If nothing happens after this message there's no response."
					for(var/mob/M in players)
						if(usr.ringwho==M&&M.calling==usr)
							usr.onphonewith=M
							M.onphonewith=usr
							usr.calling=null
							M.calling=null
							usr.ringwho=null
							M.ringwho=null
							usr<<"You are now connected to [M.name]."
							M<<"You are now connected to [usr.name]."
				if("Turn On")
					usr.usingcellphone=1
					usr<<"~Phone turning on jingle~"
				if("Turn Off")
					usr.usingcellphone=0
					usr<<"~Phone turning off jingle~"
					usr.onphonewith=null
					for(var/mob/M in players) if(M.onphonewith==usr)
						M.onphonewith=null
						M<<"Call ended."
				if("Hang Up")
					usr.onphonewith=null
					usr<<"Call ended."
					for(var/mob/M in players) if(M.onphonewith==usr)
						M.onphonewith=null
						M<<"Call ended."
				if("Your Number") usr<<"[usr.phonenumber]"
				if("View Notes")
					if(usr.notes)
						if(!usr.viewingnotes)
							usr << browse(usr.notes,"window=notes;titlebar=0;can_close=0;can_minimize=0;size=500x400")
							usr.viewingnotes=1
						else
							Unbrowse(usr)
							usr.viewingnotes=0
					else usr<<"You haven't input any notes."
				if("Edit Notes")
					if(usr.notes)
						var/msg = input("Here's where you edit your notes in your phone, you can store phone numbers and names, and such.","Notes",usr.notes) as message
						usr.notes=msg
					else
						var/helptext = {"
<html>
<STYLE>BODY {font-family: Verdana}</STYLE>
<body bgcolor=#000000 text=#f5f5f5>
<strong><center><h2>~Notes~</center></h2></strong><br>
<hr><center>
<br><center><u>~Start your notes where it says text, when you want to start a new line, copy and paste br center, br is HTML that makes lines return, center centers them. hr is a divider line.~</u>
<br><center>text.
<hr><center>
</body>
</html>
"}
						var/msg = input("Here's where you edit your notes in your phone, you can store phone numbers and names, and such.","Notes",helptext) as message
						usr.notes=msg
		verb/Get()
			set src in oview(1)
			set category=null
			if(usr.hasclothes["cellphone"]==0)
				if(usr.ISsado||usr.ISinoue||usr.ISquincy||usr.representative||usr.ISweaponist)
					usr.hasclothes["cellphone"]=1
					usr.phonenumber=rand(100000,999999)
					del(src)
				else usr<<"This is for the Human race, (When Sado/Inoue/Quincy/Kidouless/Weaponist you can get one.)"
			else usr<<"You already have one."

	EyePatch
		name = "Eye Patch"
		icon = 'eyepatch.dmi'
		worn = 0
		NV = "Patch"
		Click()
			if(!usr.kenpachi) return
			if(usr.hougpower) return
			if(usr.wearingclothes["eyepatch"]==1)
				if(usr.momentum>=70&&usr.hasBankai)
					if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.bankaicool) return
					if(!usr.wieldingsword)
						usr<<"You must unsheath your Zanpakutou."
						return
					if(usr.resting)
						usr<<"Not while resting."
						return
					if(usr.shikaicool||usr.animating)
						usr<<"You cannot use this just yet. Wait."
						return
					if(usr.doing) return
					if(usr.reiryoku<=100)
						usr<<"Not enough reiryoku."
						return
					if(!usr.inbankai)
						usr.wearingclothes["eyepatch"]=0
						usr.bankaiM=100
						usr.overlays -= 'eyepatch.dmi'
						usr.overlays -= 'eyepatch.dmi'
						usr.overlays -= 'eyepatch.dmi'
						usr.overlays -= 'eyepatch.dmi'
						usr << "You remove the [src.name]."
						for(var/mob/M in view(usr)) if(M.realplayer&&M in players&&usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr]'s Reiatsu flows out unimaginably!", "OutputPane.battleoutput")
						spawn() for(var/mob/M in oview(3,usr)) if(M!=usr&&!M.insurvival&&!M.insantaevent&&M.realplayer&&M in players)
							if(M&&usr&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
								usr<<"Your reiatsu stuns [M]."
								M<<"You are stunned by [usr]'s reiatsu."
								M.Move_Delay=6.5
								spawn(200) if(M&&usr)
									M.Move_Delay=2
									usr<<"[M]'s stun has worn off."
						if(usr)
							if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
							if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
							if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
							if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
							if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
							usr.reiryokuupgrade=0
							usr.inshikai=0
							usr.Move_Delay=2
							usr.underlays-='kenpachiaura.dmi'
							usr.underlays-='kenpachiaura.dmi'
							usr.underlays-='kenpachiaura.dmi'
							usr.inbankai=1
							var/obj/kenpachi/AuraBottomMiddle/K = new()
							usr.underlays+=K
							del(K)
							if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
								if(usr.intournament) usr.tournamentstam=1
								usr.stam+=rand((usr.ability==3?3000:usr.ability==2?2000:usr.ability==1?1000:usr.ability==0?500:500),(usr.ability==3?4000:usr.ability==2?3000:usr.ability==1?2000:usr.ability==0?1000:1000))
							if(usr.representative)
								usr.strength+=round((usr.Mstrength*(usr.power==3?1.65:usr.power==2?1.55:usr.power==1?1.45:usr.power==0?1.35:1.35))-usr.Mstrength)
								usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1))-usr.Mreiatsu)
							else
								usr.strength+=round((usr.Mstrength*(usr.power==3?1.75:usr.power==2?1.65:usr.power==1?1.55:usr.power==0?1.45:1.45))-usr.Mstrength)
								usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:usr.ability==0?1.2:1.2))-usr.Mreiatsu)
							if(usr.squadnum=="8") usr.reiryokuupgrade+=((usr.Mreiryoku*(usr.ability==3?1.1:usr.ability==2?1.075:usr.ability==1?1.05:1.025))-usr.Mreiryoku)
							usr.attackspeed=(usr.speed==3?7:usr.speed==2?8:usr.speed==1?9:usr.speed==0?10:11)
							usr.reiryoku=usr.Mreiryoku
							usr.momentum=1
							if(usr.invaizard&&usr.vaiboosted)
								if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
								if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
								if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
								if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
							spawn while(usr&&usr.inbankai)
								if(usr.reiryoku<=41)
									if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
									if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
									if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
									if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
									if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
									usr.reiryokuupgrade=0
									if(usr.invaizard&&usr.vaiboosted)
										if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
										if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
										if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
										if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
									usr.inbankai=0
									usr.underlays=list()
									usr.Move_Delay=2
									usr.shikaicool=1
									spawn(300) if(usr) usr.shikaicool=0
									if(usr.hasBankai)
										usr.bankaicool=1
										spawn(3000) if(usr) usr.bankaicool=0
									usr<<"You have run out of reiatsu."
									break
								else
									if(usr.ability==0) usr.reiryoku-=rand(16,20)
									if(usr.ability==1) usr.reiryoku-=rand(12,16)
									if(usr.ability==2) usr.reiryoku-=rand(8,12)
									if(usr.ability==3) usr.reiryoku-=rand(4,8)
									usr<<"eyepatchobj"
									sleep(10)
			else
				usr.wearingclothes["eyepatch"]=1
				usr.overlays+='eyepatch.dmi'
				usr << "You wear the [src.name]."
				if(usr&&usr.inbankai)
					if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
					if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
					if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.reiryokuupgrade=0
					if(usr.invaizard&&usr.vaiboosted)
						if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
						if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
						if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
						if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
					usr.inshikai=0
					usr.inbankai=0
					usr.Move_Delay=2
					usr<<"You end your release."
					usr.underlays=list()
					usr.doing=1
					usr.shikaicool=1
					spawn(300) if(usr) usr.shikaicool=0
					if(usr.hasBankai)
						usr.bankaicool=1
						spawn(3000) if(usr) usr.bankaicool=0
					sleep(40)
					usr.doing=0

	Z_Zangetsu
		name = "Zangetsu"
		icon = 'Z_Zangetsu.dmi'
		pixel_x=-32
		pixel_y=-32
	Z_ZangetsuSheath
		name = "Zangetsu Sheath"
		icon = 'Z_ZangetsuSheath.dmi'
		layer=MOB_LAYER+1
		pixel_x=-32
		pixel_y=-32
	Z_Zabimaru
		name = "Zabimaru"
		icon = 'Z_Zabimaru.dmi'
		pixel_x=-32
		pixel_y=-32
	ZanpakutouZangetsu
		name = "Zanpakutou"
		icon = 'Z_ZangetsuSheath.dmi'
		worn = 0
		NV = "Zang"
		Click()
			if(usr.gigai)
				usr<<"Cannot tap into your soul's sword inside your Gigai."
				return
			if(usr.hasclothes["zanpakutouzangetsu"]==1)
				if(!usr.inbankai&&!usr.inshikai&&!usr.resting&&!usr.inshunkou&&!usr.doing&&!usr.shikaicool&&!usr.doing)
					if(usr.wieldingsword)
						usr.wieldingsword=0
						usr.icon_state=""
						usr.underlays=list()
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-=/obj/Z_Zangetsu
						if(!usr.hougpower)
							usr.attackspeed=11
							if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
							if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
							if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
							if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
							if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
							usr.reiryokuupgrade=0
							if(usr.invaizard&&usr.vaiboosted)
								if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
								if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
								if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
								if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
						usr << "You sheath the [usr.swordname]."
						usr.overlays+=/obj/Z_ZangetsuSheath
						usr.doing=1
						spawn(40) if(usr) usr.doing=0
					else
						usr.wieldingsword=1
						usr.overlays-=/obj/Z_ZangetsuSheath
						usr.overlays-=/obj/Z_ZangetsuSheath
						usr.overlays+=/obj/Z_Zangetsu
						if(!usr.hougpower)
							usr.strength+=round((usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:usr.power==0?1.3:1.3))-usr.Mstrength)
							usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1))-usr.Mreiatsu)
							if(!usr.canbuff)
								if(usr.squadnum=="10"&&usr.reiryoku<=usr.Mreiryoku)
									usr.reiryoku+=round(usr.Mreiryoku/5)
									usr.canbuff=1
								if(usr.squadnum=="13"&&usr.stam<=usr.Mstam)
									usr.stam+=round(usr.Mstam/6)
									usr.canbuff=1
								if(usr.squadnum=="9"&&usr.fatigue>0)
									usr.fatigue-=20
									usr.canbuff=1
									if(usr.fatigue<0) usr.fatigue=0
								spawn(600) if(usr) usr.canbuff=0
							if(usr.speed==1) usr.attackspeed=10
							if(usr.speed==2) usr.attackspeed=9
							if(usr.speed==3) usr.attackspeed=8
						usr << "You unsheath the [usr.swordname]."
				else usr<<"Not now."

	ZanpakutouNnoitora
		name = "Zanpakutou"
		icon = 'nnoitoradisplay.dmi'
		worn = 0
		NV = "Zangness"
		Click()
			if(usr.hasclothes["zanpakutounnoitora"]==1)
				if(!usr.animating&&!usr.inshikai&&!usr.doing)
					if(usr.wieldingsword)
						if(!usr.hougpower)
							if(usr.isarrancar&&usr.arrancartype=="destructive")
								usr.strength-=round((usr.Mstrength*1.3)-usr.Mstrength)
								usr.defense-=round((usr.Mdefense*1.3)-usr.Mdefense)
							if(usr.strength<usr.Mstrength) usr.strength=usr.Mstrength
							usr.attackspeed=11
						usr.wieldingsword=0
						usr.icon_state=""
						usr.underlays=list()
						usr.overlays-=/obj/nnoitoraswordunsheath
						usr<<"You sheath the [usr.swordname]."
						usr.overlays+=/obj/nnoitoraswordsheath
						usr.doing=1
						spawn(40) if(usr) usr.doing=0
					else
						usr.wieldingsword=1
						usr.wieldingsword=1
						usr.overlays-=/obj/nnoitoraswordsheath
						usr.overlays+=/obj/nnoitoraswordunsheath
						if(usr.isarrancar&&usr.arrancartype=="destructive"&&!usr.hougpower)
							usr.strength+=round((usr.Mstrength*1.3)-usr.Mstrength)
							usr.defense+=round((usr.Mdefense*1.3)-usr.Mdefense)
						usr << "You unsheath the [usr.swordname]."
				else usr<<"Not now."

	arrmask1
		name="Cifer, Ulquiorra"
		icon='ulquiorra.dmi'
		worn=0
		NV="ulquiorra"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==1||usr.hasclothes["onarrmask2"]==1)
				if(usr.wearingclothes["arrmask1"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask1"]=1
							usr.overlays+=/obj/Ulquiorra
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=1
							else usr.hasclothes["onarrmask2"]=1
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask2
		name="Iceringer"
		icon='arrancar2.dmi'
		worn=0
		NV="unknown1"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==2||usr.hasclothes["onarrmask2"]==2)
				if(usr.wearingclothes["arrmask2"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask2"]=1
							usr.overlays+=/obj/Arrancar2
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=2
							else usr.hasclothes["onarrmask2"]=2
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask3
		name="Linker, D-Roy"
		icon='arrancar3.dmi'
		worn=0
		NV="droy"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==3||usr.hasclothes["onarrmask2"]==3)
				if(usr.wearingclothes["arrmask3"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask3"]=1
							usr.overlays+=/obj/Arrancar3
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=3
							else usr.hasclothes["onarrmask2"]=3
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask4
		name="Prophet ABK"
		icon='arrancarabk.dmi'
		worn=0
		NV="abkmask"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==4||usr.hasclothes["onarrmask2"]==4)
				if(usr.wearingclothes["arrmask4"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask4"]=1
							usr.overlays+=/obj/Arrancar4
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=4
							else usr.hasclothes["onarrmask2"]=4
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask5
		name="Jaegerjaquez, Grimmjow"
		icon='Grimjow2.dmi'
		worn=0
		NV="grim"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==5||usr.hasclothes["onarrmask2"]==5)
				if(usr.wearingclothes["arrmask5"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask5"]=1
							usr.overlays+=/obj/Arrancar5
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=5
							else usr.hasclothes["onarrmask2"]=5
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask6
		name="Margera, Wonderweiss"
		icon='wice.dmi'
		worn=0
		NV="weiss"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==6||usr.hasclothes["onarrmask2"]==6)
				if(usr.wearingclothes["arrmask6"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask6"]=1
							usr.overlays+=/obj/Arrancar6
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=6
							else usr.hasclothes["onarrmask2"]=6
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask7
		name="Jiruga, Nnoitra"
		icon='arrancarnoitora.dmi'
		worn=0
		NV="nnoitra"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==7||usr.hasclothes["onarrmask2"]==7)
				if(usr.wearingclothes["arrmask7"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask7"]=1
							usr.overlays+=/obj/Arrancar7
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=7
							else usr.hasclothes["onarrmask2"]=7
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask8
		name="Mosqueda, Gantenbainne"
		icon='arrancar8.dmi'
		worn=0
		NV="gantenbainne"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==8||usr.hasclothes["onarrmask2"]==8)
				if(usr.wearingclothes["arrmask8"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask8"]=1
							usr.overlays+=/obj/Arrancar8
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=8
							else usr.hasclothes["onarrmask2"]=8
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask9
		name="Luisenbarn, Baraggan"
		icon='arrancar9.dmi'
		worn=0
		NV="baraggan"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==9||usr.hasclothes["onarrmask2"]==9)
				if(usr.wearingclothes["arrmask9"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask9"]=1
							usr.overlays+=/obj/Arrancar9
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=9
							else usr.hasclothes["onarrmask2"]=9
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask10
		name="Luppi"
		icon='arrancar10.dmi'
		worn=0
		NV="luppi"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==10||usr.hasclothes["onarrmask2"]==10)
				if(usr.wearingclothes["arrmask10"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask10"]=1
							usr.overlays+=/obj/Arrancar10
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=10
							else usr.hasclothes["onarrmask2"]=10
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask11
		name="Greendina, Nakeem"
		icon='arrancar11.dmi'
		worn=0
		NV="nakeem"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==11||usr.hasclothes["onarrmask2"]==11)
				if(usr.wearingclothes["arrmask11"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask11"]=1
							usr.overlays+=/obj/Arrancar11
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=11
							else usr.hasclothes["onarrmask2"]=11
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask12
		name="Nelliel Tu Odelschwanck"
		icon='arrancar12.dmi'
		worn=0
		NV="nell"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==12||usr.hasclothes["onarrmask2"]==12)
				if(usr.wearingclothes["arrmask12"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask12"]=1
							usr.overlays+=/obj/Arrancar12
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=12
							else usr.hasclothes["onarrmask2"]=12
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask13
		name="Kufang, Shawlong"
		icon='arrancar13.dmi'
		worn=0
		NV="shawlong"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==13||usr.hasclothes["onarrmask2"]==13)
				if(usr.wearingclothes["arrmask13"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask13"]=1
							usr.overlays+=/obj/Arrancar13
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=13
							else usr.hasclothes["onarrmask2"]=13
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask14
		name="Szayel Aporro Granz"
		icon='arrancar14.dmi'
		worn=0
		NV="szayel"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==14||usr.hasclothes["onarrmask2"]==14)
				if(usr.wearingclothes["arrmask14"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask14"]=1
							usr.overlays+=/obj/Arrancar14
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=14
							else usr.hasclothes["onarrmask2"]=14
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask15
		name="Riyalgo, Yammy"
		icon='arrancar15.dmi'
		worn=0
		NV="yammy"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==15||usr.hasclothes["onarrmask2"]==15)
				if(usr.wearingclothes["arrmask15"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask15"]=1
							usr.overlays+=/obj/Arrancar15
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=15
							else usr.hasclothes["onarrmask2"]=15
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask16
		name="Arruruerio, Aaroniero"
		icon='arrancar16.dmi'
		worn=0
		NV="arruruerio"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==16||usr.hasclothes["onarrmask2"]==16)
				if(usr.wearingclothes["arrmask16"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask16"]=1
							usr.overlays+=/obj/Arrancar16
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=16
							else usr.hasclothes["onarrmask2"]=16
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask17
		name="Thunderwitch, Chirucchi"
		icon='arrancar17.dmi'
		worn=0
		NV="chirucchi"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==17||usr.hasclothes["onarrmask2"]==17)
				if(usr.wearingclothes["arrmask17"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask17"]=1
							usr.overlays+=/obj/Arrancar17
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=17
							else usr.hasclothes["onarrmask2"]=17
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

	arrmask18
		name="Gingerback, Lilynette"
		icon='arrancar18.dmi'
		worn=0
		NV="lilynette"
		Click()
			if(usr.removingarrmask) return
			if(usr.hasclothes["onarrmask1"]==0||usr.hasclothes["onarrmask2"]==0||usr.hasclothes["onarrmask1"]==18||usr.hasclothes["onarrmask2"]==18)
				if(usr.wearingclothes["arrmask18"]==0)
					switch(alert("Equip: [src] Mask?","Mask","Yes","No"))
						if("Yes")
							usr.wearingclothes["arrmask18"]=1
							usr.overlays+=/obj/Arrancar18
							if(usr.hasclothes["onarrmask1"]==0) usr.hasclothes["onarrmask1"]=18
							else usr.hasclothes["onarrmask2"]=18
							usr<<"You wear [src.name]'s mask."
						if("No") return
				else usr<<"You're already wearing this mask."
			else usr<<"You can only wear two masks at a time."

obj
	EMPTYOBJ
		name="Empty Changable"
		icon='black.dmi'
	Ulquiorra
		icon='ulquiorra.dmi'
		layer=MOB_LAYER+9
	Arrancar2
		icon='arrancar2.dmi'
		layer=MOB_LAYER+9
	Arrancar3
		icon='arrancar3.dmi'
		layer=MOB_LAYER+9
	Arrancar4
		icon='arrancarabk.dmi'
		layer=MOB_LAYER+9
	Arrancar5
		icon='Grimjow2.dmi'
		layer=MOB_LAYER+9
	Arrancar6
		icon='wice.dmi'
		layer=MOB_LAYER+9
	Arrancar7
		icon='arrancarnoitora.dmi'
		layer=MOB_LAYER+9
	Arrancar8
		icon='arrancar8.dmi'
		layer=MOB_LAYER+9
	Arrancar9
		icon='arrancar9.dmi'
		layer=MOB_LAYER+9
	Arrancar10
		icon='arrancar10.dmi'
		layer=MOB_LAYER+9
	Arrancar11
		icon='arrancar11.dmi'
		layer=MOB_LAYER+9
	Arrancar12
		icon='arrancar12.dmi'
		layer=MOB_LAYER+9
	Arrancar13
		icon='arrancar13.dmi'
		layer=MOB_LAYER+9
	Arrancar14
		icon='arrancar14.dmi'
		layer=MOB_LAYER+9
	Arrancar15
		icon='arrancar15.dmi'
		layer=MOB_LAYER+9
	Arrancar16
		icon='arrancar16.dmi'
		layer=MOB_LAYER+9
	Arrancar17
		icon='arrancar17.dmi'
		layer=MOB_LAYER+9
	Arrancar18
		icon='arrancar18.dmi'
		layer=MOB_LAYER+9
obj
	Hougyoku
		name = "Hougyoku"
		icon = 'Hougyoku.dmi'
		density=1
		verb
			Capture()
				set src in oview(1)
				if(hougyokucaptured)
					usr<<"The Hougyoku has been recently attained by this world, try in a half hour from then."
					return
				if(hougyokuguards>0)
					usr<<"You cannot attain this until the two Hougyoku Guards are eliminated."
					return
				if(!usr.killedguard)
					usr<<"You have to of had killed one of the guards to be able to grab this."
					return
				if(usr.level>100&&!usr.defender&&!usr.ininvasion)
					if(usr.ISshinigami&&!usr.representative&&hougyoku!="LasNoches")
						usr<<"You now hold the Hougyoku! Get it to its resting spot in Seireitei execution grounds to finalize the capture!"
						holdinghougyoku="[usr.name]"
						for(var/mob/M in oview(usr)) if(M.realplayer&&M.ISshinigami&&!M.representative&&M!=usr)
							M<<"Team bonus on Hougyoku retrieval. 10,000 experience for safe return"
							M.thereforcapture=1
						world<<"<font color=white><font size=2>[usr] has snatched the Hougyoku from [hougyoku]!"
						del(src)
					if(usr.IShollow&&hougyoku!="HuecoMundo")
						usr<<"You now hold the Hougyoku! Get it to its resting spot in a secret Las Noches passage to finalize the capture!"
						holdinghougyoku="[usr.name]"
						world<<"<font color=white><font size=2>[usr] has snatched the Hougyoku from [hougyoku]!"
						for(var/mob/M in oview(usr)) if(M.realplayer&&M.IShollow&&M!=usr)
							M.thereforcapture=1
							M<<"Team bonus on Hougyoku retrieval. 10,000 experience for safe return"
						del(src)
					if(usr.ISinoue&&hougyoku!="Earth"||usr.ISsado&&hougyoku!="Earth"||usr.ISweaponist&&hougyoku!="Earth"||usr.ISshinigami&&usr.representative&&hougyoku!="Earth"||usr.ISquincy&&hougyoku!="Earth")
						usr<<"You now hold the Hougyoku! Get it to its resting spot in Uraharas to finalize the capture!"
						world<<"<font color=white><font size=2>[usr] has snatched the Hougyoku from [hougyoku]!"
						holdinghougyoku="[usr.name]"
						for(var/mob/M in oview(usr)) if(M.realplayer&&M!=usr&&(M.representative||M.ISsado||M.ISinoue||M.ISquincy||M.ISweaponist))
							M<<"Team bonus on Hougyoku retrieval. 10,000 experience for safe return"
							M.thereforcapture=1
						del(src)
				else usr<<"You're too weak to go stealing this."
obj
	HougBase
		name="Hougyoku Base"
		icon='Hougyoku.dmi'
		icon_state="Base"
		density=1
	HougCore
		name="Hougyoku Core"
		icon='Hougyoku.dmi'
		icon_state="Core"
		density=1
		verb/Get()
			set src in oview(1)
			if(src.owner==usr)
				src.loc=locate(0,0,0)
				usr<<"You've collected the Hougyoku Core!"
				usr.hashougyokucore=1
				usr.medalcooldown=0
				usr.Rewards()
				del(src)
			else usr<<"The hougyoku core has rejected you as it's owner, only [src.owner] is worthy.."
obj
	BankaiOver
		invisibility=1
		icon='bankai.dmi'
	BagCandy
		icon='turfs.dmi'
		icon_state="bagcandy"
		name="Halloween Candy"
		density=0
		Click()
			if(usr.realplayer&&usr.hasclothes["HC"]==1)
				usr.hasclothes["HC"]=2
				usr<<"<i>You've opened your bag of candy, what kind of goodies lay inside!?</i>"
				var/a=pick("an apple","a peice of candy","homemade candy","bubble gum","a lollipop","chocolate")
				view(usr)<<"[usr] reaches into his bag and pulls out <u>[a]</u> and starts eating it!"
				switch(a)
					if("an apple")
						usr<<"It may not be candy, but it's good for you, happy halloween!"
						usr<<"+[usr.maxexp] experience!"
						usr.exp+=usr.maxexp
						spawn() usr.LevelUp()
					if("a peice of candy")
						usr<<"Good o'l delicious candy, happy halloween!"
						usr<<"+20 skillpoints!"
						usr.skillpoints+=20
					if("homemade candy")
						usr<<"Eh.. homemade candy, looks suspicious.. happy halloween!.."
						usr<<"+[round(usr.maxexp/2)] experience!<br>+10 skillpoints!"
						usr.skillpoints+=10
						usr.exp+=round(usr.maxexp/2)
						spawn() usr.LevelUp()
					if("bubble gum")
						usr<<"Mm, can't go wrong with bubble gum, happy halloween!"
						usr<<"+[round(usr.maxexp*0.75)] experience!"
						usr.exp+=round(usr.maxexp*0.75)
						spawn() usr.LevelUp()
					if("a lollipop")
						usr<<"Lollipop, lollipop, oh lolli-lollipop, lollipop~ happy halloween!"
						usr<<"+2500 yen!"
						usr.yen+=2500
					if("chocolate")
						usr<<"The ultimate candy, definitely not good for you, happy halloween!"
						usr<<"-[(usr.stam-1)] stamina!<br>+[round(usr.maxexp/5)] experience!<br>+5 skillpoints!<br>+500 yen!"
						usr.stam=1
						usr.exp+=round(usr.maxexp/5)
						usr.skillpoints+=5
						usr.yen+=500
	Ramen
		icon='turfs.dmi'
		icon_state="food1"
		name="Ramen"
		density=0
		Click()
			if(usr.hasclothes["ramen"]>=1&&!usr.Frozen&&!usr.drinking&&!usr.doingfood&&!usr.eatingramen&&!usr.eatingsalad&&!usr.eatingriceballs&&!usr.blueteam&&!usr.redteam&&!usr.healing)
				usr.doingfood=1
				usr.eatingramen=1
				var/savistate=usr.icon_state
				usr.icon_state="Rest"
				spawn(660) if(usr) usr.eatingramen=0
				usr<<"Eating Ramen...(6 seconds)"
				spawn(60) if(usr)
					usr.doingfood=0
					usr.icon_state="[savistate]"
					if(usr.buntacollect&&usr.buntaparts<20)
						usr.buntaparts+=1
						usr<<"You've now eaten [usr.buntaparts] time(s)."
					usr.hasclothes["ramen"]-=1
					usr<<"You heal [round(usr.Mstam/10)] stamina. [usr.hasclothes["ramen"]] remaining."
					usr.stam+=round(usr.Mstam/10)
					if(usr.stam>usr.Mstam)usr.stam=usr.Mstam
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			else usr<<"Cannot do this yet. (Cannot be frozen, you must have [src] in your pack, and you have to wait the delay after eating this and drinking)"
	Salad
		icon='turfs.dmi'
		icon_state="food2"
		name="Salad"
		density=0
		Click()
			if(usr.hasclothes["salad"]>=1&&!usr.Frozen&&!usr.drinking&&!usr.doingfood&&!usr.eatingramen&&!usr.eatingsalad&&!usr.eatingriceballs&&!usr.blueteam&&!usr.redteam&&!usr.healing)
				usr.doingfood=1
				usr.eatingsalad=1
				var/savistate=usr.icon_state
				usr.icon_state="Rest"
				spawn(660) if(usr) usr.eatingsalad=0
				usr<<"Eating Salad...(6 seconds)"
				spawn(60) if(usr)
					usr.doingfood=0
					usr.icon_state="[savistate]"
					usr.hasclothes["salad"]-=1
					usr<<"You heal 4 wounds. [usr.hasclothes["salad"]] remaining."
					usr.wound-=4
					if(usr.buntacollect&&usr.buntaparts<20)
						usr.buntaparts+=1
						usr<<"You've now eaten [usr.buntaparts] time(s)."
					if(usr.wound<0) usr.wound=0
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			else usr<<"Cannot do this yet. (Cannot be frozen, you must have [src] in your pack, and you have to wait the delay after eating this and drinking)"
	RiceBalls
		icon='turfs.dmi'
		icon_state="food3"
		name="Rice Balls"
		density=0
		Click()
			if(usr.hasclothes["riceball"]>=1&&!usr.Frozen&&!usr.drinking&&!usr.doingfood&&!usr.eatingramen&&!usr.eatingsalad&&!usr.eatingriceballs&&!usr.blueteam&&!usr.redteam&&!usr.healing)
				usr.doingfood=1
				usr.eatingriceballs=1
				var/savistate=usr.icon_state
				usr.icon_state="Rest"
				spawn(430) if(usr) usr.eatingriceballs=0
				usr<<"Eating Rice Balls...(3 seconds)"
				spawn(30) if(usr)
					usr.doingfood=0
					usr.icon_state="[savistate]"
					usr.hasclothes["riceball"]-=1
					if(usr.buntacollect&&usr.buntaparts<20)
						usr.buntaparts+=1
						usr<<"You've now eaten [usr.buntaparts] time(s)."
					usr<<"You heal [round(usr.Mstam/30)] stamina. [usr.hasclothes["riceball"]] remaining."
					usr.stam+=round(usr.Mstam/30)
					if(usr.stam>usr.Mstam)usr.stam=usr.Mstam
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			else usr<<"Cannot do this yet. (Cannot be frozen, you must have [src] in your pack, and you have to wait the delay after eating this and drinking)"
	Sake
		icon='turfs.dmi'
		icon_state="food4"
		name="Sake"
		density=0
		Click()
			if(usr.hasclothes["sake"]>=1&&!usr.Frozen&&!usr.drinking&&!usr.doingfood&&!usr.eatingramen&&!usr.eatingsalad&&!usr.eatingriceballs&&!usr.blueteam&&!usr.redteam&&!usr.healing)
				usr.doingfood=1
				usr.drinking=1
				var/savistate=usr.icon_state
				usr.icon_state="Rest"
				spawn(1100) if(usr) usr.drinking=0
				usr<<"Drinking Sake..(10 seconds)"
				spawn(100) if(usr)
					usr.doingfood=0
					usr.icon_state="[savistate]"
					usr.hasclothes["sake"]-=1
					usr<<"You heal [round(usr.Mstam/10)] stamina and 5 wounds. [usr.hasclothes["sake"]] remaining."
					usr.stam+=round(usr.Mstam/10)
					if(usr.stam>usr.Mstam)usr.stam=usr.Mstam
					usr.wound-=5
					if(usr.wound<0)usr.wound=0
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			else usr<<"Cannot do this yet. (Cannot be frozen, you must have [src] in your pack, and you have to wait the delay after drinking and eating)"
	PortalLeave
		icon = 'turfs.dmi'
		icon_state = "portal"
		name="Portal"
		density = 0
		verb
			Leave()
				set src in oview(1)
				set category=null
				switch(input("Do you wish to leave?","Portal") in list ("Yes","No","Cancel")) if("Yes") usr.loc=locate(8,9,9)
	PortalTO1
		icon = 'turfs.dmi'
		icon_state = "portal"
		name="Portal"
		density = 0
		verb
			Delete()
				set src in oview(1)
				del(src)
			Teleport_To_World()
				set src in oview(1)
				set category=null
				if(usr.logtraining) return
				if(usr.Frozen) return
				if(usr.doing) return
				if(!usr.travelling)
					switch(input("Choose.","World") in list ("Human World","Soul Society","Hueco Mundo","Cancel"))
						if("Human World")
							if(usr.z==1)
								usr<<"You're already here!"
								return
							usr.travelling=1
							usr.realworld=1
							usr<<"The gate opens and you head through."
							spawn(3000) usr.travelling=0
							usr.loc=locate(180,14,2)
						if("Soul Society")
							if(usr.z==3)
								usr<<"You're already here!"
								return
							usr.realworld=0
							usr<<"The gate opens and you head through."
							usr.travelling=1
							spawn(3000) usr.travelling=0
							usr.loc=locate(95,65,3)
						if("Hueco Mundo")
							if(usr.z==2&&usr.y>=74)
								usr<<"You're already here!"
								return
							usr.realworld=0
							usr.travelling=1
							usr<<"The gate opens and you head through."
							spawn(3000) usr.travelling=0
							usr.loc=locate(66,76,2)
				else
					usr<<"Five minute delay on world travel."
					return
obj
	gargantaeffect
		icon='garganta.dmi'
		layer=MOB_LAYER-1
		pixel_x=-16
		New()
			..()
			spawn(20) del(src)
obj
	SBox
		name = "Soul Box"
		icon = 'turfs.dmi'
		icon_state="box"
		verb
			Open_Box()
				set category=null
				set src in oview(1)
				switch(rand(1,2)) if(1)
					if(usr.ISshinigami&&usr.Position=="Shinigami Trainee"&&usr.shinified)
						usr.hasclothes["shinigami"]=1
						usr.Position="Shinigami"
						usr<<"You become a full fledged Shinigami!"
						usr.loc=locate(15,199,3)
						usr.hasclothes["zanpakutou"]=1
						usr.overlays -= 'R trainer.dmi'
						if(usr.icon=='DEAD Base.dmi') usr.icon='Shinigami Base.dmi'
						if(usr.icon=='DEAD Base Tan.dmi') usr.icon='Shinigami Base Tan.dmi'
						if(usr.icon=='DEAD Base Black.dmi') usr.icon='Shinigami Base Black.dmi'
						usr.overlays -= 'B trainer.dmi'
						usr.hasclothes["trainee"]=0
						//usr.ContentUpdate()
					else usr.loc=locate(15,199,3)
				else
					usr.loc=locate(15,199,3)
					usr<<"You have exited and lost your shinification, it's not needed if you passed. Wait five minutes and you can re-take this."
					usr.shinified=0
					usr.evaluated=0
					spawn(3000) if(usr) usr.shinified=1
obj
	Test
		name = "Test"
		icon = 'turfs.dmi'
		icon_state="test"
		verb
			Take_Test()
				set category=null
				set src in oview(1)
				if(usr.shinified&&usr.shakkahouM>=100&&usr.ISshinigami&&usr.Position=="Shinigami Trainee"&&usr.level>=150) usr.loc=locate(194,2,6)
obj
	Bankai_Doll
		name = "Bankai Doll"
		icon = 'logbarrier.dmi'
		verb
			Use()
				set category=null
				set src in oview(1)
				if(usr.gottonshikai&&usr.ISshinigami&&!usr.hasBankai&&usr.shikaiM>=100&&!inbankaifight&&usr.certify2&&!usr.trieddoll)
					usr.loc=locate(25,5,13)
					var/mob/enemies/BankaiDoll/H = new()
					H.loc=locate(25,16,13)
					H.overlays=usr.overlays
					H.icon=usr.icon
					H.wieldingsword=1
					usr.trieddoll=1
					if(!usr.ichigo) H.overlays+='Zanpaktou.dmi'
					else H.overlays+=/obj/Z_Zangetsu
					H.overlays-=/obj/Z_ZangetsuSheath
					H.level=usr.level
					H.stam=usr.Mstam+30000
					H.strength=usr.Mstrength*1.2
					H.reiatsu=usr.Mreiatsu
					inbankaifight=1
					H.name=usr.swordname
				else usr<<"Someone's either fighting right now or you're not qualified yet."
obj/minigame/cerolaunchers/
	cerolaunchernorth
		icon='cerolauncher.dmi'
		icon_state="NORTH"
		density=1
		dirsav=SOUTH
	cerolaunchersouth
		icon='cerolauncher.dmi'
		icon_state="SOUTH"
		density=1
		dirsav=NORTH
	cerolauncherwest
		icon='cerolauncher.dmi'
		icon_state="WEST"
		density=1
		dirsav=EAST
	cerolaunchereast
		icon='cerolauncher.dmi'
		icon_state="EAST"
		density=1
		dirsav=WEST
	New()
		..()
		src.startloc=list(src.x,src.y,src.z)
	Bump(A)
		if(yoruichichallenger!="")
			if(isobj(A))
				if(istype(A,/obj/minigame/cerolaunchers/)) walk(src,turn(src.dir,180),4)
				else del(A)
			if(istype(A,/turf/minigame/cerolaunchers/flipper)) walk(src,turn(src.dir,180),4)
obj/var
	startloc[0]
	dirsav
	Move_Delay=0
turf/minigame/cerolaunchers/
	flipper
		name=""
		density=1
obj/minigame/cerolauncher/
	cero1
		icon='cerobig.dmi'
		icon_state="1"
		invisibility=1
		density=1
		New()
			..()
			spawn(19) if(src) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				M.hitinyoruichi++
				if(M.hitinyoruichi>=25)
					for(var/mob/N in players) if(N.name==yoruichichallenger)
						N<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>|Figure NPC| Shihouin, Yoruichi says: <font color=#b0c4de>Pfft, I knew you'd lose, wimp.", "OutputPane.battleoutput")
						world<<"<b><font color=purple>[N] has failed the Yoruichi Challenge on: [yoruichilevel] mode."
						N.hitinyoruichi=0
						N.inyoruichichallenge=0
						N.yoruichichallengedelay=1
						N.loc=locate(95,90,3)
						yoruichichallenger=""
						break
				else
					winset(M,"mhealth","value=[round((25-M.hitinyoruichi)*100/25)]")
					spawn() M.Stats2()
					src.bumped=1
					walk(src,0)
					spawn() if(M&&src)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(5) if(M&&src)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(10) if(M&&src)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(15) if(M&&src)
						M.PhysicalHit()
						M.PhysicalHit()
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				del(T)
			if(isobj(A))
				var/obj/O=A
				if(istype(A,/obj/minigame/cerolauncher/cero1))
					if(O&&src) src.loc=locate(O.x,O.y,O.z)
				else del(O)
		Move()
			..()
			if(src.canlaytrail)
				var/obj/Object_Trail/T = new()
				T.name=""
				T.icon='cerobig.dmi'
				T.icon_state="2"
				T.traillife=7
				spawn(-1) T.traildelete()
				src.canlaytrail=0
				spawn(1) if(src) src.canlaytrail=1
				T.dir=src.dir
				T.pixel_x=src.pixel_x
				T.pixel_y=src.pixel_y
				T.loc=src.loc
				if(src.dir == NORTH) T.y-=1
				if(src.dir == SOUTH) T.y+=1
				if(src.dir == WEST) T.x+=1
				if(src.dir == EAST) T.x-=1
obj/huds2
	/*reitrain
		icon='cards.dmi'
		icon_state="reiatsu"
		name="Reiatsu Train"
		column1=1
		column2=10
		hudthing=1
		Click()
			var/mob/standard/M = usr
			M.Reiatsu_Train()*/
	invest
		icon='cards.dmi'
		icon_state="invest"
		name="Stat Allocate"
		column1=2
		column2=10
		hudthing=1
		Click()
			var/mob/standard/M = usr
			M.Experience_Invest()
	rest
		icon='cards.dmi'
		icon_state="rest"
		name="Rest"
		hudthing=1
		column1=3
		column2=10
		Click()
			var/mob/standard/M = usr
			M.Rest()
obj/huds
	attack
		icon='cards.dmi'
		icon_state="attack"
		name="Attack"
		column1=1
		hudthing=1
		column2=1
		Click()
			var/mob/standard/M = usr
			M.Attack()
	throw
		icon='cards.dmi'
		icon_state="throw"
		name="Throw"
		column1=1
		column2=2
		hudthing=1
		Click()
			var/mob/standard/M = usr
			M.Throw()
	reiatsurelease
		icon='cards.dmi'
		icon_state="reiatsu-release"
		name="Reiryoku Release"
		column1=1
		hudthing=1
		column2=3
		Click()
			var/mob/pressure/M = usr
			M.ReleasePressure()
	reiatsusurpress
		icon='cards.dmi'
		column1=1
		hudthing=1
		column2=5
		icon_state="reiatsu-surpress"
		name="Reiryoku Compress"
		Click()
			var/mob/pressure/M = usr
			M.ReiatsuSurpress()
	parry
		icon='cards.dmi'
		column1=1
		hudthing=1
		column2=8
		icon_state="parry"
		name="Parry"
		Click()
			var/mob/intermediate/M = usr
			M.Parry()
	digwooden
		icon='cards.dmi'
		column1=1
		hudthing=1
		column2=9
		icon_state="digwooden"
		name="Dig"
		Click()
			var/mob/intermediate/M = usr
			M.Dig()
	digmetal
		icon='cards.dmi'
		column1=1
		hudthing=1
		column2=9
		icon_state="digmetal"
		name="Dig"
		Click()
			var/mob/intermediate/M = usr
			M.Dig()
	auracolor
		icon='cards.dmi'
		icon_state="aura-color"
		column1=1
		hudthing=1
		column2=4
		name="Settings"
		Click()
			var/mob/pressure/M = usr
			M.Aura_Color()
	shakkahouH
		icon='cards.dmi'
		hudthing=1
		icon_state="shakkahou"
		name="Shakkahou"
		column1=2
		column2=1
		Click()
			var/mob/kidou/M = usr
			M.Shakkahou()
	byakuraiH
		icon='cards.dmi'
		icon_state="byakurai"
		hudthing=1
		name="Byakurai"
		column1=2
		column2=2
		Click()
			var/mob/kidou/M = usr
			M.Byakurai()
	soukatsuiH
		hudthing=1
		icon='cards.dmi'
		icon_state="soukatsui"
		name="Soukatsui"
		column1=2
		column2=3
		Click()
			var/mob/kidou/M = usr
			M.Soukatsui()
	shakkahouH2
		icon='cards.dmi'
		hudthing=1
		icon_state="shakkahou"
		name="Shakkahou"
		column1=5
		column2=3
		Click()
			var/mob/kidou/M = usr
			M.Shakkahou()
	byakuraiH2
		icon='cards.dmi'
		icon_state="byakurai"
		hudthing=1
		name="Byakurai"
		column1=5
		column2=4
		Click()
			var/mob/kidou/M = usr
			M.Byakurai()
	soukatsuiH2
		hudthing=1
		icon='cards.dmi'
		icon_state="soukatsui"
		name="Soukatsui"
		column1=5
		column2=5
		Click()
			var/mob/kidou/M = usr
			M.Soukatsui()
	shunkouH
		hudthing=1
		icon='cards.dmi'
		icon_state="shunkou"
		name="Shunkou"
		column1=2
		column2=5
		Click()
			var/mob/kidou/M = usr
			M.Shunkou()
	sorensoukatsuiH
		icon='cards.dmi'
		hudthing=1
		icon_state="soren-soukatsui"
		name="Soren Soukatsui"
		column1=2
		column2=6
		Click()
			var/mob/kidou/M = usr
			M.SorenSoukatsui()
	haienH
		icon='cards.dmi'
		icon_state="soren-soukatsui"
		name="Haien"
		column1=2
		hudthing=1
		column2=5
		Click()
			var/mob/kidou/M = usr
			M.Haien()
	raikouhouH
		icon='cards.dmi'
		icon_state="raikouhou"
		name="Raikouhou"
		hudthing=1
		column1=2
		column2=8
		Click()
			var/mob/kidou/M = usr
			M.Raikouhou()
	rikujoukourouH
		icon='cards.dmi'
		icon_state="rikujoukourou"
		hudthing=1
		name="Rikujoukourou"
		column1=2
		column2=8
		Click()
			var/mob/kidou/M = usr
			M.Rikujoukourou()
	locationH
		icon='cards.dmi'
		icon_state="location-kidou"
		name="Kakushitsuijaku"
		column1=2
		column2=4
		hudthing=1
		Click()
			var/mob/kidou/M = usr
			M.Kakushitsuijaku()
	kurohitsugiH
		icon='cards.dmi'
		icon_state="kuro-hitsugi"
		name="Kuro Hitsugi"
		hudthing=1
		column1=2
		column2=7
		Click()
			var/mob/kidou/M = usr
			M.KuroHitsugi()
	healH
		icon='cards.dmi'
		hudthing=1
		icon_state="heal2"
		name="Keikatsu"
		column1=2
		column2=6
		Click()
			var/mob/kidou/M = usr
			M.HealKidou()
	enkH
		icon='cards.dmi'
		hudthing=1
		icon_state="enkosen"
		name="Enkosen"
		column1=2
		column2=7
		Click()
			var/mob/kidou/M = usr
			M.Enkosen()
	shunpo
		icon='cards.dmi'
		icon_state="shunpo"
		name="Shunpo"
		column1=1
		column2=6
		hudthing=1
		Click()
			var/mob/kidou/M = usr
			M.Shunpo()
	rage
		icon='cards.dmi'
		icon_state="rage"
		name="Rage"
		hudthing=1
		column1=3
		column2=1
		Click()
			var/mob/Weaponist/M = usr
			M.Rage()
	shikai
		icon='cards.dmi'
		icon_state="shikai"
		name="Shikai"
		hudthing=1
		column1=3
		column2=1
		Click()
			var/mob/Shikai/M = usr
			if(M)
				if(!M.byakuya)
					if(M.ichigo&&!M.hasgoneshikai) M.BaseShikai()
					else M.BaseShikai()
				else M.Byakuya()
	reiatsupressure
		icon='cards.dmi'
		icon_state="reiatsu-release"
		hudthing=1
		name="Pressure"
		column1=3
		column2=1
		Click()
			var/mob/Kenpachi/M = usr
			M.ReleaseOne()
	soulburial
		icon='cards.dmi'
		icon_state="burial"
		hudthing=1
		name="Soul Burial"
		column1=1
		column2=7
		Click()
			var/mob/Shinigami/M = usr
			M.Transport_Soul()
	shikaitech1
		icon='cards.dmi'
		icon_state="shikai1"
		hudthing=1
		name="Tech One"
		column1=3
		column2=2
		Click()
			var/mob/Shikai/M = usr
			if(M&&ismob(M)&&M.realplayer)
				if(M.renji) M.Renji()
				if(M.ichigo) M.Ichigo()
				if(M.tousen) M.tousen1()
				if(M.gin) M.Gin()
				if(M.hinamori) M.Hinamori()
				if(M.jiroubou) M.Jiroubou()
				if(M.komamura) M.Komamura()
				if(M.mayuri) M.Mayuri()
				if(M.rukia) M.Rukia()
				if(M.ukitake) M.ukitake()
				if(M.urahara) M.Urahara()
				if(M.ichinose) M.Ichinose1()
				if(M.jakka) M.Jakka()
				if(M.toushirou) M.Toushirou()
				if(M.shunsui) M.Shunsui()
				if(M.kaien) M.Kaien()
				if(M.byakuya) M.Record_Positioning()
	shunsui_black
		icon='cards.dmi'
		icon_state="black"
		name="Black"
		column1=3
		hudthing=1
		column2=3
		Click()
			if(usr.color=="Black")
				usr.color="Red"
				usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
				for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Red")
				usr.color="Blue"
				usr<<"Shunpo doesn't fatigue."
				for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Blue")
				usr.color="Green"
				usr<<"Your parry is now one whole second long."
				for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Green")
				usr.color="White"
				usr<<"Melee hits on the back of someone is +25% damage."
				for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="White")
				usr.color="Black"
				usr<<"The Irooni technique has a shorter delay."
				for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
	shunsui_red
		icon='cards.dmi'
		icon_state="red"
		name="Red"
		column1=3
		hudthing=1
		column2=3
		Click()
			if(usr.color=="Black")
				usr.color="Red"
				usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
				for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Red")
				usr.color="Blue"
				usr<<"Shunpo doesn't fatigue."
				for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Blue")
				usr.color="Green"
				usr<<"Your parry is now one whole second long."
				for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Green")
				usr.color="White"
				usr<<"Melee hits on the back of someone is +25% damage."
				for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="White")
				usr.color="Black"
				usr<<"The Irooni technique has a shorter delay."
				for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
	shunsui_blue
		icon='cards.dmi'
		icon_state="blue"
		name="Blue"
		column1=3
		hudthing=1
		column2=3
		Click()
			if(usr.color=="Black")
				usr.color="Red"
				usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
				for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Red")
				usr.color="Blue"
				usr<<"Shunpo doesn't fatigue."
				for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Blue")
				usr.color="Green"
				usr<<"Your parry is now one whole second long."
				for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Green")
				usr.color="White"
				usr<<"Melee hits on the back of someone is +25% damage."
				for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="White")
				usr.color="Black"
				usr<<"The Irooni technique has a shorter delay."
				for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
	shunsui_green
		icon='cards.dmi'
		icon_state="green"
		name="Green"
		column1=3
		hudthing=1
		column2=3
		Click()
			if(usr.color=="Black")
				usr.color="Red"
				usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
				for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Red")
				usr.color="Blue"
				usr<<"Shunpo doesn't fatigue."
				for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Blue")
				usr.color="Green"
				usr<<"Your parry is now one whole second long."
				for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Green")
				usr.color="White"
				usr<<"Melee hits on the back of someone is +25% damage."
				for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="White")
				usr.color="Black"
				usr<<"The Irooni technique has a shorter delay."
				for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
	shunsui_white
		icon='cards.dmi'
		icon_state="white"
		name="White"
		column1=3
		hudthing=1
		column2=3
		Click()
			if(usr.color=="Black")
				usr.color="Red"
				usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
				for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Red")
				usr.color="Blue"
				usr<<"Shunpo doesn't fatigue."
				for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Blue")
				usr.color="Green"
				usr<<"Your parry is now one whole second long."
				for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="Green")
				usr.color="White"
				usr<<"Melee hits on the back of someone is +25% damage."
				for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
			if(usr.color=="White")
				usr.color="Black"
				usr<<"The Irooni technique has a shorter delay."
				for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
				return
	shikaitech2
		icon='cards.dmi'
		icon_state="shikai2"
		name="Tech Two"
		column1=3
		hudthing=1
		column2=3
		Click()
			var/mob/Shikai/M = usr
			if(M&&ismob(M)&&M.realplayer)
				if(M.renji) M.Renji2()
				if(M.gin) M.Gin2()
				if(M.ukitake) M.ukitake2()
				if(M.urahara) M.Urahara2()
				if(M.ichinose) M.Ichinose2()
				if(M.jakka) M.Jakka2()
				if(M.hinamori) M.Hinamori2()
				if(M.byakuya) M.Play_Positioning()
				if(M.rukia) M.Rukia2()
				if(M.kaien) M.Kaien3()
	bankai
		icon='cards.dmi'
		icon_state="bankai"
		name="Bankai"
		hudthing=1
		column1=4
		column2=1
		Click()
			var/mob/Bankai/M = usr
			if(M.byakuya) M.Kageyoshi()
			else M.BaseBankai()
	bankaitech1
		icon='cards.dmi'
		icon_state="bankai1"
		hudthing=1
		name="Bankai Tech One"
		column1=4
		column2=2
		Click()
			var/mob/Bankai/M = usr
			if(M.renji) M.Renji2()
			if(M.komamura) M.Sword_Smash()
			if(M.ikkaku) M.Sword_Throw()
			if(M.mayuri) M.Poison_Gas()
			if(M.ukitake) M.ukitake3()
			if(M.byakuya) M.Senkei()
			if(M.ichinose) M.Ichibankai()
			if(M.yumichika) M.Yumichika()
			if(M.kira) M.Kira()
			if(M.jakka) M.yamamoto2()
			if(M.toushirou) M.Toushirou2()
			if(M.kaien) M.Kaien2()
	bankaitech2
		icon='cards.dmi'
		icon_state="bankai2"
		name="Bankai Tech Two"
		column1=4
		hudthing=1
		column2=3
		Click()
			var/mob/Bankai/M = usr
			if(M.ikkaku) M.Sword_Spin()
			if(M.mayuri) M.Poison_Swords()
			if(M.yumichika) M.Yumichika()
	hirenkyaku
		icon='cards.dmi'
		icon_state="shunpo"
		name="Hirenkyaku"
		hudthing=1
		column1=1
		column2=6
		Click()
			var/mob/kidou/M = usr
			M.Hirenkyaku()
	wieldbow
		icon='cards.dmi'
		icon_state="wield-bow"
		name="Wield Bow"
		hudthing=1
		column1=3
		column2=1
		Click()
			var/mob/kidou/M = usr
			M.Wield_Bow()
	shootarrow
		icon='cards.dmi'
		icon_state="shoot-arrow"
		hudthing=1
		name="Shoot Arrow"
		column1=3
		column2=2
		Click()
			var/mob/kidou/M = usr
			M.ShootArrow()
	strafe
		icon='cards.dmi'
		icon_state="strafe"
		hudthing=1
		name="Strafe"
		column1=2
		column2=2
		Click()
			var/mob/kidou/M = usr
			M.Strafe()
	seele
		icon='cards.dmi'
		icon_state="seele"
		hudthing=1
		name="Seele Schneider"
		column1=2
		column2=3
		Click()
			var/mob/kidou/M = usr
			M.Seele_Schneider()
	tubes
		icon='cards.dmi'
		icon_state="tubes"
		hudthing=1
		name="Silver Tubes"
		column1=2
		column2=1
		Click()
			var/mob/kidou/M = usr
			M.Silver_Tubes()
	fairy
		icon='cards.dmi'
		icon_state="fairy"
		hudthing=1
		name="Shun Shun Rikka"
		column1=3
		column2=1
		Click()
			var/mob/orihime/M = usr
			M.FairyRelease()
	shield
		icon='cards.dmi'
		icon_state="shield"
		name="Santen Kesshun"
		hudthing=1
		column1=2
		column2=1
		Click()
			var/mob/orihime/M = usr
			M.Kesshun()
	zans
		icon='cards.dmi'
		hudthing=1
		icon_state="zanshu"
		name="Kouten Zanshun"
		column1=2
		column2=2
		Click()
			var/mob/orihime/M = usr
			M.Zanshun()
	heal
		icon='cards.dmi'
		hudthing=1
		icon_state="heal"
		name="Souten Kisshun"
		column1=2
		column2=3
		Click()
			var/mob/orihime/M = usr
			M.Kisshun()
	devour
		icon='cards.dmi'
		icon_state="devour"
		name="Devour"
		hudthing=1
		column1=2
		column2=2
		Click()
			var/mob/hollow/M = usr
			M.Devour()
	reiatsushower
		icon='cards.dmi'
		icon_state="reiatsu-shower"
		name="Reiatsu Shower"
		hudthing=1
		column1=2
		column2=4
		Click()
			var/mob/kidou/M = usr
			M.ReiatsuShower()
	pequisa
		icon='cards.dmi'
		icon_state="pequisa"
		name="Pequisa"
		hudthing=1
		column1=2
		column2=4
		Click()
			var/mob/hollow/M = usr
			M.Pequisa()
	constrict
		icon='cards.dmi'
		icon_state="Constrict"
		name="Constrict"
		hudthing=1
		column1=2
		column2=5
		Click()
			var/mob/hollow/M = usr
			M.Constrict()
	web
		icon='cards.dmi'
		icon_state="Web"
		name="Web Shot"
		hudthing=1
		column1=2
		column2=5
		Click()
			var/mob/hollow/M = usr
			M.Web_Shot()
	roar
		icon='cards.dmi'
		hudthing=1
		icon_state="roar"
		name="Roar"
		column1=2
		column2=3
		Click()
			var/mob/kidou/M = usr
			M.HollowRoar()
	worldgoto
		icon='cards.dmi'
		icon_state="worldgoto"
		name="Garganta"
		column1=2
		hudthing=1
		column2=1
		Click()
			var/mob/hollow/M = usr
			M.World_Go_To()
	cero
		icon='cards.dmi'
		icon_state="cero"
		name="Cero"
		hudthing=1
		column1=3
		column2=1
		Click()
			var/mob/kidou/M = usr
			M.Ceros()
	bala
		icon='cards.dmi'
		icon_state="bala"
		name="Bala"
		column1=3
		hudthing=1
		column2=2
		Click()
			var/mob/kidou/M = usr
			M.Bala()
	maskremove
		icon='cards.dmi'
		icon_state="maskremove"
		name="Pry"
		column1=3
		hudthing=1
		column2=3
		Click()
			var/mob/hollow/M = usr
			M.Ripoffmask()
	sonido
		icon='cards.dmi'
		icon_state="shunpo"
		name="Sonido"
		hudthing=1
		column1=3
		column2=4
		Click()
			var/mob/kidou/M = usr
			M.Sonido()
	ashikai
		icon='cards.dmi'
		icon_state="ashikai"
		name="Resurrección"
		column1=4
		column2=1
		hudthing=1
		Click()
			var/mob/Shikai/M = usr
			M.ArrancarBaseShikai()
	ashikaitech1
		icon='cards.dmi'
		icon_state="shikai1"
		name="Tech One"
		column1=4
		hudthing=1
		column2=2
		Click()
			var/mob/Shikai/M = usr
			if(M.volcanica) M.volcanica()
			if(M.luppi) M.Tentacle_Extend()
			if(M.grimm) M.grimm()
			if(M.cirruci) M.yoyo1()
			if(M.dragon) M.dragon()
			//if(M.nell) M.Nell()
			if(M.szayel) M.Szayel1()
			if(M.zomari) M.Zomari()
			if(M.barragan) M.Barragan()
			if(M.tijereta) M.Shawlong()
			if(M.stark) M.Stark()
			if(M.ulquiorra) M.Ulquiorra1()
			if(M.harribel) M.Lagota()
	ashikaitech2
		icon='cards.dmi'
		icon_state="shikai2"
		hudthing=1
		name="Tech Two"
		column1=4
		column2=3
		Click()
			var/mob/Shikai/M = usr
			if(M.luppi) M.Luppi2()
			if(M.cirruci) M.yoyo()
			if(M.dragon) M.dragon2()
			if(M.grimm) M.Laceration()
			if(M.zomari) M.Zomari2()
			if(M.ulquiorra) M.Ulquiorra2()
			if(M.harribel) M.Cascada()
	ashikaitech3
		icon='cards.dmi'
		icon_state="shikai3"
		hudthing=1
		name="Tech Three"
		column1=4
		column2=4
		Click()
			var/mob/Shikai/M = usr
			if(M.harribel) M.Hirviendo()
	sadorightarm
		icon='cards.dmi'
		hudthing=1
		icon_state="right-arm"
		name="Brazo Derecha Del Gigante"
		column1=3
		column2=1
		Click()
			var/mob/sado/M = usr
			M.SadoOne()
	sadorightarm2
		icon='cards.dmi'
		icon_state="right-arm2"
		hudthing=1
		name="Brazo Derecha Del Gigante"
		column1=3
		column2=1
		Click()
			var/mob/sado/M = usr
			M.SadoOne()
	sadorightarm3
		icon='cards.dmi'
		icon_state="right-arm3"
		hudthing=1
		name="Brazo Derecha Del Gigante"
		column1=3
		column2=1
		Click()
			var/mob/sado/M = usr
			M.SadoOne()
	sadoleftarm
		icon='cards.dmi'
		icon_state="left-arm"
		name="Brazo Izquierda Del Diablo"
		hudthing=1
		column1=4
		column2=1
		Click()
			var/mob/sado/M = usr
			M.SadoTwo()
	lamuerte
		icon='cards.dmi'
		icon_state="lamuerte"
		name="La Muerte"
		hudthing=1
		column1=4
		column2=2
		Click()
			var/mob/sado/M = usr
			M.LaMuerte()
	blast
		icon='cards.dmi'
		hudthing=1
		icon_state="blast1"
		name="Blast"
		column1=2
		column2=1
		Click()
			var/mob/sado/M = usr
			M.Blast()
	directo
		icon='cards.dmi'
		icon_state="blast2"
		name="Cancel Blast"
		column1=2
		column2=2
		hudthing=1
		Click()
			var/mob/sado/M = usr
			M.Directo()
	vaizard
		icon='cards.dmi'
		icon_state="vaizard"
		hudthing=1
		name="Mask"
		column1=5
		column2=1
		Click()
			var/mob/vaizard/M = usr
			M.Mask()
	vaicero
		icon='cards.dmi'
		hudthing=1
		icon_state="cero"
		name="Cero"
		column1=5
		column2=2
		Click()
			var/mob/kidou/M = usr
			M.Ceros()
	gigai
		icon='cards.dmi'
		icon_state="gigai"
		name="Gigai Use"
		column1=1
		hudthing=1
		column2=9
		Click()
			var/mob/gigaii/M = usr
			M.Gigai_Use()
	taunt
		icon='cards.dmi'
		hudthing=1
		icon_state="tauntcard"
		name="Taunt"
		column1=2
		column2=1
		Click()
			var/mob/jinta/M = usr
			M.Taunt()
	kanon
		icon='cards.dmi'
		hudthing=1
		icon_state="kanon"
		name="Golden Kanonball"
		column1=2
		column2=2
		Click()
			var/mob/kidou/M = usr
			M.Kanonji()
	slugger
		icon='cards.dmi'
		hudthing=1
		icon_state="slugger"
		name="Wield Slugger Bat"
		column1=2
		column2=3
		Click()
			var/mob/weaponist/M = usr
			M.wieldbat2()
	launcher
		icon='cards.dmi'
		hudthing=1
		icon_state="launcher"
		name="Wield Rocket Launcher"
		column1=2
		column2=4
		Click()
			var/mob/weaponist/M = usr
			M.wieldlauncher2()
	soccerball
		icon='cards.dmi'
		hudthing=1
		icon_state="soccerball"
		name="Wield Soccer Ball"
		column1=2
		column2=5
		Click()
			var/mob/weaponist/M = usr
			M.wieldball2()
	staff
		icon='cards.dmi'
		hudthing=1
		icon_state="staff"
		name="Wield Kanonji Staff"
		column1=3
		column2=2
		Click()
			var/mob/weaponist/M = usr
			M.wieldstaff2()
	fgloves
		icon='cards.dmi'
		hudthing=1
		icon_state="gloves"
		name="Wield Fighting Gloves"
		column1=3
		column2=3
		Click()
			var/mob/weaponist/M = usr
			M.wieldgloves2()
	kendo
		icon='cards.dmi'
		hudthing=1
		icon_state="kendo"
		name="Wield Kendo Sword"
		column1=3
		column2=4
		Click()
			var/mob/weaponist/M = usr
			M.wieldkendo2()
obj/flag
	FlagR
		icon='flagstand.dmi'
		icon_state="redflag"
		name="Red Flag"
		layer=MOB_LAYER+3
		verb/Get()
			set src in oview(1)
			set category=null
			if(!usr.joinedctf||usr.knockedout||usr.parrying)return
			if(usr.inluminosity)
				usr<<"You must end this before you're able to capture a flag."
				return
			if(usr.blueflag)
				usr<<"You can only hold one flag at a time!"
				return
			if(usr.blueteam)
				for(var/mob/N in players) if(N&&N.realplayer)
					N<<output("<font color=blue>[usr] has captured the <font color=red>Red Flag<font color=blue>.", "eventoutput.eventoutput")
					if(N.watching&&N.client.eye==usr)
						var/mob/R=pick(ctfjoined)
						N<<"Automatically switching view from [usr] to [R]."
						N.client.eye=R
						N.client.perspective=EYE_PERSPECTIVE
				usr.redflag=1
				RedTeamFlag=0
				src.invisibility=99
				usr.overlays+='redflagtag.dmi'
			if(usr.redteam)
				if(!RedTeamFlag)
					for(var/mob/N in players) if(N.realplayer)
						N<<output("<font color=red>[usr] has recovered the Red Flag!", "eventoutput.eventoutput")
						if(N.watching&&N.client.eye==usr)
							var/list/editedCTF=list()
							for(var/mob/Q in ctfjoined) if(!Q.redflag&&!Q.blueflag) editedCTF+=Q
							var/mob/R=pick(editedCTF)
							if(R.redflag||R.blueflag)
								N<<"Automatically cancelling watch."
								N.client.eye=N
								N.watching=0
								N.overlays-='watching.dmi'
							else
								N<<"Automatically switching view from [usr] to [R]."
								N.client.eye=R
							N.client.perspective=EYE_PERSPECTIVE
							editedCTF.Cut()
					usr.redflag=1
					usr.overlays+='redflagtag.dmi'
					src.invisibility=99
				else
					usr<<"\red The flag is already on its stand!"

obj/flag
	FlagB
		icon='flagstand.dmi'
		icon_state="blueflag"
		name="Blue Flag"
		layer=MOB_LAYER+3
		verb/Get()
			set src in oview(1)
			set category=null
			if(!usr.joinedctf||usr.knockedout||usr.parrying)return
			if(usr.inluminosity)
				usr<<"You must end this before you're able to capture a flag."
				return
			if(usr.redflag)
				usr<<"You can only hold one flag at a time!"
				return
			if(usr.redteam)
				for(var/mob/N in players) if(N&&N.realplayer)
					N<<output("<font color=red>[usr] has captured the <font color=blue>Blue Flag<font color=red>.", "eventoutput.eventoutput")
					if(N.watching&&N.client.eye==usr)
						var/mob/R=pick(ctfjoined)
						N<<"Automatically switching view from [usr] to [R]."
						N.client.eye=R
						N.client.perspective=EYE_PERSPECTIVE
				usr.blueflag=1
				BlueTeamFlag=0
				src.invisibility=99
				usr.overlays+='blueflagtag.dmi'
			if(usr.blueteam)
				if(!BlueTeamFlag)
					for(var/mob/N in players) if(N.realplayer)
						N<<output("<font color=blue>[usr] has recovered the Blue Flag!", "eventoutput.eventoutput")
						if(N.watching&&N.client.eye==usr)
							var/list/editedCTF=list()
							for(var/mob/Q in ctfjoined) if(!Q.redflag&&!Q.blueflag) editedCTF+=Q
							var/mob/R=pick(editedCTF)
							if(R.redflag||R.blueflag)
								N<<"Automatically cancelling watch."
								N.client.eye=N
								N.watching=0
								N.overlays-='watching.dmi'
							else
								N<<"Automatically switching view from [usr] to [R]."
								N.client.eye=R
							N.client.perspective=EYE_PERSPECTIVE
							editedCTF.Cut()
					usr.blueflag=1
					usr.overlays+='blueflagtag.dmi'
					src.invisibility=99
				else
					usr<<"\blue The flag is already on its stand!"
obj/wormhole
	icon='wormhole.dmi'
	density=1
	invisibility=1
	New()
		..()
		spawn(20) if(src) del(src)
obj
	weaponobtain
		icon='WeaponistChamber.dmi'
		icon_state="closed"
		name=""
		density=1
		invisibility=1
		pixel_x=-16
		layer=MOB_LAYER+100
		gloves
		kendo
		ball
		bat
		cane
		gun

obj
	PortalIconUra
		density = 0
		icon='portalE.dmi'
		icon_state="Closed"
		name=""
		invisibility=1
		layer=MOB_LAYER+1
	PortalIconSS
		density = 0
		icon='portalSS.dmi'
		icon_state="Closed"
		name=""
		invisibility=1
	PortalIconShin
		density = 0
		icon='portalshin.dmi'
		icon_state="Closed"
		name=""
		invisibility=1
		layer=MOB_LAYER+1
	signearth
		icon='sign2.dmi'
		icon_state="earthclosed"
		name=""
		GH1portal1
		GH3portal2
	signSS
		icon='sign2.dmi'
		icon_state="ssclosed"
		name=""
		GH1portal2
		GH2portal2
	signHM
		icon='sign2.dmi'
		icon_state="hmclosed"
		name=""
		GH2portal1
		GH3portal1
	signtriforce
		icon='sign2.dmi'
		icon_state="none"
		name=""
		GH1portal
		GH2portal
		GH3portal
	signlvls
		icon='sign2.dmi'
		name=""
		lvl1
			icon_state="lvl1"
		lvl2
			icon_state="lvl2"
		lvl3
			icon_state="lvl3"
turf/pedistool
	icon='triforce.dmi'
	icon_state="pedistool"
	density=1
obj/arcanesymbol
	icon='specialfloor.dmi'
	icon_state=""
	density=1
	pixel_x=-16
	pixel_y=-16
obj/numbereffect
	icon='numbers.dmi'
	layer=100
	pixel_x=6
	pixel_y=10
	New()
		..()
		spawn(10) if(src) del(src)
obj/fakespirit
	icon='blanks.dmi'
	icon_state="punch"
	density=1
	invisibility=1
	New()
		..()
		spawn(6) if(src) del(src)
obj
	testmovers
		icon='clickers.dmi'
		mouse_opacity=2
		layer=99
		density=1
		earthmoverN
			icon_state="awater"
			testview=2
		earthmoverW
			icon_state="aswamp"
			testview=3
		earthmoverE
			icon_state="asand"
			testview=4
		earthmoverS
			icon_state="alava"
			testview=5
		earthmoverC
			icon_state="acenter"
			testview=1
		Click()
			if(usr.popup2||usr.testnessmoving)return
			if(usr.viewingtestness==src.testview)
				usr.popup2=1
				switch(alert(usr,"Spawn: [usr.viewingtestness==1?"Central":usr.viewingtestness==2?"Northern":usr.viewingtestness==3?"Western":usr.viewingtestness==4?"Eastern":usr.viewingtestness==5?"Southern":""] Earth?","Crossroads","Yes","Cancel","No"))
					if("Yes")
						usr.client.eye=usr
						usr.client.perspective=EYE_PERSPECTIVE
						usr.popup2=0
						for(var/image/x in usr.client.images) if(x.icon=='clickers.dmi')
							del(x)
							break
						switch(usr.viewingtestness)
							if(1) usr.loc=locate(100,100,1)
							if(2) usr.loc=locate(100,150,1)
							if(3) usr.loc=locate(50,100,1)
							if(4) usr.loc=locate(150,100,1)
							if(5) usr.loc=locate(100,50,1)
						spawn(3000) if(usr) usr.travelling=0
						usr.viewingtestness=0
					if("Cancel")
						usr.client.eye=usr
						usr.client.perspective=EYE_PERSPECTIVE
						usr.viewingtestness=0
						usr.popup2=0
						for(var/image/x in usr.client.images) if(x.icon=='clickers.dmi')
							del(x)
							break
					if("No") usr.popup2=0
				return
			if(!usr.viewingtestness)return
			usr.testnessmoving=1
			var/obj
				mover/A=new()
				testmovers/pos
			A.owner=usr
			switch(usr.viewingtestness)
				if(1) pos = /obj/testmovers/earthmoverC
				if(2) pos = /obj/testmovers/earthmoverN
				if(3) pos = /obj/testmovers/earthmoverW
				if(4) pos = /obj/testmovers/earthmoverE
				if(5) pos = /obj/testmovers/earthmoverS
			if(pos)
				for(var/image/x in usr.client.images) del(x)
				var/image/I=image('clickers.dmi',src)
				usr<<I
				A.Move(locate(pos))
				usr.client.eye=A
				usr.client.perspective=EYE_PERSPECTIVE
				walk_towards(A,src,2)
				usr.viewingtestness=src.testview
				spawn(14) if(usr)
					usr.client.eye=src
					usr.popup2=1
					switch(alert(usr,"Spawn: [usr.viewingtestness==1?"Central":usr.viewingtestness==2?"Northern":usr.viewingtestness==3?"Western":usr.viewingtestness==4?"Eastern":usr.viewingtestness==5?"Southern":""] Earth?","Crossroads","Yes","Cancel","No"))
						if("Yes")
							usr.client.eye=usr
							usr.client.perspective=EYE_PERSPECTIVE
							usr.popup2=0
							for(var/image/x in usr.client.images) if(x.icon=='clickers.dmi')
								del(x)
								break
							switch(usr.viewingtestness)
								if(1) usr.loc=locate(100,100,1)
								if(2) usr.loc=locate(102,149,1)
								if(3) usr.loc=locate(42,101,1)
								if(4) usr.loc=locate(150,100,1)
								if(5) usr.loc=locate(87,49,1)
							usr.viewingtestness=0
							spawn(3000) if(usr) usr.travelling=0
						if("Cancel")
							usr.client.eye=usr
							usr.client.perspective=EYE_PERSPECTIVE
							usr.viewingtestness=0
							usr.popup2=0
							for(var/image/x in usr.client.images) if(x.icon=='clickers.dmi')
								del(x)
								break
						if("No") usr.popup2=0
					usr.testnessmoving=0

obj/mover
	density=0
	New()
		..()
		spawn(15) if(src) del(src)
obj/requiems
	icon='requiem.dmi'
	lava
		icon_state="alava"
	water
		icon_state="awater"
	sand
		icon_state="asand"
	swamp
		icon_state="aswamp"
	Click()
		if(src.used)return
		src.used=1
		flick("[src.icon_state]effect",src)
		spawn(8) if(src) src.used=0
		switch(src.icon_state)
			if("lava")
				//var/sound/S=sound('lava.wav')
				if(!usr.sounds.Find("lava"))
					usr.sounds+="lava"
					//usr<<sound(S,repeat=1,channel=2)
					src.icon_state="lava"
				else
					src.icon_state="alava"
					usr.sounds-="lava"
					//usr<<sound(null,channel=2)
			if("water")
				//var/sound/S=sound('water.wav')
				if(!usr.sounds.Find("water"))
					usr.sounds+="water"
					//usr<<sound(S,repeat=1,channel=3)
					src.icon_state="water"
				else
					src.icon_state="awater"
					usr.sounds-="water"
					//usr<<sound(null,channel=3)
			if("sand")
				//var/sound/S=sound('sand.wav')
				if(!usr.sounds.Find("sand"))
					usr.sounds+="sand"
					//usr<<sound(S,repeat=1,channel=4)
					src.icon_state="sand"
				else
					src.icon_state="asand"
					usr.sounds-="sand"
					//usr<<sound(null,channel=4)
			if("swamp")
				//var/sound/S=sound('swamp.wav')
				if(!usr.sounds.Find("swamp"))
					usr.sounds+="swamp"
					//usr<<sound(S,repeat=1,channel=5)
					src.icon_state="swamp"
				else
					src.icon_state="aswamp"
					usr.sounds-="swamp"
					//usr<<sound(null,channel=5)

obj/targetpractice
	icon='contarget.dmi'
	icon_state="1"
	New()
		..()
		src.startloc=list(src.x,src.y,src.z)
	TargetF
		name = "Green Target"
		icon_state="3"
		Move_Delay=4
	TargetM
		name = "Blue Target"
		icon_state="2"
		Move_Delay=3
	TargetB
		name = "Red Target"
		icon_state="1"
		Move_Delay=2
	TargetG
		name = "Gold Target"
		icon_state="4"
		Move_Delay=2
obj
	TargetBullet
		name = "Red Target"
		icon='shakkahou.dmi'
		icon_state="Bullet"
		density=1
		Move_Delay=0
		New()
			..()
			spawn(7) if(src) del(src)
		Bump(A)
			if(istype(A,/turf/)) del(src)
			if(isobj(A))
				var
					mob/M=src.owner
					obj/O=A
				if(istype(O,/obj/targetpractice/))
					if(M.targetshooting)
						src.loc=locate(O.x,O.y,O.z)
						O.invisibility=3
						O.density=0
						walk(O,0)
						O.loc=locate(O.startloc[1],O.startloc[2],O.startloc[3])
						M<<"You've hit the [O.name] for [O.name=="Gold Target"?"\yellow 20":O.name=="Red Target"?"\red 10":O.name=="Blue Target"?"\blue 5":O.name=="Green Target"?"\green 1":""] \white points. ([M.shotsfired]/10)"
						M.targetpoints+=(O.name=="Gold Target"?20:O.name=="Red Target"?10:O.name=="Blue Target"?5:O.name=="Green Target"?1:0)
						if(M.targetpoints>=100)
							M.targetshooting=0
							M<<"Finished! You've earned [usr.targetpoints]/100 points."
							M.shotsfired=0
							M.loc=locate(M.x,M.y-3,M.z)
							M<<"Perfect score! You've won [minigameyen] yen!"
							M.yen+=minigameyen
							minigameyen=1000
							M.targetpoints=0
							TargetShooter=0
							for(var/obj/targetpractice/T in world)
								walk(T,0)
								spawn(3) if(T)
									T.invisibility=0
									T.density=1
									T.loc=locate(T.startloc[1],T.startloc[2],T.startloc[3])
									if(istype(T,/obj/targetpractice/TargetG)) T.icon_state="4"
					else del(src)
obj
	TargetShooter
		name = "Artifical Kidou: Shakkahou"
		icon='contarget.dmi'
		icon_state="shooter"
		density=1
		verb/Use()
			set src in oview(1)
			if(usr.targetshooting)
				if(usr.shotsfired<=9)
					var/obj/TargetBullet/TB=new(locate(usr.x,usr.y+1,usr.z))
					TB.owner=usr
					walk(TB,NORTH)
					usr.shotsfired++
				else
					usr<<"Finished! You've earned [usr.targetpoints]/100 points."
					usr.shotsfired=0
					usr.loc=locate(usr.x,usr.y-3,usr.z)
					usr.targetshooting=0
					TargetShooter=0
					for(var/obj/targetpractice/T in world)
						walk(T,0)
						spawn(3) if(T)
							T.invisibility=0
							T.density=1
							T.loc=locate(T.startloc[1],T.startloc[2],T.startloc[3])
							if(istype(T,/obj/targetpractice/TargetG)) T.icon_state="4"
					if(usr.targetpoints>=100)
						usr<<"Perfect score! You've won [minigameyen] yen!"
						usr.yen+=minigameyen
						minigameyen=1000
						usr.targetpoints=0
						return
					if(usr.targetpoints>85&&usr.targetpoints<100)
						usr<<"Good job! You've won [max(0, round(((15-(100-usr.targetpoints))*minigameyen)/100))] yen!"
						usr.yen+=max(0, round(((15-(100-usr.targetpoints))*minigameyen)/100))
						minigameyen-=max(0, round(((15-(100-usr.targetpoints))*minigameyen)/100))
						if(minigameyen<10) minigameyen=10
					else
						usr<<"Too bad! Better luck next time."
						usr.targetpoints=0
						return
			else return
obj/Medallion
	icon='medallion.dmi'
	density=0
	invisibility=1
	Effect
		Move()
			if(src.icon_state=="EffectQuake"&&!src.trailpause)
				src.dirsav=src.dir
				..()
				var/obj/Medallion/EffectTrail/B=new()
				B.icon_state="EffectQuake"
				B.dir=src.dir
				if(src.dirsav!=src.dir)
					if(src.dirsav==NORTH||src.dir==WEST) B.icon_state="EffectQuakeNW/ES"
					if(src.dirsav==NORTH||src.dir==EAST) B.icon_state="EffectQuakeWS/NE"
					if(src.dirsav==SOUTH|src.dir==WEST) B.icon_state="EffectQuakeEN/SW"
					if(src.dirsav==SOUTH||src.dir==EAST) B.icon_state="EffectQuakeWN/SE"
					if(src.dirsav==WEST||src.dir==NORTH) B.icon_state="EffectQuakeWN/SE"
					if(src.dirsav==WEST||src.dir==SOUTH) B.icon_state="EffectQuakeWS/NE"
					if(src.dirsav==EAST|src.dir==SOUTH) B.icon_state="EffectQuakeNW/ES"
					if(src.dirsav==EAST||src.dir==NORTH) B.icon_state="EffectQuakeEN/SW"
					if(src.dirsav==SOUTH||src.dir==SOUTHEAST) B.icon_state="EffectQuakeSSE/NWN"
					if(src.dirsav==NORTHWEST||src.dir==NORTH) B.icon_state="EffectQuakeSSE/NWN"
					if(src.dirsav==SOUTH||src.dir==SOUTHWEST) B.icon_state="EffectQuakeSSW/NEN"
					if(src.dirsav==NORTHEAST||src.dir==NORTH) B.icon_state="EffectQuakeSSW/NEN"
					if(src.dirsav==SOUTHEAST||src.dir==SOUTH) B.icon_state="EffectQuakeSES/NNW"
					if(src.dirsav==NORTH||src.dir==NORTHWEST) B.icon_state="EffectQuakeSES/NNW"
					if(src.dirsav==SOUTHWEST||src.dir==SOUTH) B.icon_state="EffectQuakeSWS/NNE"
					if(src.dirsav==NORTH||src.dir==NORTHEAST) B.icon_state="EffectQuakeSWS/NNE"
					if(src.dirsav==SOUTHWEST||src.dir==WEST) B.icon_state="EffectQuakeSWW/ENE"
					if(src.dirsav==EAST||src.dir==NORTHEAST) B.icon_state="EffectQuakeSWW/ENE"
					if(src.dirsav==EAST||src.dir==SOUTHEAST) B.icon_state="EffectQuakeESE/NWW"
					if(src.dirsav==NORTHWEST||src.dir==WEST) B.icon_state="EffectQuakeESE/NWW"
					if(src.dirsav==SOUTHEAST||src.dir==EAST) B.icon_state="EffectQuakeSEE/WNW"
					if(src.dirsav==WEST||src.dir==NORTHWEST) B.icon_state="EffectQuakeSEE/WNW"
					if(src.dirsav==WEST||src.dir==SOUTHEAST) B.icon_state="EffectQuakeWSE/NWE"
					if(src.dirsav==NORTHWEST||src.dir==EAST) B.icon_state="EffectQuakeWSE/NWE"
				if(src.dir == NORTH) B.loc=locate(src.x,src.y-1,src.z)
				if(src.dir == SOUTH) B.loc=locate(src.x,src.y+1,src.z)
				if(src.dir == WEST) B.loc=locate(src.x+1,src.y,src.z)
				if(src.dir == EAST) B.loc=locate(src.x-1,src.y,src.z)
				if(src.dir == NORTHWEST) B.loc=locate(src.x+1,src.y-1,src.z)
				if(src.dir == SOUTHWEST) B.loc=locate(src.x+1,src.y+1,src.z)
				if(src.dir == NORTHEAST) B.loc=locate(src.x-1,src.y-1,src.z)
				if(src.dir == SOUTHEAST) B.loc=locate(src.x-1,src.y+1,src.z)
			else
				..()
				if(src.trailpause)
					src.trailpause=0
					return
	EffectTrail
		layer=99
		New()
			..()
			spawn(20) if(src) del(src)
	Bombos
		name="Medallion: Bombos"
		icon_state="Bombos"
	Ether
		name="Medallion: Ether"
		icon_state="Ether"
	Quake
		name="Medallion: Quake"
		icon_state="Quake"
	Click()
		if(usr.Frozen||usr.usingmedallion) return
		if(src.icon_state=="Bombos"||src.icon_state=="Ether"||src.icon_state=="Quake")
			if((src.icon_state=="Bombos"&&usr.hasclothes["bombos"]==0)||(src.icon_state=="Ether"&&usr.hasclothes["ether"]==0)||(src.icon_state=="Quake"&&usr.hasclothes["quake"]==0)) return
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
				if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] has unleashed the Medallion: [src.icon_state]!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] has unleashed the Medallion: [src.icon_state]!", "OutputPane.battleoutput")
			var/obj/Medallion/Effect/E=new(usr.loc)
			E.pixel_y=24
			E.icon_state="Spawn[src.icon_state]"
			usr.Frozen=1
			usr.usingmedallion=1
			usr.dir=SOUTH
			if(src.icon_state!="Quake") usr.icon_state="Rest"
			spawn((src.icon_state=="Bombos"?60:src.icon_state=="Ether"?40:src.icon_state=="Quake"?45:30)) if(usr)
				if(E) del(E)
				usr.Frozen=0
				usr.usingmedallion=0
				usr.icon_state=""
			if(src.icon_state=="Bombos"&&usr.hasclothes["bombos"]==1)
				var
					damage=usr.reiatsu
					timer=56
					list/explosions=list()
				for(var/turf/T in view(usr)) explosions+=T
				while(timer)
					var
						turf/A=pick(explosions)
						obj/Medallion/Effect/B=new(A)
					explosions-=A
					B.icon_state="EffectBombos"
					spawn(8) if(B) del(B)
					spawn(4) if(usr&&B)
						for(var/mob/M in view(1,B))
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(M==usr||(M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
								spawn() if(M) M.barupdate(usr);usr.barupdate(M)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Bombos for [round(damage-((M.Mreiryoku+M.reiryokuupgrade)/10))] damage!"
								if(M) if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)M.stam-=round(damage-((M.Mreiryoku+M.reiryokuupgrade)/10))
								if(M.stam <= 0) M.Death(usr)
							else if(istype(M,/mob/enemies/survivalmobs))
								M.hitpoints-=1
								M.explode()
								if(M.hitpoints<=0) M.Death(usr)
					timer--
					sleep(1)
			if(src.icon_state=="Ether"&&usr.hasclothes["ether"]==1)
				for(var/area/outside/O in range(usr))
					O.overlays+='ethereffect.dmi'
					spawn(27) if(O) O.overlays-='ethereffect.dmi'
				var
					timer=6
					angle=pick(-45,45)
				while(timer)
					var/obj/rai/Raikouhoubottom/R=new()
					R.loc=locate(usr.x,min(200,(usr.y+timer)),usr.z)
					flick("bolt",R)
					spawn(8) if(R) del(R)
					timer--
					sleep(1)
				usr.LvlUp()
				timer=8
				spawn(24) if(usr)
					for(var/mob/M in oview(usr))
						view(M)<<"[M] has been hit by [usr]'s Ether!"
						M.Paralyze(75)
						M.ethereffect()
				while(timer)
					var/obj/Medallion/Effect/B=new(usr.loc)
					B.icon_state="EffectEther"
					B.layer=99
					if(B&&usr) B.loc=usr.loc
					walk(B,turn(B.dir,(angle*timer)),1)
					spawn(1) if(usr&&B) B.shuriwalk(angle)
					timer--
					sleep(0)
			if(src.icon_state=="Quake"&&usr.hasclothes["quake"]==1)
				var
					timer=4
					ndir=pick(-90,90)
				var/obj/swordeffect/O=new(usr.loc)
				O.icon_state="punch"
				while(timer)
					usr.dir=turn(usr.dir,ndir)
					O.dir=turn(O.dir,ndir)
					timer--
					if(!timer) break
					flick("punch",usr)
					sleep(4)
				timer=10
				while(timer)
					if(!timer) break
					if(timer>5)
						usr.pixel_y=(usr.pixel_y+3)
						O.pixel_y=(O.pixel_y+3)
						O.icon_state="up"
					else

						usr.pixel_y=(usr.pixel_y-3)
						O.pixel_y=(O.pixel_y-3)
						O.icon_state="down"
					timer--
					sleep(1)
				for(var/mob/M in range(usr)) if(!M.NPC&&M!=usr&&M.icon!='soulfemale.dmi'&&M.icon!='soulmale.dmi')
					var/obj/Medallion/Effect/B=new(usr.loc)
					B.owner=usr
					B.target=M
					B.trailpause=1
					B.dir=src.dir
					B.icon_state="EffectQuake"
					spawn() B.quakewalk(M)
obj/swordeffect
	name=""
	icon='swordeffect.dmi'
	layer=99
	New()
		..()
		spawn(45) if(src) del(src)
obj/fireworks
	name=""
	layer=MOB_LAYER+102
	pixel_y=10
	New()
		..()
		icon=pick('fireworks.dmi','fireworks2.dmi')
		pixel_y=pick(11,13)
		flick("launch",src)
		spawn(30) if(src) del(src)
obj/fireworklauncher
	name=""
	icon='fireworklauncher.dmi'
	layer=MOB_LAYER+101
	pixel_x=-16
obj/cfireworklauncher
	name="Fireworks"
	icon='fireworklauncher.dmi'
	Click()
		if(usr.Frozen||usr.stunned||usr.hasclothes["fireworklauncher"]==0) return
		usr.hasclothes["fireworklauncher"]=0
		var
			list/space=list(-30,-28,-26,-24,-22,-20,-18,-16,-14,-12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28)
			replay=100
		var/obj/fireworklauncher/L=new(usr.loc)
		while(replay)
			var/obj/fireworks/F=new()
			F.pixel_x=pick(space)
			F.dir=NORTH
			F.loc=L.loc
			spawn(4) if(F)
				walk(F,NORTH,2)
				spawn(rand(8,14)) if(F)
					walk(F,0)
					F.pixel_y=pick(space)
					F.icon_state="explode"
			replay--
			sleep(rand(2,6))
		spawn(20) if(L) del(L)
obj/fireworkgun
	name = "Firework Gun"
	icon = 'ururugun3.dmi'
	NV="Wear"
	worn = 0
	Click()
		if(usr.IShollow&&!usr.isarrancar)
			usr<<"You cannot wear clothing! Maybe sometime in the future you may..."
			return
		if(usr.hasclothes["fireworkgun"]==1)
			if(usr.wearingclothes["fireworkgun"]==1)
				usr.overlays -= 'ururugun3.dmi'
				usr << "You remove the [src.name]."
				usr.wearingclothes["fireworkgun"]=0
			else
				usr.wearingclothes["fireworkgun"]=1
				usr.overlays+='ururugun3.dmi'
				usr << "You wear the [src.name]."