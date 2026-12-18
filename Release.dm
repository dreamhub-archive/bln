/*
--Table of Contents
-Regular Shikai
-Zaraki Shikai
-Byakuya Shikai
-Byakuya Bankai(s)
-Regular Bankai
-Resurreccion
-Sado: First Arm
-Sado: Second Arm
-Quincy: Bow
-Inoue: Fairies
-Weaponist: Rage
-Vaizard: Mask
*/

/*Regular Shikai*/
mob/proc/UndoRelease()
	if(src.inrelease&&src.ISinoue)
		if(src.usingkesshun)
			for(var/mob/orihime/trilink/K in src.fairies) if(K&&K.owner==src) del(K)
			for(var/obj/fairies/Fairy2/F2 in src.fairies) if(F2&&F2.owner==src) F2.invisibility=0
			for(var/obj/fairies/Fairy3/F3 in src.fairies) if(F3&&F3.owner==src) F3.invisibility=0
			for(var/obj/fairies/Fairy5/F5 in src.fairies) if(F5&&F5.owner==src) F5.invisibility=0
			src.usingkesshun=0
			src.bloodmistU=0
			src<<"You stop Santen Kesshun."
			src.randomhit=2
			src.kesshundoing=0
		if(src.strength>src.Mstrength) src.strength=src.Mstrength
		if(src.stam>src.Mstam) src.stam=src.Mstam
		src.inrelease=0
		src.attackspeed=11
		src<<"You end your release."
		for(var/obj/O in world) if(O.owner==src) del(O)
		if(src.viewstat!=5&&!src.statdly) src.Stats2()
		src.shikaicool=1
		spawn(300) if(src) src.shikaicool=0
	if(src.bowwield)
		src.bowwield=0
		src.strafe=0
		src.icon_state=""
		src.attackspeed=11
		src.reiryokuupgrade=0
		src.reiatsu=src.Mreiatsu
		src.overlays-='QuincyBow1H.dmi'
		src.overlays-='QuincyBow1D.dmi'
		src.overlays-='QuincyBow1V.dmi'
		src.overlays-='QuincyBow2H.dmi'
		src.overlays-='QuincyBow2D.dmi'
		if(src.bowstyle==1&&src.finalbow)
			var/icon/Q=new('final bow.dmi')
			Q.icon+="[src.color_bow]"
			src.overlays-=Q
			del(Q)
		if(src.bowstyle==2&&src.finalbow)
			var/icon/Q=new('final bowD.dmi')
			Q.icon+="[src.color_bow]"
			src.overlays-=Q
			del(Q)
		if(src.bowstyle==3&&src.finalbow)
			var/icon/Q=new('final bowH.dmi')
			Q.icon+="[src.color_bow]"
			src.overlays-=Q
			del(Q)
		if(src.bowstyle==1&&!src.finalbow)
			var/icon/Q=new('QuincyBow2V.dmi')
			Q.icon+="[src.color_bow]"
			src.overlays-=Q
			del(Q)
		if(src.bowstyle==2&&!src.finalbow)
			var/icon/Q=new('QuincyBow2D.dmi')
			Q.icon+="[src.color_bow]"
			src.overlays-=Q
			del(Q)
		if(src.bowstyle==3&&!src.finalbow)
			var/icon/Q=new('QuincyBow2H.dmi')
			Q.icon+="[src.color_bow]"
			src.overlays-=Q
			del(Q)
		src.overlays-='QuincyBow2V.dmi'
		src.overlays-='QuincyBow1H.dmi'
		src.overlays-='QuincyBow1D.dmi'
		src.overlays-='QuincyBow1V.dmi'
		src.overlays-='QuincyBow2H.dmi'
		src.overlays-='QuincyBowFFV.dmi'
		src.overlays-='QuincyBowFFV.dmi'
		src.overlays-='QuincyBow2D.dmi'
		src.overlays-='QuincyBowFFVD.dmi'
		src.overlays-='QuincyBowFFVH.dmi'
		src.overlays-='QuincyBow2V.dmi'
		src.overlays -= 'final bow.dmi'
		src.doing=1
		spawn(30) src.doing=0
	if(src.ISsado&&src.inrelease&&!src.inreleasediablo)
		if(src.strength>src.Mstrength) src.strength=src.Mstrength
		if(src.stam>src.Mstam) src.stam=src.Mstam
		src.inrelease=0
		if(src.defense>src.Mdefense) src.defense=src.Mdefense
		src<<"You end your release."
		src.overlays-='Sado Arm.dmi'
		src.overlays-='Sado Arm.dmi'
		src.overlays-='Sado2 Arm.dmi'
		src.overlays-='eldirecto.dmi'
		src.overlays-='Sado2 Arm.dmi'
		var/icon/Q1=new('Sado Arm.dmi')
		Q1.icon+="[src.color_arm]"
		src.overlays-=Q1
		src.attackspeed=11
		var/icon/Q3=new('diablo.dmi')
		Q3.icon+="[src.color_arm]"
		src.overlays-=Q3
		var/icon/OO=new('Sado Shield.dmi')
		OO.icon+="[src.color_arm]"
		src.overlays-=OO
		var/icon/Q4=new('Sado2 Arm.dmi')
		Q4.icon+="[src.color_arm]"
		src.overlays-=Q4
		src.overlays-='diablo.dmi'
		src.overlays-='diablo.dmi'
		if(src.viewstat!=5&&!src.statdly) src.Stats2()
		del(Q1)
		del(OO)
		del(Q3)
		del(Q4)
		src.shikaicool=1
		spawn(300) if(src.shikaicool) src.shikaicool=0
		if(src.inreleasediablo)
			src.bankaicool=1
			spawn(3000) if(src.bankaicool) src.bankaicool=0
		src.inreleasediablo=0
	if(src.inshikai&&src.ISshinigami&&!src.kenpachi&&!src.byakuya)
		if(src.bloodmistU&&src.urahara)
			for(var/obj/shikai/urahara/K in world) if(K&&K.owner==src)spawn()
				flick("del",K)
				sleep(4)
				del(K)
			src.Frozen=0
			src.bloodmistU=0
			src.inshield=0
		if(src.strength>src.Mstrength) src.strength=src.Mstrength
		if(src.reiryoku>src.Mreiryoku) src.reiryoku=src.Mreiryoku
		if(src.stam>src.Mstam) src.stam=src.Mstam
		src.reiryokuupgrade=0
		src.inshikai=0
		src.inbankai=0
		src.attackspeed=11
		src.bankaiout=0
		src<<"You end your release."
		src.overlays-='Z_Wabasuke.dmi'
		src.projectileabsorbs=0
		var/obj/shikai/ShunsuiMiddle/S = new()
		src.underlays-=S
		del(S)
		src.overlays-='Z_Wabasuke.dmi'
		src.overlays-='kaien.dmi'
		src.overlays-='Z_Tobiume.dmi'
		src.overlays-='Zanpaktou.dmi'
		src.overlays-='ZanpaktouL.dmi'
		src.overlays-='Z_Yumichika.dmi'
		for(var/obj/O in world) if(O.owner==src) del(O)
		src.overlays-='kaien.dmi'
		src.overlays-='kaien.dmi'
		src.overlays-='Z_Yumichika.dmi'
		src.overlays-='UkitakeShikaiFinal.dmi'
		src.overlays-='UkitakeShikaiFinal.dmi'
		src.overlays-='Zanpaktou.dmi'
		src.overlays-='ZanpaktouL.dmi'
		src.overlays-='RyuujinJakka.dmi'
		src.overlays-='RyuujinJakka2.dmi'
		src.overlays-='kaien.dmi'
		if(src.jakka)
			var/obj/commander/AuraMid/QQQ = new
			if(src.ckey=="hiameratsu") QQQ.icon_state="2"
			src.overlays -= QQQ
		for(var/obj/shikai/urahara/K in world) if(K&&K.owner==src) del(K)
		if(src.bloodmistU)
			src.Frozen=0
			src.bloodmistU=0
			spawn(20) src.inshield=0
		src.invisibility=1
		src.inluminosity=0
		src.doingshit=0
		if(src.defense>src.Mdefense) src.defense=src.Mdefense
		src.overlays-='Ikkaku Bankai3.dmi'
		for(var/obj/Bankai/MayuriBottomRight/MB in world) if(MB.owner==src) del(MB)
		src.underlays-='ikkakubankai1.dmi'
		src.overlays-='Zanpaktou.dmi'
		src.overlays-='Z_Tobiume.dmi'
		src.overlays-='MayuriShikai.dmi'
		for(var/obj/spinblade/S1 in src.shuriken) if(S1)
			if(S1.owner==src) del(S1)
		src.overlays-='MayuriShikai.dmi'
		src.overlays-='hoozookimaru.dmi'
		src.overlays-='Z_Niigasumi.dmi'
		src.overlays-='Z_Niigasumi.dmi'
		src.overlays-='Z_Urahara.dmi'
		src.icon_state=""
		src.overlays-='Z_Toushirou.dmi'
		src.overlays-='Z_Urahara.dmi'
		src.overlays-='Z_Toushirou.dmi'
		src.overlays-='tousen.dmi'
		if(src.reiatsu>src.Mreiatsu) src.reiatsu=src.Mreiatsu
		if(src.defense>src.Mdefense) src.defense=src.Mdefense
		src.overlays-='tousen.dmi'
		src.overlays-='Shunsui-swords.dmi'
		src.overlays-='hoozookimaru.dmi'
		src.overlays-='hoozookimaru.dmi'
		src.overlays-='rukiarelease.dmi'
		src.overlays-='rukiarelease.dmi'
		src.overlays-=/obj/Z_Zabimaru
		src.overlays-='Z_Shinsou.dmi'
		src.overlays-='Z_Rukia.dmi'
		src.color=""
		src.overlays-='Z_Rukia.dmi'
		src.overlays-='Z_Shinsou.dmi'
		src.overlays-=/obj/Z_Zabimaru
		src.overlays-=/obj/Bankai/Toushiback
		src.underlays=list()
		src.overlays-='tensa.dmi'
		src.overlays-='tensa.dmi'
		src.overlays-='Zanpaktou.dmi'
		src.overlays-='Floor Effect.dmi'
		src.overlays+='Zanpaktou.dmi'
		if(src.ukitake||src.shunsui) src.overlays+='ZanpaktouL.dmi'
		if(src.invaizard&&src.vaiboosted)
			if(src.mask==1) src.strength+=round(((src.Mstrength*1.1)-src.Mstrength))
			if(src.mask==2) src.defense+=round(((src.Mdefense*1.1)-src.Mdefense))
			if(src.mask==3) src.reiatsu+=round(((src.Mreiatsu*1.1)-src.Mreiatsu))
			if(src.mask==4) src.reiryokuupgrade+=round(((src.Mreiryoku*1.1)-src.Mreiryoku))
		src.shikaicool=1
		spawn(300) if(src) src.shikaicool=0
/*Hougyku Power*/
mob/proc/HougyokuPower()
	src<<"<b><font color=red size=1>You feel the power of the hougyoku circulate as it infuses into you.."
	var/list/savedoverlays=src.overlays.Copy()
	src.overlays.Cut()
	src.overlays+='HougAttatch.dmi'
	src.overlays+=savedoverlays
	src.hougpower=7200
	while(src.hougpower)
		src.strength=(src.Mstrength*2)
		src.defense=(src.Mdefense*2)
		src.reiatsu=(src.Mreiatsu*2)
		src.reiryokuupgrade=(src.Mreiryoku*2)
		src.attackspeed=5
		src.inhyren=1
		if(src.fatigue&&prob(10)) src.fatigue--
		src.hougpower--
		sleep(10)
	src.overlays-='HougAttatch.dmi'
	src.strength=(src.Mstrength)
	src.defense=(src.Mdefense)
	src.reiatsu=(src.Mreiatsu)
	src.reiryokuupgrade=0
	src.attackspeed=11
	src.inhyren=0
/*Regular Shikai*/
mob/Shikai/verb
	BaseShikai()
		set name="Shikai"
		set category=null
		if(usr.animating||usr.inyoruichichallenge||usr.hougpower||usr.tubehit) return
		if(usr.inbankai)
			usr<<"Undo bankai with bankai."
			return
		if(usr.inshikai&&!usr.bloodmistU)
			if(usr.inbankai)
				usr<<"Cannot do this in bankai."
				return
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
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
			usr.attackspeed=11
			usr.bankaiout=0
			usr<<"You end your release."
			usr.overlays-='Z_Wabasuke.dmi'
			usr.projectileabsorbs=0
			var/obj/shikai/ShunsuiMiddle/S = new()
			usr.underlays-=S
			del(S)
			usr.overlays-='Z_Wabasuke.dmi'
			usr.overlays-='kaien.dmi'
			usr.overlays-='Z_Tobiume.dmi'
			usr.overlays-='Zanpaktou.dmi'
			usr.overlays-='ZanpaktouL.dmi'
			usr.overlays-='Z_Yumichika.dmi'
			for(var/obj/O in world) if(O.owner==usr) del(O)
			usr.overlays-='kaien.dmi'
			usr.overlays-='kaien.dmi'
			usr.overlays-='Z_Yumichika.dmi'
			usr.overlays-='UkitakeShikaiFinal.dmi'
			usr.overlays-='UkitakeShikaiFinal.dmi'
			usr.overlays-='Zanpaktou.dmi'
			usr.overlays-='ZanpaktouL.dmi'
			usr.overlays-='RyuujinJakka.dmi'
			usr.overlays-='RyuujinJakka2.dmi'
			usr.overlays-='kaien.dmi'
			if(usr.jakka)
				var/obj/commander/AuraMid/QQQ =new()
				if(usr.ckey=="hiameratsu") QQQ.icon_state="2"
				usr.overlays -= QQQ
				del(QQQ)
			for(var/obj/shikai/urahara/K in world) if(K&&K.owner==usr) del(K)
			if(usr.bloodmistU)
				usr.Frozen=0
				usr.bloodmistU=0
				spawn(20) usr.inshield=0
			usr.invisibility=1
			usr.inluminosity=0
			usr.doingshit=0
			usr.overlays-='Ikkaku Bankai3.dmi'
			for(var/obj/Bankai/MayuriBottomRight/MB in world) if(MB.owner==usr) del(MB)
			usr.underlays-='ikkakubankai1.dmi'
			usr.overlays-='Zanpaktou.dmi'
			usr.overlays-='Z_Tobiume.dmi'
			usr.overlays-='MayuriShikai.dmi'
			for(var/obj/spinblade/S1 in usr.shuriken) if(S1)
				if(S1.owner==usr) del(S1)
			usr.overlays-='MayuriShikai.dmi'
			usr.overlays-='hoozookimaru.dmi'
			usr.overlays-='Z_Niigasumi.dmi'
			usr.overlays-='Z_Niigasumi.dmi'
			usr.overlays-='Z_Urahara.dmi'
			usr.icon_state=""
			usr.overlays-='Z_Toushirou.dmi'
			usr.overlays-='Z_Urahara.dmi'
			usr.overlays-='Z_Toushirou.dmi'
			usr.overlays-='tousen.dmi'
			usr.overlays-='tousen.dmi'
			usr.overlays-='Shunsui-swords.dmi'
			usr.overlays-='hoozookimaru.dmi'
			usr.overlays-='hoozookimaru.dmi'
			usr.overlays-='rukiarelease.dmi'
			usr.overlays-='rukiarelease.dmi'
			usr.overlays-=/obj/Z_Zabimaru
			usr.overlays-='Z_Shinsou.dmi'
			usr.overlays-='Z_Rukia.dmi'
			usr.color=""
			usr.overlays-='Z_Rukia.dmi'
			usr.overlays-='Z_Shinsou.dmi'
			usr.overlays-=/obj/Z_Zabimaru
			usr.overlays-=/obj/Bankai/Toushiback
			usr.underlays=list()
			usr.overlays-='tensa.dmi'
			usr.overlays-='tensa.dmi'
			usr.overlays-='Zanpaktou.dmi'
			usr.overlays-='Floor Effect.dmi'
			usr.overlays+='Zanpaktou.dmi'
			if(usr.ukitake||usr.shunsui) usr.overlays+='ZanpaktouL.dmi'
			usr.spinbladeout=0
			usr.doing=1
			usr.shikaicool=1
			spawn(300) if(usr) usr.shikaicool=0
			sleep(40)
			usr.doing=0
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.safe) return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one"
			return
		if(usr.pilldelay==2)
			usr<<"Wait until the pills effects subside."
			return
		if(usr.hasgoneshikai||usr.inshunkou) return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.animating)
			usr<<"You cannot use Shikai just yet. Wait."
			return
		if(usr.goingbankai) return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(!usr.inshikai&&!usr.inbankai)
			usr.animating=1
			sleep(13)
			usr.animating=0
			usr.goingbankai=1
			if(!usr.ichigo) for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
				if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: [usr.swordcry], [usr.swordname]!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: [usr.swordcry], [usr.swordname]!", "OutputPane.battleoutput")
			usr.strength+=round(usr.Mstrength*(usr.power==3?1.5:usr.power==2?1.4:usr.power==1?1.3:usr.power==0?1.2:1.2)-usr.Mstrength)
			if(usr.shikaiclass=="Ability")
				if(usr.squadnum!="8") usr.reiryokuupgrade+=((usr.Mreiryoku*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1))-usr.Mreiryoku)
				else usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:usr.ability==0?1.2:1.2))-usr.Mreiryoku)
			if(usr.shikaiclass=="Power") usr.reiatsu+=round(usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1)-usr.Mreiatsu)
			if(usr.shikaiclass=="Speed") usr.defense+=round(usr.Mdefense*(usr.speed==3?1.4:usr.speed==2?1.3:usr.speed==1?1.2:usr.speed==0?1.1:1.1)-usr.Mdefense)
			if(usr.squadnum=="8"&&usr.shikaiclass!="Ability") usr.reiryokuupgrade+=((usr.Mreiryoku*(usr.ability==3?1.1:usr.ability==2?1.075:usr.ability==1?1.05:1.025))-usr.Mreiryoku)
			if(!usr.canbuff)
				if(usr.squadnum=="10"&&usr.reiryoku<=usr.reiryoku)
					usr.reiryoku+=round(usr.reiryoku/5)
					usr.canbuff=1
				if(usr.squadnum=="13"&&usr.stam<=usr.Mstam)
					usr.stam+=round(usr.Mstam/6)
					usr.canbuff=1
				if(usr.squadnum=="9"&&usr.fatigue>0)
					usr.fatigue-=20
					usr.canbuff=1
					if(usr.fatigue<0) usr.fatigue=0
				spawn(600) if(usr) usr.canbuff=0
			usr.inshikai=1
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:usr.speed==0?11:11)
			if(usr.yumichika)
				usr<<"Attack people to suck their reiatsu, this is your Shikai ability."
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Z_Yumichika.dmi'
			if(usr.rukia)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Z_Rukia.dmi'
				usr.overlays+='rukiarelease.dmi'
				spawn(60) usr.overlays-='rukiarelease.dmi'
			if(usr.jakka)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				if(usr.ckey=="hiameratsu") usr.overlays+='RyuujinJakka2.dmi'
				else usr.overlays+='RyuujinJakka.dmi'
			if(usr.toushirou)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Z_Toushirou.dmi'
			if(usr.urahara)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Z_Urahara.dmi'
			if(usr.ukitake)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='ZanpaktouL.dmi'
				usr.overlays-='ZanpaktouL.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='UkitakeShikaiFinal.dmi'
			if(usr.kaien)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='kaien.dmi'
			if(usr.mayuri)
				usr.Frozen=1
				flick("Pierce",usr)
				spawn(4)
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays+='MayuriShikai.dmi'
					usr<<"Attack people to either 3 them or paralyze them. The toggle is in the Battle tab, this is your Shikai ability."
			if(usr.ichigo)
				for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
					if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: [usr.swordname]!", "OutputPane.battleoutput")
					else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: [usr.swordname]!", "OutputPane.battleoutput")
				usr.hasclothes["zanpakutou"]=0
				usr.hasclothes["zanpakutouzangetsu"]=1
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+=/obj/Z_Zangetsu
				usr.inshikai=0
				usr.Frozen=0
				usr.hasgoneshikai=1
				return
			if(usr.ichinose)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Z_Niigasumi.dmi'
			if(usr.jiroubou)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				var/obj/spinblade/SpinBlade1/S1=new()
				usr.shuriken.Add(S1)
				S1.loc=usr.loc
				S1.owner=usr
				if(usr.ability>=1)
					var/obj/spinblade/SpinBlade2/S2=new()
					usr.shuriken.Add(S2)
					S2.loc=usr.loc
					S2.owner=usr
				if(usr.ability>=2)
					var/obj/spinblade/SpinBlade3/S3=new()
					usr.shuriken.Add(S3)
					S3.loc=usr.loc
					S3.owner=usr
				if(usr.ability==3)
					var/obj/spinblade/SpinBlade4/S4=new()
					usr.shuriken.Add(S4)
					S4.loc=usr.loc
					S4.owner=usr
				usr.spinbladeout=1
			if(usr.renji)
				usr.Frozen=1
				flick("Howl",usr)
				spawn(4)
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays+=/obj/Z_Zabimaru
			if(usr.gin)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Z_Shinsou.dmi'
			if(usr.ikkaku)
				usr.Frozen=1
				flick("Howl2",usr)
				spawn(4)
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays+='hoozookimaru.dmi'
					usr<<"Your ability is counter attacks, when you are attacked you will automatically retaliate randomly."
			if(usr.shunsui)
				usr.Frozen=1
				usr.icon_state="Sword Stance"
				spawn(30)
					usr.Frozen=0
					if(usr.inshikai)
						switch(rand(1,5))
							if(1)
								usr.color="Red"
								usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
								for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(2)
								usr.color="Blue"
								usr<<"Shunpo doesn't fatigue."
								for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(3)
								usr.color="Green"
								usr<<"Your parry is now one whole second long."
								for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(4)
								usr.color="White"
								usr<<"Melee hits on the back of someone is +25% damage."
								for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(5)
								usr.color="Black"
								usr<<"The Irooni technique has a shorter delay."
								for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays+='Shunsui-swords.dmi'
						var/obj/shikai/ShunsuiMiddle/S = new()
						usr.underlays+=S
						del(S)
			if(usr.kira)
				usr.Frozen=1
				flick("RYH",usr)
				spawn(4)
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays+='Z_Wabasuke.dmi'
					usr<<"Anything that comes in contact with your sword doubles in weight, This is your Shikai ability."
			if(usr.hinamori)
				usr.Frozen=1
				flick("Snap",usr)
				spawn(4)
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays+='Z_Tobiume.dmi'
			if(usr.tousen)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='tousen.dmi'
			if(usr.hyouOUT)
				for(var/obj/shikai/HyourinmaruHead/L in world) if(L&&L.owner==usr) del(L)
				for(var/obj/shikai/HyourinmaruTrail/L in world) if(L&&L.owner==usr) del(L)
				usr.hyouOUT=0
				usr.doing=0
			spawn(10) usr.Frozen=0
			usr.goingbankai=0
			while(usr.inshikai&&!usr.ichigo)
				if(usr.reiryoku<=10)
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
					usr.attackspeed=11
					usr.bankaiout=0
					usr<<"You end your release."
					usr.overlays-='Z_Wabasuke.dmi'
					var/obj/shikai/ShunsuiMiddle/S = new()
					usr.underlays-=S
					del(S)
					usr.overlays-='Z_Wabasuke.dmi'
					usr.overlays-='kaien.dmi'
					usr.overlays-='Z_Tobiume.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Z_Yumichika.dmi'
					usr.overlays-='ZanpaktouL.dmi'
					usr.overlays-='ZanpaktouL.dmi'
					usr.overlays-='kaien.dmi'
					usr.overlays-='kaien.dmi'
					usr.projectileabsorbs=0
					usr.overlays-='Z_Urahara.dmi'
					usr.overlays-='Z_Toushirou.dmi'
					for(var/obj/O in world) if(O.owner==usr) del(O)
					usr.overlays-='Z_Yumichika.dmi'
					usr.overlays-='UkitakeShikaiFinal.dmi'
					usr.overlays-='UkitakeShikaiFinal.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.icon_state=""
					usr.overlays-='RyuujinJakka.dmi'
					usr.overlays-='RyuujinJakka2.dmi'
					usr.overlays-='kaien.dmi'
					if(usr.jakka)
						var/obj/commander/AuraMid/QQQ = new()
						if(usr.ckey=="hiameratsu") QQQ.icon_state="2"
						usr.overlays -= QQQ
						del(QQQ)
					for(var/obj/shikai/urahara/K in world) if(K&&K.owner==usr) del(K)
					if(usr.bloodmistU)
						usr.Frozen=0
						usr.bloodmistU=0
						spawn(20) usr.inshield=0
					usr.invisibility=1
					usr.inluminosity=0
					usr.doingshit=0
					usr.overlays-='Ikkaku Bankai3.dmi'
					for(var/obj/Bankai/MayuriBottomRight/MB in world) if(MB.owner==usr) del(MB)
					usr.underlays-='ikkakubankai1.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Z_Tobiume.dmi'
					usr.overlays-='MayuriShikai.dmi'
					for(var/obj/spinblade/S1 in usr.shuriken) if(S1)
						if(S1.owner==usr) del(S1)
					usr.overlays-='MayuriShikai.dmi'
					usr.overlays-='hoozookimaru.dmi'
					usr.overlays-='Z_Niigasumi.dmi'
					usr.overlays-='Z_Urahara.dmi'
					usr.overlays-='Z_Toushirou.dmi'
					usr.overlays-='Z_Niigasumi.dmi'
					usr.overlays-='tousen.dmi'
					usr.overlays-='tousen.dmi'
					usr.overlays-='Shunsui-swords.dmi'
					usr.overlays-='hoozookimaru.dmi'
					usr.overlays-='hoozookimaru.dmi'
					usr.color=""
					usr.overlays-='rukiarelease.dmi'
					usr.overlays-='rukiarelease.dmi'
					usr.overlays-=/obj/Z_Zabimaru
					usr.overlays-='Z_Shinsou.dmi'
					usr.overlays-='Z_Rukia.dmi'
					usr.overlays-='Z_Rukia.dmi'
					usr.overlays-='Z_Shinsou.dmi'
					usr.overlays-=/obj/Z_Zabimaru
					usr.overlays-=/obj/Bankai/Toushiback
					usr.underlays=list()
					usr.overlays-='tensa.dmi'
					usr.overlays-='tensa.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr.overlays-='Floor Effect.dmi'
					usr.overlays+='Zanpaktou.dmi'
					if(usr.ukitake||usr.shunsui) usr.overlays+='ZanpaktouL.dmi'
					usr.spinbladeout=0
					usr.attackspeed=11
					usr.shikaicool=1
					spawn(300) if(usr) usr.shikaicool=0
					break
				else
					usr.reiryoku-=rand((usr.ability==3?4:usr.ability==2?8:usr.ability==1?12:usr.ability==0?16:16),(usr.ability==3?6:usr.ability==2?10:usr.ability==1?14:usr.ability==0?18:18))
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					sleep(10)
/*Zaraki Shikai Note: .click eyepatch or F7 for Zaraki Bankai*/
mob/Kenpachi/verb
	ReleaseOne()
		set name="Reiatsu Pressure"
		set category=null
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(usr.hougpower||usr.tubehit) return
		if(usr.inshikai||usr.inbankai)
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			usr.reiryokuupgrade=0
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.reiryokuupgrade=0
			if(usr.invaizard&&usr.vaiboosted)
				if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
				if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
				if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
				if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
			if(usr.inbankai)
				usr.inbankai=0
				usr.bankaicool=1
				spawn(3000) if(usr) usr.bankaicool=0
			usr.inshikai=0
			usr.attackspeed=11
			usr.underlays=list()
			usr<<"You end your release."
			usr.underlays-='kenpachiaura.dmi'
			usr.underlays-='kenpachiaura.dmi'
			usr.underlays-='kenpachiaura.dmi'
			usr.doing=1
			usr.inshikai=0
			usr.shikaicool=1
			spawn(600) if(usr) usr.shikaicool=0
			sleep(40)
			usr.doing=0
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.safe||usr.inyoruichichallenge) return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.pilldelay==2)
			usr<<"Wait until the pills effects subside."
			return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.animating)
			usr<<"You cannot use this just yet. Wait."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(!usr.inshikai&&!usr.inbankai)
			usr.animating=1
			sleep(13)
			usr.animating=0
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players&&usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr]'s Reiatsu flows out unimaginably!", "OutputPane.battleoutput")
			usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr]'s Reiatsu flows out unimaginably!", "OutputPane.battleoutput")
			spawn() for(var/mob/M in oview(3,usr))
				if(M.level<usr.level/2)
					usr<<"Your reiatsu stuns [M]."
					M<<"You are stunned by [usr]'s reiatsu."
					M.Move_Delay=5.5
					spawn(100) if(M)
						M.Move_Delay=2
						usr<<"[M]'s stun has worn off."
				else usr<<"You do not phase [M] with your reiatsu."
			usr.inshikai=1
			usr<<"By using the throw action you can do a ranged melee assault two tiles away from the direction you're facing."
			usr.underlays+='kenpachiaura.dmi'
			usr.strength+=round((usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:usr.power==0?1.3:1.3))-usr.Mstrength)
			usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1))-usr.Mreiatsu)
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:usr.speed==0?11:11)
			if(usr.squadnum=="8") usr.reiryokuupgrade+=((usr.Mreiryoku*(usr.ability==3?1.1:usr.ability==2?1.075:usr.ability==1?1.05:1.025))-usr.Mreiryoku)
			usr.reiryoku+=(usr.reiryoku/3)
			if(!usr.canbuff)
				if(usr.squadnum=="10"&&usr.reiryoku<=usr.reiryoku)
					usr.reiryoku+=round(usr.reiryoku/5)
					usr.canbuff=1
				if(usr.squadnum=="13"&&usr.stam<=usr.Mstam)
					usr.stam+=round(usr.Mstam/6)
					usr.canbuff=1
				if(usr.squadnum=="9"&&usr.fatigue>0)
					usr.fatigue-=20
					usr.canbuff=1
					if(usr.fatigue<0) usr.fatigue=0
				spawn(600) if(usr) usr.canbuff=0
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			while(usr.inshikai)
				if(usr.reiryoku<=10)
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
					usr.underlays-='kenpachiaura.dmi'
					usr.underlays-='kenpachiaura.dmi'
					usr<<"You have run out of reiatsu."
					usr.underlays-='kenpachiaura.dmi'
					usr.shikaicool=1
					spawn(600) if(usr) usr.shikaicool=0
					break
				else
					usr.reiryoku-=rand((usr.ability==3?4:usr.ability==2?8:usr.ability==1?12:usr.ability==0?16:16),(usr.ability==3?6:usr.ability==2?10:usr.ability==1?14:usr.ability==0?18:18))
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					sleep(10)
/*Byakuya Shikai*/
mob/Shikai/verb
	Byakuya()
		set name="Chire"
		set category=null
		if(usr.goingshikai||usr.tubehit) return
		if(usr.hougpower) return
		if(usr.inscatter)
			for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
			for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
			usr.inscatter=0
			usr.inbankai=0
			usr.usingsenkei=0
			usr.playback=0
			usr.inkageyoshi=0
			usr.doingplayback=0
			usr.shikaicool=1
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
			spawn(50) if(usr) usr.shikaicool=0
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.shikaicool||usr.goingshikai||usr.inyoruichichallenge) return
		if(!usr.wieldingsword&&!usr.inscatter&&!usr.inkageyoshi&&!usr.usingsenkei&&!usr.inbankai)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.reiryoku<=100)
			usr<<"Not enough reiryoku."
			return
		if(usr.pilldelay==2)
			usr<<"Wait until the pills effects subside."
			return
		if(usr.usingsenkei)
			usr<<"Cannot do this in Senkei."
			return
		if(!usr.inscatter)
			if(prob(usr.shikaiM)&&!usr.inbankai)
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
				for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
				usr.Frozen=1
				usr.goingshikai=1
				usr.doingplayback=0
				if(!usr.canbuff)
					if(usr.squadnum=="10"&&usr.reiryoku<=usr.reiryoku)
						usr.reiryoku+=round(usr.reiryoku/5)
						usr.canbuff=1
					if(usr.squadnum=="13"&&usr.stam<=usr.Mstam)
						usr.stam+=round(usr.Mstam/6)
						usr.canbuff=1
					if(usr.squadnum=="9"&&usr.fatigue>0)
						usr.fatigue-=20
						usr.canbuff=1
						if(usr.fatigue<0) usr.fatigue=0
					spawn(600) if(usr) usr.canbuff=0
				usr.inscatter=1
				flick("Scatter",usr)
				sleep(20)
				usr.Frozen=0
				usr.overlays-='Zanpaktou.dmi'
				usr.icon_state=""
				usr.wieldingsword=0
				var/obj/shikai/byakuya
					K=new()
					J=new()
				usr.petals.Add(K,J)
				K.density=0
				if(K&&usr)
					K.loc=usr.loc
					if(usr.shikaiM<100) switch(rand(1,5)) if(1) usr.shikaiM+=1
					K.owner=usr
					J.owner=usr
					var
						direction=usr.dir
						roar=0
					step(K,direction)
					sleep(1)
					if(K) step(K,direction)
					sleep(1)
					if(K) step(K,direction)
					sleep(1)
					if(K) step(K,direction)
					sleep(1)
					if(K) step(K,direction)
					for(var/mob/M in K.loc)
						roar=1
						break
					K.density=1
					J.loc=K.loc
					view()<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[usr.swordcry], [usr.swordname]!", "OutputPane.battleoutput")
					usr.goingshikai=0
					spawn while(usr.inscatter==1)
						if(usr.reiryoku<=49||usr.inscatter==0||roar)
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
							for(var/obj/shikai/byakuya/K1 in usr.petals) if(K1.owner==usr) del(K1)
							for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
							usr.inscatter=0
							usr.inbankai=0
							usr.usingsenkei=0
							usr.playback=0
							usr.inkageyoshi=0
							usr.shikaicool=1
							usr.overlays+='Zanpaktou.dmi'
							usr.wieldingsword=1
							if(!roar) usr<<"You have run out of reiatsu."
							spawn(50) if(usr) usr.shikaicool=0
							break
						else
							usr.reiryoku-=rand((usr.ability==3?4:usr.ability==2?8:usr.ability==1?12:usr.ability==0?16:16),(usr.ability==3?6:usr.ability==2?10:usr.ability==1?14:usr.ability==0?18:18))
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							sleep(10)
			else
				if(!usr.inbankai)
					for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
					usr.inscatter=0
					usr.doingplayback=0
					usr.shikaicool=1
					spawn(50) if(usr) usr.shikaicool=0
					usr<<"The technique failed!"
				else
					for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
					usr.inscatter=2
					usr.inkageyoshi=0
					usr.doingplayback=0
					usr.usingsenkei=0
					usr.shikaicool=1
					spawn(50) if(usr) usr.shikaicool=0
					view()<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[usr.swordcry].", "OutputPane.battleoutput")
					for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr)
						spawn()
							if(A&&A.icon_state=="Still")
								flick("Scatter",A)
								sleep(16)
								if(A)
									var/obj/shikai/byakuya/B1=new()
									usr.petals.Add(B1)
									B1.loc=A.loc
									B1.owner=usr
									del(A)
					spawn while(usr.inscatter==2)
						if(usr.reiryoku<=51||usr.inscatter==0)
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
							for(var/obj/shikai/byakuya/K1 in usr.petals) if(K1.owner==usr) del(K1)
							for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
							usr.inscatter=0
							usr.inbankai=0
							usr.usingsenkei=0
							usr.playback=0
							usr.inkageyoshi=0
							usr.shikaicool=1
							usr<<"You have run out of reiatsu."
							spawn(50) if(usr) usr.shikaicool=0
							break
						else
							usr.reiryoku-=rand((usr.ability==3?4:usr.ability==2?8:usr.ability==1?12:usr.ability==0?16:16),(usr.ability==3?6:usr.ability==2?10:usr.ability==1?14:usr.ability==0?18:18))
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							sleep(10)
		else
			for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
			for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
			usr.inscatter=0
			usr.inbankai=0
			usr.doingplayback=0
			usr.usingsenkei=0
			usr.inkageyoshi=0
			usr.shikaicool=1
			spawn(50) if(usr) usr.shikaicool=0
/*Byakuya Bankai(s)*/
mob/Bankai/verb
	Kageyoshi()
		set name="Kageyoshi"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.inbankai||usr.inkageyoshi)
			for(var/obj/shikai/byakuya/B in usr.petals) if(B.owner==usr) del(B)
			for(var/obj/bankai/Kageyoshi1/B in world) if(B.owner==usr) del(B)
			usr.inbankai=0
			usr.momentum=0
			usr.inscatter=0
			usr.usingsenkei=0
			usr.kageyoshicool=1
			usr.inkageyoshi=0
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.reiryokuupgrade=0
			if(usr.invaizard&&usr.vaiboosted)
				if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
				if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
				if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
				if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
			spawn(1200) if(usr) usr.kageyoshicool=0
			return
		if(usr.momentum<=69&&usr.squadnum!="7")
			usr<<"You must have over 70% Momentum to use this."
			return
		if(usr.momentum<=54&&usr.squadnum=="7")
			usr<<"You must have over 55% Momentum to use this."
			return
		if(usr.inscatter)
			usr<<"Cannot do this while in shikai."
			return
		if(usr.kageyoshicool)
			usr<<"Wait until the cooldown ends."
			return
		if(usr.pilldelay==2)
			usr<<"Wait until the pills effects subside."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.doing||usr.viewing||usr.gigai||usr.inyoruichichallenge) return
		if(!usr.wieldingsword&&!usr.inbankai)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.reiryoku<=1000)
			usr<<"Not enough reiryoku."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(!usr.inbankai)
			if(prob(usr.bankaiM))
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				usr.doing=1
				usr.momentum=1
				usr.Frozen=1
				usr.animating=1
				sleep(5)
				usr.overlays-='Zanpaktou.dmi'
				usr.icon_state=""
				usr.wieldingsword=0
				sleep(5)
				usr.Frozen=0
				usr.inbankai=1
				var/obj/bankai/Kageyoshi1/A=new()
				var/obj/bankai/Kageyoshi1/B=new()
				var/obj/bankai/Kageyoshi1/C=new()
				var/obj/bankai/Kageyoshi1/D=new()
				var/obj/bankai/Kageyoshi1/E=new()
				var/obj/bankai/Kageyoshi1/F=new()
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				A.loc=locate(max(1,(usr.x-2)),min(200,(usr.y+2)),usr.z)
				B.loc=locate(max(1,(usr.x-2)),usr.y,usr.z)
				C.loc=locate(max(1,(usr.x-2)),max(1,(usr.y-2)),usr.z)
				D.loc=locate(min(200,(usr.x+2)),min(200,(usr.y+2)),usr.z)
				E.loc=locate(min(200,(usr.x+2)),usr.y,usr.z)
				F.loc=locate(min(200,(usr.x+2)),max(1,(usr.y-2)),usr.z)
				if(usr.bankaiM<100) switch(rand(1,5)) if(1) usr.bankaiM+=1
				for(var/obj/bankai/Kageyoshi1/A1 in world) if(A1.owner==usr) spawn()
					flick("Rise",A1)
					sleep(16)
					if(A1) A1.icon_state="Still"
				usr.animating=0
				usr.doing=0
				usr.usingsenkei=0
				usr.inkageyoshi=1
				spawn while(usr.inkageyoshi)
					if(usr.reiryoku<=10)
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
						for(var/obj/shikai/byakuya/K1 in usr.petals) if(K1.owner==usr) del(K1)
						for(var/obj/bankai/Kageyoshi1/Z in world) if(Z.owner==usr) del(Z)
						usr.inscatter=0
						usr.inbankai=0
						usr.usingsenkei=0
						usr.playback=0
						usr.inkageyoshi=0
						usr.kageyoshicool=1
						spawn(1200) if(usr) usr.kageyoshicool=0
						break
					else
						usr.reiryoku-=rand((usr.ability==3?5:usr.ability==2?9:usr.ability==1?13:usr.ability==0?17:17),(usr.ability==3?7:usr.ability==2?11:usr.ability==1?15:usr.ability==0?19:19))
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
						sleep(10)
				view()<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[usr.swordname], Kageyoshi.", "OutputPane.battleoutput")
			else
				usr.doing=1
				spawn(100) usr.doing=0
				usr<<"Your bankai fails."

	Senkei()
		set name="Senkei"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.inbankai&&!usr.inkageyoshi||usr.usingsenkei)
			usr.invisibility=1
			usr.inluminosity=0
			for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
			for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
			usr.inscatter=0
			usr.inbankai=0
			usr.inkageyoshi=0
			usr.doingshit=0
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.reiryokuupgrade=0
			if(usr.invaizard&&usr.vaiboosted)
				if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
				if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
				if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
				if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
			usr.inbankai=0
			usr<<"You end Bankai."
			usr.usingsenkei=0
			usr.overlays-='senkeiover.dmi'
			usr.overlays-='senkeiover.dmi'
			usr.underlays=list()
			usr.overlays-='Floor Effect.dmi'
			usr.overlays-='Floor Effect.dmi'
			usr.momentum=0
			usr.doing=1
			usr.attackspeed=11
			usr.shikaicool=1
			spawn(300) if(usr) usr.shikaicool=0
			sleep(40)
			usr.doing=0
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(!usr.certify2)
			usr<<"You have been stripped of certify two."
			return
		if(usr.goingbankai||usr.inyoruichichallenge) return
		if(usr.bankaicool)
			usr<<"20 second delay in between bankai fails."
			return
		if(usr.inscatter)
			usr<<"You cannot use Bankai while scattered."
			return
		if(usr.pilldelay==2)
			usr<<"Wait until the pills effects subside."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.animating) return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(prob(usr.bankaiM))
			if(usr.inkageyoshi)
				usr.inbankai=1
				if(usr.bankaiM<100) switch(rand(1,2)) if(1) usr.bankaiM+=1
				usr.inshikai=0
				usr.doingsenkei=1
				spawn(10)doingsenkei=0
				usr.usingsenkei=1
				usr.inkageyoshi=0
				for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
				for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
				usr.inscatter=0
				usr.overlays+='Floor Effect.dmi'
				spawn(200) usr.overlays-='Floor Effect.dmi'
				view()<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Senkei.", "OutputPane.battleoutput")
				if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
				if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
				if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
				if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
				if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays+='Zanpaktou.dmi'
				usr.overlays+='senkeiover.dmi'
				usr.icon_state=""
				usr.wieldingsword=1
				usr.strength+=round((usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:usr.power==0?1.3:1.3))-usr.Mstrength)
				if(usr.invaizard&&usr.vaiboosted)
					if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
					if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
					if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
					if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
				usr.attackspeed=5
				usr.momentum=1
				if(usr.reiryoku<usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
				if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
					if(usr.intournament) usr.tournamentstam=1
					usr.stam+=rand((usr.ability==3?3000:usr.ability==2?2000:usr.ability==1?1000:usr.ability==0?500:500),(usr.ability==3?4000:usr.ability==2?3000:usr.ability==1?2000:usr.ability==0?1000:1000))
				while(usr.usingsenkei)
					if(usr.reiryoku<10)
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
						usr.invisibility=1
						for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
						for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
						usr.inscatter=0
						usr.inbankai=0
						usr.inkageyoshi=0
						usr.usingsenkei=0
						usr.doingshit=0
						usr.underlays=list()
						usr.overlays-='senkeiover.dmi'
						usr.overlays-='senkeiover.dmi'
						usr.momentum=1
						usr.overlays-='Floor Effect.dmi'
						usr<<"You have run out of reiatsu."
						break
					else
						usr.reiryoku-=rand((usr.ability==3?5:usr.ability==2?9:usr.ability==1?13:usr.ability==0?17:17),(usr.ability==3?7:usr.ability==2?11:usr.ability==1?15:usr.ability==0?19:19))
						sleep(10)
		else
			switch(rand(1,3)) if(1) usr.bankaiM+=1
			usr.bankaicool=1
			usr<<"Senkei failed!"
			sleep(200)
			usr.bankaicool=0
			usr.usingsenkei=0
/*Regular Bankai*/
mob/Bankai/verb
	BaseBankai()
		set name="Bankai"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.animating||usr.inyoruichichallenge) return
		if(usr.inbankai&&!usr.goingbankai)
			var/stampercent=round(usr.stam*100/usr.Mstam)
			usr.momentum=110-stampercent
			usr.shikaicool=1
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.reiryokuupgrade=0
			if(usr.invaizard&&usr.vaiboosted)
				if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
				if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
				if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
				if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
			spawn(300) if(usr) usr.shikaicool=0
			if(usr.hasBankai)
				usr.bankaicool=1
				spawn(4000) if(usr) usr.bankaicool=0
			usr.invisibility=1
			usr.inluminosity=0
			for(var/obj/Bankai/Komamura/Komamura2/K in world) if(K.owner==usr) del(K)
			usr.doingshit=0
			usr.inbankai=0
			usr<<"You end Bankai."
			usr.overlays-='Z_Wabasuke.dmi'
			usr.overlays-='RyuujinJakka.dmi'
			usr.overlays-='RyuujinJakka2.dmi'
			usr.overlays-='ZanpaktouL.dmi'
			usr.icon_state=""
			usr.overlays-='ZanpaktouL.dmi'
			usr.overlays-='UkitakeShikaiFinal.dmi'
			if(usr.jakka)
				var/obj/commander/AuraMid/QQQ = new
				if(usr.ckey=="hiameratsu") QQQ.icon_state="2"
				usr.overlays -= QQQ
				del(QQQ)
			usr.overlays-='UkitakeShikaiFinal.dmi'
			usr.overlays-='Z_Wabasuke.dmi'
			for(var/obj/O in world) if(O.owner==usr) del(O)
			usr.projectileabsorbs=0
			usr.overlays-='tousen.dmi'
			usr.overlays-='tousen.dmi'
			usr.overlays-='Z_Urahara.dmi'
			usr.overlays-='Z_Toushirou.dmi'
			usr.overlays-='renjicloth.dmi'
			usr.overlays-='Z_Urahara.dmi'
			usr.color=""
			usr.overlays-='Z_Toushirou.dmi'
			for(var/obj/shikai/urahara/K in world) if(K&&K.owner==usr) del(K)
			if(usr.bloodmistU)
				usr.Frozen=0
				usr.bloodmistU=0
				spawn(20) usr.inshield=0
			usr.overlays-=/obj/Z_Zabimaru
			usr.underlays=list()
			usr.overlays-=/obj/Z_Zabimaru
			if(usr.bankaiout) for(var/obj/Bankai/L in world) if(L.owner==usr) del(L)
			usr.client.eye=usr
			usr.overlays-='watching.dmi'
			usr.bankaiout=0
			usr.overlays-='MayuriShikai.dmi'
			usr.overlays-=/obj/Bankai/Toushiback
			usr.overlays-=/obj/Bankai/Toushiback
			usr.overlays-=/obj/Bankai/Toushiback
			usr.overlays-='MayuriShikai.dmi'
			usr.overlays-='HihiouZabimaru.dmi'
			usr.overlays-='Shunsui-swords.dmi'
			usr.overlays-='Shunsui-swords.dmi'
			for(var/obj/spinblade/S in usr.shuriken) if(S.owner==usr) del(S)
			usr.overlays-='HihiouZabimaru.dmi'
			usr.overlays-='kaien.dmi'
			usr.overlays-='kaien.dmi'
			usr.overlays-='tensa.dmi'
			usr.overlays-='tensa.dmi'
			usr.overlays-='Z_Yumichika.dmi'
			usr.overlays-='Z_Yumichika.dmi'
			usr.overlays-='Ikkaku Bankai3.dmi'
			for(var/obj/Bankai/MayuriBottomRight/MB in world) if(MB.owner==usr) del(MB)
			usr.underlays-='ikkakubankai1.dmi'
			usr.overlays-='ichigobankai.dmi'
			usr.overlays-='ichigobankai.dmi'
			if(usr.ichigo)
				usr.overlays=usr.overlaysave
				usr.overlaysave=null
				if(usr.invaizard)
					switch(maskicon)
						if(1) overlays+='Vaizard mask1.dmi'
						if(2) overlays+='ichigomask.dmi'
						if(3) overlays+='Vaizard mask2.dmi'
						if(4) overlays+='Vaizard mask3.dmi'
						if(5) overlays+='Vaizard mask4.dmi'
						if(6) overlays+='Vaizard mask5.dmi'
						if(7) overlays+='Vaizard mask6.dmi'
			for(var/obj/shikai/HyourinmaruHead/L in world) if(L&&L.owner==usr) del(L)
			for(var/obj/shikai/HyourinmaruTrail/L in world) if(L&&L.owner==usr) del(L)
			if(usr.ichigo)
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
			else if(!usr.ichigo)
				usr.overlays+='Zanpaktou.dmi'
				if(usr.ukitake||usr.shunsui) usr.overlays+='ZanpaktouL.dmi'
			usr.overlays-='Floor Effect.dmi'
			usr.overlays-='Floor Effect.dmi'
			usr.momentum=0
			if(usr.tousen) for(var/obj/tousen/TousenBankai/T in world) if(T.TOwner==usr) del(T)
			usr.spinbladeout=0
			usr.attackspeed=11
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one"
			return
		if(!usr.certify2)
			usr<<"You have been stripped of certify two."
			return
		if(usr.pilldelay==2)
			usr<<"Wait until the pills effects subside."
			return
		if(usr.goingbankai||usr.inshunkou) return
		if(usr.bankaicool) return
		if(usr.inscatter)
			usr<<"You cannot use Bankai while scattered."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.bankaicool||usr.animating) return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=100)
			usr<<"Not enough reiryoku."
			return
		if(prob(usr.bankaiM))
			if(!usr.inbankai)
				if(usr.momentum>=60||usr.squadnum=="7"&&usr.momentum>=45)
					usr.goingbankai=1
					usr.dir=SOUTH
					usr.inbankai=1
					if(usr.bankaiM<100) switch(rand(1,2)) if(1) usr.bankaiM+=1
					usr.inshikai=0
					usr.Frozen=1
					usr.underlays+=/obj/BankaiOver
					sleep(2)
					if(usr.renji)
						var/obj/Bankai/baboonsnake0/B=new()
						B.owner=usr
						B.loc=locate(usr.x-2,usr.y-1,usr.z)
					if(!usr.tousen) flick("bankai",usr)
					sleep(31)
					usr.goingbankai=0
					usr.Frozen=0
					usr.overlays-='Z_Wabasuke.dmi'
					usr.overlays-='Z_Wabasuke.dmi'
					usr.overlays-=/obj/Z_Zabimaru
					usr.overlays-='Z_Yumichika.dmi'
					usr.overlays-='Z_Yumichika.dmi'
					usr.overlays-='kaien.dmi'
					usr.overlays-='renjicloth.dmi'
					usr.overlays-='renjicloth.dmi'
					usr.overlays-='MayuriShikai.dmi'
					usr.overlays-='MayuriShikai.dmi'
					usr.overlays-=/obj/Z_Zabimaru
					usr.overlays-='UkitakeShikaiFinal.dmi'
					usr.overlays-='UkitakeShikaiFinal.dmi'
					usr.overlays-='Z_Tobiume.dmi'
					usr.overlays-='Z_Tobiume.dmi'
					usr.overlays-='Shunsui-swords.dmi'
					usr.overlays-='Shunsui-swords.dmi'
					usr.overlays-='RyuujinJakka.dmi'
					usr.overlays-='RyuujinJakka2.dmi'
					usr.overlays-='tensa.dmi'
					usr.overlays-='tousen.dmi'
					usr.overlays-='HihiouZabimaru.dmi'
					if(usr.jiroubou)
						for(var/obj/spinblade/S in usr.shuriken) if(S)
							if(S.owner==usr) del(S)
						var/obj/spinblade/SpinBlade1/S1=new()
						var/obj/spinblade/SpinBlade2/S2=new()
						var/obj/spinblade/SpinBlade3/S3=new()
						var/obj/spinblade/SpinBlade4/S4=new()
						var/obj/spinblade/SpinBlade5/S5=new()
						usr.shuriken.Add(S1)
						usr.shuriken.Add(S2)
						usr.shuriken.Add(S3)
						usr.shuriken.Add(S4)
						usr.shuriken.Add(S5)
						S1.loc=usr.loc
						S2.loc=usr.loc
						S3.loc=usr.loc
						S4.loc=usr.loc
						S5.loc=usr.loc
						S1.owner=usr
						S2.owner=usr
						S3.owner=usr
						S4.owner=usr
						S5.owner=usr
						if(usr.ability>=1)
							var/obj/spinblade/SpinBlade6/S6=new()
							usr.shuriken.Add(S6)
							S6.loc=usr.loc
							S6.owner=usr
						if(usr.ability>=2)
							var/obj/spinblade/SpinBlade7/S7=new()
							usr.shuriken.Add(S7)
							S7.loc=usr.loc
							S7.owner=usr
						if(usr.ability==3)
							var/obj/spinblade/SpinBlade8/S8=new()
							usr.shuriken.Add(S8)
							S8.loc=usr.loc
							S8.owner=usr
						usr.spinbladeout=1
					usr.overlays-=/obj/Bankai/Toushiback
					usr.overlays-=/obj/Bankai/Toushiback
					usr.overlays-=/obj/Bankai/Toushiback
					usr.overlays-='HihiouZabimaru.dmi'
					if(usr.mayuri)
						var/obj/Bankai/MayuriBottomRight/MB=new()
						MB.loc=usr.loc
						step_away(MB,usr)
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						MB.owner=usr
						walk_towards(MB,usr,5)
					if(usr.ikkaku)
						usr.overlays-='hoozookimaru.dmi'
						for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
							if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Ryuumon, [usr.swordname].", "OutputPane.battleoutput")
							else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Ryuumon, [usr.swordname].", "OutputPane.battleoutput")
						usr.overlays+='Ikkaku Bankai3.dmi'
						usr.underlays+='ikkakubankai1.dmi'
					if(!usr.ichigo)
						if(usr.kira)
							usr<<"Your ability is simple, you now target attack delay and move delay of your opponent."
							usr.overlays+='Z_Wabasuke.dmi'
						else if(!usr.ikkaku) usr.overlays+='Zanpaktou.dmi'
					if(usr.ichigo)
						usr.overlays-='Z_Wabasuke.dmi'
						usr.overlays-='Z_Wabasuke.dmi'
						usr.overlays-=/obj/Z_Zabimaru
						usr.overlays-='MayuriShikai.dmi'
						usr.overlays-='MayuriShikai.dmi'
						usr.overlays-=/obj/Z_Zabimaru
						usr.overlays-='Z_Tobiume.dmi'
						usr.overlays-='ichigomask.dmi'
						usr.overlays-='ichigomask.dmi'
						usr.overlays-='Vaizard mask2.dmi'
						usr.overlays-='Vaizard mask2.dmi'
						usr.overlays-='Vaizard mask3.dmi'
						usr.overlays-='Vaizard mask3.dmi'
						usr.overlays-='Vaizard mask4.dmi'
						usr.overlays-='Vaizard mask4.dmi'
						usr.overlays-='Vaizard mask5.dmi'
						usr.overlays-='Vaizard mask5.dmi'
						usr.overlays-='Vaizard mask1.dmi'
						usr.overlays-='Vaizard mask1.dmi'
						usr.overlays-='HihiouZabimaru.dmi'
						usr.overlays-='Z_Tobiume.dmi'
						usr.overlays-='renjicloth.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-=/obj/Z_Zangetsu
						usr.overlays-='HihiouZabimaru.dmi'
						usr.overlaysave = usr.overlays.Copy()
						usr.overlays = usr.overlays.Remove(usr.overlays)
						usr.overlays+='ichigobankai.dmi'
						usr.overlays+='tensa.dmi'
						if(usr.redteam) usr.overlays+=image('redtag.dmi',icon_state="[usr.level>=1400?"god":"normal"]")
						if(usr.blueteam) usr.overlays-=image('bluetag.dmi',icon_state="[usr.level>=1400?"god":"normal"]")
						if(usr.redflag) usr.overlays+='redflagtag.dmi'
						if(usr.blueflag) usr.overlays+='blueflagtag.dmi'
						if(usr.Hair=="Emo")
							var/icon/I=new('Emohair.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Lisa")
							var/icon/I=new('hair lisa.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Aizen")
							var/icon/I=new('Aizen - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Asano")
							var/icon/I=new('Asano - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Isshen")
							var/icon/I=new('Isshen - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Gin")
							var/icon/I=new('hair gin.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Jidanbou")
							var/icon/I=new('Jidanbou - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Matsumoto")
							var/icon/I=new('Matsumoto - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Sanna")
							var/icon/I=new('Sanna - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Tetsuzaemon")
							var/icon/I=new('Tetsuzaemon - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Ururu")
							var/icon/I=new('Ururu - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Yoruichi")
							var/icon/I=new('Yoruichi - Complete.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Pigtails")
							var/icon/I=new('Chick hair.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Rukia")
							var/icon/I=new('hair rukia.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Ichigo")
							var/icon/I=new('hair ichigo.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Hinamori")
							var/icon/I=new('hair hinamori.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="New One")
							var/icon/I=new('hair amelie.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Toushirou")
							var/icon/I=new('hair toushirou.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Renji")
							var/icon/I=new('hair renji.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Ukitake")
							var/icon/I=new('hair ukitake.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Kenpachi")
							var/icon/I=new('hair kenpachi.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Ishida")
							var/icon/I=new('hair ishida.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Sado")
							var/icon/I=new('hair sado.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Kira")
							var/icon/I=new('hair kira.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Afro")
							var/icon/I=new('hair afro.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Tousen")
							var/icon/I=new('hair tousen.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Harribel")
							var/icon/I=new('hair harribel.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Kukaku")
							var/icon/I=new('hair kukaku.dmi')
							I.icon+="[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Byakuya")
							var/icon/I=new('hair byakuya.dmi')
							I.icon += "[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.Hair=="Shinji")
							var/icon/I=new('hair shinji.dmi')
							I.icon += "[usr.color_hair]"
							usr.overlays+=I
							del(I)
						if(usr.isvaizard&&usr.invaizard)
							switch(maskicon)
								if(1) overlays+='Vaizard mask1.dmi'
								if(2) overlays+='ichigomask.dmi'
								if(3) overlays+='Vaizard mask2.dmi'
								if(4) overlays+='Vaizard mask3.dmi'
								if(5) overlays+='Vaizard mask4.dmi'
								if(6) overlays+='Vaizard mask5.dmi'
								if(7) overlays+='Vaizard mask6.dmi'
								if(8) overlays+='Vaizard mask7.dmi'
						for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
							if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Tensa [usr.swordname].", "OutputPane.battleoutput")
							else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Tensa [usr.swordname].", "OutputPane.battleoutput")
					if(usr.jakka)
						usr.overlays-='Zanpaktou.dmi'
						var/obj/commander/AuraMid/QQQ = new
						if(usr.ckey=="hiameratsu") QQQ.icon_state="2"
						usr.overlays += QQQ
						del(QQQ)
					if(usr.ukitake)
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays+='UkitakeShikaiFinal.dmi'
					if(usr.renji)
						usr.overlays-='Z_Wabasuke.dmi'
						usr.overlays-='Z_Wabasuke.dmi'
						usr.overlays-=/obj/Z_Zabimaru
						usr.overlays-=/obj/Z_Zabimaru
						usr.overlays-='MayuriShikai.dmi'
						usr.overlays-='MayuriShikai.dmi'
						usr.overlays-='Z_Tobiume.dmi'
						usr.overlays-='Z_Tobiume.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='tensa.dmi'
						usr.overlays+='renjicloth.dmi'
						usr.overlays+='HihiouZabimaru.dmi'
						for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
							if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Hihiou [usr.swordname].", "OutputPane.battleoutput")
							else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Hihiou [usr.swordname].", "OutputPane.battleoutput")
					if(usr.komamura)
						for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
							if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Kokujou-[usr.swordname]-Myouoh.", "OutputPane.battleoutput")
							else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Kokujou-[usr.swordname]-Myouoh.", "OutputPane.battleoutput")
						var/obj/Bankai/Komamura/Komamura2/K = new()
						K.loc=usr.loc
						K.owner=usr
						walk_towards(K,usr,7)
					if(usr.toushirou)
						for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
							if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Daiguren, [usr.swordname].", "OutputPane.battleoutput")
							else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Daiguren, [usr.swordname].", "OutputPane.battleoutput")
						var/obj/Bankai/DaigurenMidDown/D=new()
						usr.underlays+=D
						usr.overlays+=/obj/Bankai/Toushiback
					if(usr.tousen)
						var/obj/tousen/TousenBankai/T = new()
						T.loc=usr.loc
						T.TOwner=usr
					if(usr.shunsui)
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays-='ZanpaktouL.dmi'
						usr.overlays+='Shunsui-swords.dmi'
						usr.icon_state="Sword Stance"
						switch(rand(1,5))
							if(1)
								usr.color="Red"
								usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
								for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(2)
								usr.color="Blue"
								usr<<"Shunpo doesn't fatigue."
								for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(3)
								usr.color="Green"
								usr<<"Your parry is now one whole second long."
								for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(4)
								usr.color="White"
								usr<<"Melee hits on the back of someone is +25% damage."
								for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
							if(5)
								usr.color="Black"
								usr<<"The Irooni technique has a shorter delay."
								for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
						var/obj/shikai/ShunsuiMiddle/S = new()
						usr.underlays+=S
						del(S)
					if(usr.toushirou)
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays+='Z_Toushirou.dmi'
					if(usr.urahara)
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays+='Z_Urahara.dmi'
					usr.overlays+='Floor Effect.dmi'
					spawn(200) usr.overlays-='Floor Effect.dmi'
					if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
					if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
					if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.reiryokuupgrade=0
					if(usr.representative)
						if(usr.ichigo) usr.strength+=round((usr.Mstrength*(usr.power==3?1.65:usr.power==2?1.55:usr.power==1?1.45:1.35))-usr.Mstrength)
						else usr.strength+=round((usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:1.3))-usr.Mstrength)
						if(usr.shikaiclass=="Ability")
							if(usr.squadnum!="8") usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:1.2))-usr.Mreiryoku)
							else usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.6:usr.ability==2?1.5:usr.ability==1?1.4:1.3))-usr.Mreiryoku)
						if(usr.shikaiclass=="Power") usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:1.1))-usr.Mreiatsu)
						if(usr.shikaiclass=="Speed") usr.defense+=round((usr.Mdefense*(usr.speed==3?1.4:usr.speed==2?1.3:usr.speed==1?1.2:1.1))-usr.Mdefense)
					else
						if(usr.ichigo) usr.strength+=round((usr.Mstrength*(usr.power==3?1.75:usr.power==2?1.65:usr.power==1?1.55:1.45))-usr.Mstrength)
						else usr.strength+=round((usr.Mstrength*(usr.power==3?1.7:usr.power==2?1.6:usr.power==1?1.5:1.4))-usr.Mstrength)
						if(usr.shikaiclass=="Ability")
							if(usr.squadnum!="8") usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:1.2))-usr.Mreiryoku)
							else usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.6:usr.ability==2?1.5:usr.ability==1?1.4:1.3))-usr.Mreiryoku)
						if(usr.shikaiclass=="Power") usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:1.2))-usr.Mreiatsu)
						if(usr.shikaiclass=="Speed") usr.defense+=round((usr.Mdefense*(usr.speed==3?1.5:usr.speed==2?1.4:usr.speed==1?1.3:1.2))-usr.Mdefense)
					if(usr.squadnum=="8"&&usr.shikaiclass!="Ability") usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.1:usr.ability==2?1.075:1.025))-usr.Mreiryoku)
					if(usr.invaizard&&usr.vaiboosted)
						if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
						if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
						if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
						if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
					if(usr.ichigo) usr.attackspeed=(usr.speed==3?6:usr.speed==2?7:usr.speed==1?8:9)
					else usr.attackspeed=(usr.speed==3?7:usr.speed==2?8:usr.speed==1?9:usr.speed==0?10:10)
					if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
						if(usr.intournament) usr.tournamentstam=1
						usr.stam+=rand((usr.ability==3?3000:usr.ability==2?2000:usr.ability==1?1000:usr.ability==0?500:500),(usr.ability==3?4000:usr.ability==2?3000:usr.ability==1?2000:usr.ability==0?1000:1000))
					if(usr.kaien)
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays-='Zanpaktou.dmi'
						usr.overlays+='kaien.dmi'
					while(usr.inbankai)
						if(usr.reiryoku<=10)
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
							var/stampercent=round(usr.stam*100/usr.Mstam)
							usr.momentum=110-stampercent
							usr.shikaicool=1
							spawn(300) if(usr) usr.shikaicool=0
							if(usr.hasBankai)
								usr.bankaicool=1
								spawn(4000) if(usr) usr.bankaicool=0
							usr.overlays-='Z_Wabasuke.dmi'
							usr.overlays-='Z_Wabasuke.dmi'
							usr.overlays-='kaien.dmi'
							usr.overlays-='kaien.dmi'
							usr.overlays-='UkitakeShikaiFinal.dmi'
							usr.overlays-='RyuujinJakka.dmi'
							usr.overlays-='RyuujinJakka2.dmi'
							if(usr.jakka)
								var/obj/commander/AuraMid/QQQ = new
								if(usr.ckey=="hiameratsu") QQQ.icon_state="2"
								usr.overlays -= QQQ
								del(QQQ)
							usr.icon_state=""
							usr.overlays-='renjicloth.dmi'
							usr.overlays-='UkitakeShikaiFinal.dmi'
							usr.overlays-='Shunsui-swords.dmi'
							usr.overlays-='Shunsui-swords.dmi'
							for(var/obj/O in world) if(O.owner==usr) del(O)
							for(var/obj/Bankai/Komamura/Komamura2/K in world) if(K.owner==usr) del(K)
							usr.overlays-='tousen.dmi'
							usr.overlays-='tousen.dmi'
							usr.overlays-=/obj/Z_Zabimaru
							usr.invisibility=1
							usr.inluminosity=0
							usr.overlays-='Z_Urahara.dmi'
							usr.overlays-='Z_Toushirou.dmi'
							usr.overlays-='ZanpaktouL.dmi'
							usr.overlays-='ZanpaktouL.dmi'
							usr.overlays-='Ikkaku Bankai3.dmi'
							usr.underlays-='ikkakubankai1.dmi'
							usr.doingshit=0
							usr.projectileabsorbs=0
							usr.overlays-=/obj/Z_Zabimaru
							for(var/obj/shikai/urahara/K in world) if(K&&K.owner==usr) del(K)
							if(usr.bloodmistU)
								usr.Frozen=0
								usr.bloodmistU=0
								spawn(20) usr.inshield=0
							usr.overlays-=/obj/Bankai/Toushiback
							usr.overlays-=/obj/Bankai/Toushiback
							usr.overlays-=/obj/Bankai/Toushiback
							for(var/obj/spinblade/S in world) if(S.owner==usr) del(S)
							usr.underlays=list()
							for(var/obj/Bankai/MayuriBottomRight/MB in world) if(MB.owner==usr) del(MB)
							usr.overlays-='MayuriShikai.dmi'
							usr.overlays-='MayuriShikai.dmi'
							usr.overlays-='ichigobankai.dmi'
							usr.overlays-='ichigobankai.dmi'
							usr.overlays-='Z_Urahara.dmi'
							usr.overlays-='Z_Toushirou.dmi'
							usr.color=""
							usr.overlays-='ichigobankai.dmi'
							if(usr.tousen) for(var/obj/tousen/TousenBankai/T in world) if(T.TOwner==usr) del(T)
							if(usr.ichigo)
								usr.overlays=usr.overlaysave
								usr.overlaysave=null
							usr.overlays-='tensa.dmi'
							usr.overlays-='ichigobankai.dmi'
							usr.overlays-='tensa.dmi'
							usr.momentum=1
							if(usr.bankaiout) for(var/obj/Bankai/L in world) if(L.owner==usr) del(L)
							usr.client.eye=usr
							usr.overlays-='watching.dmi'
							usr.bankaiout=0
							usr.spinbladeout=0
							if(usr.ichigo) usr.overlays-=/obj/Z_Zangetsu
							else if(!usr.ichigo)
								usr.overlays+='Zanpaktou.dmi'
								if(usr.ukitake||usr.shunsui) usr.overlays+='ZanpaktouL.dmi'
							usr.overlays-=/obj/Z_ZangetsuSheath
							usr.overlays-='Floor Effect.dmi'
							usr.overlays-='HihiouZabimaru.dmi'
							usr.attackspeed=11
							usr<<"You have run out of reiatsu."
							break
						else
							usr.reiryoku-=rand((usr.ability==3?5:usr.ability==2?9:usr.ability==1?13:usr.ability==0?17:17),(usr.ability==3?7:usr.ability==2?11:usr.ability==1?15:usr.ability==0?19:19))
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							sleep(10)
				else
					if(usr.squadnum=="6") usr<<"You need 45% momentum to use Bankai."
					else usr<<"You need 60% momentum to use Bankai."
		else
			usr.bankaicool=1
			usr<<"Bankai failed!"
			sleep(200)
			usr.bankaicool=0
/*Resurreccion*/
mob/Shikai/verb
	ArrancarBaseShikai()
		set name="Resurreccion"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.animating||usr.removingarrmask||usr.inyoruichichallenge) return
		if(usr.inshikai)
			if(usr.yoout)
				for(var/obj/Bankai/L in world) if(L.owner==usr) del(L)
				usr.yoout=0
				usr.client.eye=usr
				usr.overlays-='watching.dmi'
				usr.doingyoyo=1
				usr.momentum=0
				spawn(200) usr.doingyoyo=0
			if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
			if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
			if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.reiryokuupgrade=0
			if(usr.roaring)
				usr.strength+=round(((usr.Mstrength*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mstrength))
				usr.reiatsu+=round(((usr.Mreiatsu*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mreiatsu))
				usr.defense+=round(((usr.Mdefense*(usr.speed==3?1.2:usr.speed==2?1.15:usr.speed==1?1.1:1.05))-usr.Mdefense))
				usr.reiryokuupgrade+=round(((usr.Mreiryoku*(usr.ability==3?1.2:usr.ability==2?1.15:usr.ability==1?1.1:1.05))-usr.Mreiryoku))
			overlays -= 'Volcanica.dmi'
			usr.attackspeed=11
			overlays -= 'tijereta.dmi'
			usr.overlays -= 'Grimm.dmi'
			usr.overlays-='luppi.dmi'
			usr.overlays-='zomari.dmi'
			usr.overlays-='Harribel.dmi'
			if(usr.torro)
				usr.overlays=usr.overlaysave
				usr.overlaysave=null
				usr.pixel_x=0
				usr.pixel_y=0
			if(usr.gender=="female")
				if(usr.playerbase=="White") usr.icon='ShinigamiFem Base.dmi'
				if(usr.playerbase=="Tan") usr.icon='ShinigamiFem Tan.dmi'
				if(usr.playerbase=="Black") usr.icon='ShinigamiFem Black.dmi'
			else
				if(usr.playerbase=="White") usr.icon='Shinigami Base.dmi'
				if(usr.playerbase=="Tan") usr.icon='Shinigami Base Tan.dmi'
				if(usr.playerbase=="Black") usr.icon='Shinigami Base Black.dmi'
			usr.overlays -= 'Nell.dmi'
			usr.overlays-=/obj/Nnoitora/TopLeft
			usr.overlays-=/obj/Nnoitora/TopMid
			usr.overlays-=/obj/Nnoitora/TopRight
			usr.overlays-=/obj/Nnoitora/MidLeft
			usr.overlays-=/obj/Nnoitora/MidMid
			usr.overlays-=/obj/Nnoitora/MidRight
			usr.overlays-=/obj/Ulquiorra/fullulq
			usr.wieldingsword=0
			if(usr.barragan)
				usr.overlays=usr.overlaysave
				usr.overlaysave=null
			usr.overlays -= /obj/nellass
			usr.overlays-='volcanicafire.dmi'
			usr.overlays -= /obj/nellassa
			usr.overlays-='volcanicafire.dmi'
			if(usr.szayel) for(var/mob/enemies/Copy/C in world) if(C&&C.owner==usr) del(C)
			usr.overlays-='szayelmid.dmi'
			usr.overlays-=/obj/Szayel/RightWings
			usr.overlays-=/obj/Szayel/LeftWings
			usr.overlays -= /obj/nellfeet
			usr.overlays -= /obj/assbottomE
			usr.overlays -=/obj/assbottomW
			usr.overlays-='coyoteStarkRes.dmi'
			usr.overlays-='luppi.dmi'
			usr.overlays -= 'cirucci.dmi'
			usr.overlays -= /obj/cirrucileft
			usr.overlays -= /obj/cirruciright
			usr.overlays -= 'dragonfist.dmi'
			usr.overlays -= /obj/dragoneast
			usr.overlays -= /obj/dragonwest
			if(usr.hasclothes["onarrmask1"]==1) usr.overlays += /obj/Ulquiorra
			if(usr.hasclothes["onarrmask1"]==2) usr.overlays += /obj/Arrancar2
			if(usr.hasclothes["onarrmask1"]==3) usr.overlays += /obj/Arrancar3
			if(usr.hasclothes["onarrmask1"]==4) usr.overlays += /obj/Arrancar4
			if(usr.hasclothes["onarrmask1"]==5) usr.overlays += /obj/Arrancar5
			if(usr.hasclothes["onarrmask1"]==6) usr.overlays += /obj/Arrancar6
			if(usr.hasclothes["onarrmask1"]==7) usr.overlays += /obj/Arrancar7
			if(usr.hasclothes["onarrmask1"]==8) usr.overlays += /obj/Arrancar8
			if(usr.hasclothes["onarrmask1"]==9) usr.overlays += /obj/Arrancar9
			if(usr.hasclothes["onarrmask1"]==10) usr.overlays += /obj/Arrancar10
			if(usr.hasclothes["onarrmask1"]==11) usr.overlays += /obj/Arrancar11
			if(usr.hasclothes["onarrmask1"]==12) usr.overlays += /obj/Arrancar12
			if(usr.hasclothes["onarrmask1"]==13) usr.overlays += /obj/Arrancar13
			if(usr.hasclothes["onarrmask1"]==14) usr.overlays += /obj/Arrancar14
			if(usr.hasclothes["onarrmask1"]==15) usr.overlays += /obj/Arrancar15
			if(usr.hasclothes["onarrmask1"]==16) usr.overlays += /obj/Arrancar16
			if(usr.hasclothes["onarrmask1"]==17) usr.overlays += /obj/Arrancar17
			if(usr.hasclothes["onarrmask1"]==18) usr.overlays += /obj/Arrancar18
			if(usr.hasclothes["onarrmask2"]==1) usr.overlays += /obj/Ulquiorra
			if(usr.hasclothes["onarrmask2"]==2) usr.overlays += /obj/Arrancar2
			if(usr.hasclothes["onarrmask2"]==3) usr.overlays += /obj/Arrancar3
			if(usr.hasclothes["onarrmask2"]==4) usr.overlays += /obj/Arrancar4
			if(usr.hasclothes["onarrmask2"]==5) usr.overlays += /obj/Arrancar5
			if(usr.hasclothes["onarrmask2"]==6) usr.overlays += /obj/Arrancar6
			if(usr.hasclothes["onarrmask2"]==7) usr.overlays += /obj/Arrancar7
			if(usr.hasclothes["onarrmask2"]==8) usr.overlays += /obj/Arrancar8
			if(usr.hasclothes["onarrmask2"]==9) usr.overlays += /obj/Arrancar9
			if(usr.hasclothes["onarrmask2"]==10) usr.overlays += /obj/Arrancar10
			if(usr.hasclothes["onarrmask2"]==11) usr.overlays += /obj/Arrancar11
			if(usr.hasclothes["onarrmask2"]==12) usr.overlays += /obj/Arrancar12
			if(usr.hasclothes["onarrmask2"]==13) usr.overlays += /obj/Arrancar13
			if(usr.hasclothes["onarrmask2"]==14) usr.overlays += /obj/Arrancar14
			if(usr.hasclothes["onarrmask2"]==15) usr.overlays += /obj/Arrancar15
			if(usr.hasclothes["onarrmask2"]==16) usr.overlays += /obj/Arrancar16
			if(usr.hasclothes["onarrmask2"]==17) usr.overlays += /obj/Arrancar17
			if(usr.hasclothes["onarrmask2"]==18) usr.overlays += /obj/Arrancar18
			usr.inshikai=0
			usr.shikaicool=1
			spawn(1500) if(usr) usr.shikaicool=0
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(!usr.certify2)
			usr<<"You have been stripped of certify two."
			return
		if(usr.momentum>=60)
			if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
			if(!usr.wieldingsword)
				usr<<"You must unsheath your Zanpakutou."
				return
			if(usr.resting)
				usr<<"Not while resting."
				return
			if(usr.shikaicool||usr.animating)
				usr<<"You cannot use Shikai just yet. Wait."
				return
			if(usr.doing||usr.viewing||usr.gigai) return
			if(usr.reiryoku<=10)
				usr<<"Not enough reiryoku."
				return
			if(!usr.inshikai)
				for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
					if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.swordcry], [usr.swordname]!", "OutputPane.battleoutput")
					else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.swordcry], [usr.swordname]!", "OutputPane.battleoutput")
				spawn()
					usr.animating=1
					var/obj/kidou/Gritz/G=new()
					G.loc=usr.loc
				sleep(13)
				usr.animating=0
				usr.inshikai=1
				usr.overlays -= 'Zanpaktou.dmi'
				usr.overlays-=/obj/nnoitoraswordunsheath
				if(usr.harribel)
					usr.overlays-='Harribel.dmi'
					usr.overlays+='Harribel.dmi'
				if(usr.barragan)
					usr.overlaysave = usr.overlays.Copy()
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.icon='barragan.dmi'
					usr<<"Sacrificing the resureccion speed boost, players one tile away from you take consistant damage draining to their health, your ability tree makes it stronger, and makes your opponent fatigue as well when higher."
					usr.drainradius=1
				if(usr.grimm)
					usr.overlays -= 'Grimm.dmi'
					usr.overlays += 'Grimm.dmi'
				if(usr.cirruci)
					usr.overlays += 'cirucci.dmi'
					usr.overlays += /obj/cirrucileft
					usr.overlays += /obj/cirruciright
				if(usr.stark)
					usr.overlays+='coyoteStarkRes.dmi'
					usr.wieldingsword=0
				if(usr.nell)
					usr.overlays += 'Nell.dmi'
					usr.overlays += /obj/nellass
					usr.overlays += /obj/nellassa
					usr.overlays += /obj/nellfeet
					usr.overlays+= /obj/assbottomE
					usr.overlays+= /obj/assbottomW
				if(usr.nnoitora)
					usr.overlays+=/obj/Nnoitora/TopLeft
					usr.overlays+=/obj/Nnoitora/TopMid
					usr.overlays+=/obj/Nnoitora/TopRight
					usr.overlays+=/obj/Nnoitora/MidLeft
					usr.overlays+=/obj/Nnoitora/MidMid
					usr.overlays+=/obj/Nnoitora/MidRight
				if(usr.ulquiorra) usr.overlays+=/obj/Ulquiorra/fullulq
				if(usr.dragon)
					usr.overlays += 'dragonfist.dmi'
					usr.overlays += /obj/dragoneast
					usr.overlays += /obj/dragonwest
				if(usr.tijereta)
					usr.overlays-='tijereta.dmi'
					usr.overlays+='tijereta.dmi'
				if(usr.volcanica)
					usr.overlays-='Volcanica.dmi'
					usr.overlays+='Volcanica.dmi'
				if(usr.torro)
					usr.overlaysave = usr.overlays.Copy()
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.icon='DelTorroFull.dmi'
					usr.pixel_x=-12
					usr.pixel_y=-12
				if(usr.luppi)
					usr.overlays-='luppi.dmi'
					usr.overlays+='luppi.dmi'
				if(usr.szayel)
					usr.overlays+='szayelmid.dmi'
					usr.overlays+=/obj/Szayel/RightWings
					usr.overlays+=/obj/Szayel/LeftWings
				if(usr.zomari) usr.overlays+='zomari.dmi'
				if(usr.hasclothes["onarrmask1"]==1) usr.overlays -= /obj/Ulquiorra
				if(usr.hasclothes["onarrmask1"]==2) usr.overlays -= /obj/Arrancar2
				if(usr.hasclothes["onarrmask1"]==3) usr.overlays -= /obj/Arrancar3
				if(usr.hasclothes["onarrmask1"]==4) usr.overlays -= /obj/Arrancar4
				if(usr.hasclothes["onarrmask1"]==5) usr.overlays -= /obj/Arrancar5
				if(usr.hasclothes["onarrmask1"]==6) usr.overlays -= /obj/Arrancar6
				if(usr.hasclothes["onarrmask1"]==7) usr.overlays -= /obj/Arrancar7
				if(usr.hasclothes["onarrmask1"]==8) usr.overlays -= /obj/Arrancar8
				if(usr.hasclothes["onarrmask1"]==9) usr.overlays -= /obj/Arrancar9
				if(usr.hasclothes["onarrmask1"]==10) usr.overlays -= /obj/Arrancar10
				if(usr.hasclothes["onarrmask1"]==11) usr.overlays -= /obj/Arrancar11
				if(usr.hasclothes["onarrmask1"]==12) usr.overlays -= /obj/Arrancar12
				if(usr.hasclothes["onarrmask1"]==13) usr.overlays -= /obj/Arrancar13
				if(usr.hasclothes["onarrmask1"]==14) usr.overlays -= /obj/Arrancar14
				if(usr.hasclothes["onarrmask1"]==15) usr.overlays -= /obj/Arrancar15
				if(usr.hasclothes["onarrmask1"]==16) usr.overlays -= /obj/Arrancar16
				if(usr.hasclothes["onarrmask1"]==17) usr.overlays -= /obj/Arrancar17
				if(usr.hasclothes["onarrmask1"]==18) usr.overlays -= /obj/Arrancar18
				if(usr.hasclothes["onarrmask2"]==1) usr.overlays -= /obj/Ulquiorra
				if(usr.hasclothes["onarrmask2"]==2) usr.overlays -= /obj/Arrancar2
				if(usr.hasclothes["onarrmask2"]==3) usr.overlays -= /obj/Arrancar3
				if(usr.hasclothes["onarrmask2"]==4) usr.overlays -= /obj/Arrancar4
				if(usr.hasclothes["onarrmask2"]==5) usr.overlays -= /obj/Arrancar5
				if(usr.hasclothes["onarrmask2"]==6) usr.overlays -= /obj/Arrancar6
				if(usr.hasclothes["onarrmask2"]==7) usr.overlays -= /obj/Arrancar7
				if(usr.hasclothes["onarrmask2"]==8) usr.overlays -= /obj/Arrancar8
				if(usr.hasclothes["onarrmask2"]==9) usr.overlays -= /obj/Arrancar9
				if(usr.hasclothes["onarrmask2"]==10) usr.overlays -= /obj/Arrancar10
				if(usr.hasclothes["onarrmask2"]==11) usr.overlays -= /obj/Arrancar11
				if(usr.hasclothes["onarrmask2"]==12) usr.overlays -= /obj/Arrancar12
				if(usr.hasclothes["onarrmask2"]==13) usr.overlays -= /obj/Arrancar13
				if(usr.hasclothes["onarrmask2"]==14) usr.overlays -= /obj/Arrancar14
				if(usr.hasclothes["onarrmask2"]==15) usr.overlays -= /obj/Arrancar15
				if(usr.hasclothes["onarrmask2"]==16) usr.overlays -= /obj/Arrancar16
				if(usr.hasclothes["onarrmask2"]==17) usr.overlays -= /obj/Arrancar17
				if(usr.hasclothes["onarrmask2"]==18) usr.overlays -= /obj/Arrancar18
				usr.overlays+='Floor Effect.dmi'
				spawn(200) usr.overlays-='Floor Effect.dmi'
				if(usr.isarrancar&&usr.arrancartype=="destructive")
					usr.strength-=round((usr.Mstrength*1.3)-usr.Mstrength)
					usr.defense-=round((usr.Mdefense*1.3)-usr.Mdefense)
				if(usr.nnoitora) usr.strength+=round((usr.Mstrength*(usr.power==3&&usr.speed==3?1.75:usr.power==3&&usr.speed!=3?1.7:usr.power==2&&usr.speed==2?1.65:usr.power==2&&usr.speed!=2?1.6:usr.power==1&&usr.speed==1?1.55:usr.power==1&&usr.speed!=1?1.5:usr.power==0?1.4:1.4))-usr.Mstrength)
				else usr.strength+=round((usr.Mstrength*(usr.power==3?1.7:usr.power==2?1.6:usr.power==1?1.5:usr.power==0?1.4:1.4))-usr.Mstrength)
				if(usr.shikaiclass=="Ability") usr.reiryokuupgrade+=round((usr.Mreiryoku*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:usr.ability==0?1.2:1.2))-usr.Mreiryoku)
				if(usr.shikaiclass=="Power") usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:usr.ability==0?1.2:1.2))-usr.Mreiatsu)
				if(usr.shikaiclass=="Speed") usr.defense+=round((usr.Mdefense*(usr.speed==3?1.5:usr.speed==2?1.4:usr.speed==1?1.3:usr.speed==0?1.2:1.2))-usr.Mdefense)
				if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
					if(usr.intournament) usr.tournamentstam=1
					usr.stam+=rand((usr.ability==3?4000:usr.ability==2?3000:usr.ability==1?2000:usr.ability==0?1000:1000),(usr.ability==3?5000:usr.ability==2?4000:usr.ability==1?3000:usr.ability==0?2000:2000))
				if(usr.grimm) usr.attackspeed=(usr.speed==3?6:usr.speed==2?7:usr.speed==1?8:9)
				else usr.attackspeed=(usr.speed==3?7:usr.speed==2?8:usr.speed==1?9:10)
				if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
				while(usr.inshikai)
					if(usr.reiryoku<=10)
						if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
						if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
						if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
						if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
						if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
						usr.reiryokuupgrade=0
						if(usr.roaring)
							usr.strength-=round(((usr.Mstrength*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mstrength))
							usr.reiatsu-=round(((usr.Mreiatsu*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mreiatsu))
							usr.defense-=round(((usr.Mdefense*(usr.speed==3?1.2:usr.speed==2?1.15:usr.speed==1?1.1:1.05))-usr.Mdefense))
							usr.reiryokuupgrade-=round(((usr.Mreiryoku*(usr.ability==3?1.2:usr.ability==2?1.15:usr.ability==1?1.1:1.05))-usr.Mreiryoku))
						overlays -= 'Volcanica.dmi'
						overlays -= 'tijereta.dmi'
						usr.overlays -= 'Grimm.dmi'
						usr.overlays-='luppi.dmi'
						usr.overlays -= 'Nell.dmi'
						usr.overlays -= /obj/nellass
						usr.overlays-='coyoteStarkRes.dmi'
						usr.overlays-='Harribel.dmi'
						if(usr.yoout)
							for(var/obj/Bankai/L in world) if(L.owner==usr) del(L)
							usr.yoout=0
							usr.client.eye=usr
							usr.overlays-='watching.dmi'
							usr.doingyoyo=1
							usr.momentum=0
							spawn(200) usr.doingyoyo=0
						if(usr.zomari&&usr.bloodmistU)
							usr.Frozen=0
							usr.bloodmistU=0
							usr.inshield=0
							usr.icon_state=""
							usr<<"You stop defending."
						if(usr.torro)
							usr.overlays=usr.overlaysave
							usr.overlaysave=null
							usr.pixel_x=0
							usr.pixel_y=0
						usr.overlays -= /obj/nellassa
						usr.overlays -= /obj/nellfeet
						if(usr.gender=="female")
							if(usr.playerbase=="White") usr.icon='ShinigamiFem Base.dmi'
							if(usr.playerbase=="Tan") usr.icon='ShinigamiFem Tan.dmi'
							if(usr.playerbase=="Black") usr.icon='ShinigamiFem Black.dmi'
						else
							if(usr.playerbase=="White") usr.icon='Shinigami Base.dmi'
							if(usr.playerbase=="Tan") usr.icon='Shinigami Base Tan.dmi'
							if(usr.playerbase=="Black") usr.icon='Shinigami Base Black.dmi'
						usr.overlays -= /obj/assbottomE
						usr.overlays -=/obj/assbottomW
						usr.overlays-='luppi.dmi'
						usr.overlays -= 'cirucci.dmi'
						usr.overlays -= /obj/cirrucileft
						usr.wieldingsword=0
						usr.overlays-='szayelmid.dmi'
						usr.overlays-=/obj/Ulquiorra/fullulq
						usr.overlays-=/obj/Szayel/RightWings
						if(usr.szayel) for(var/mob/enemies/Copy/C in world) if(C&&C.owner==usr) del(C)
						if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
						if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
						if(usr.barragan)
							usr.overlays=usr.overlaysave
							usr.overlaysave=null
						usr.overlays-='zomari.dmi'
						usr.overlays-='volcanicafire.dmi'
						usr.overlays-='volcanicafire.dmi'
						usr.attackspeed=11
						usr.overlays-=/obj/Nnoitora/TopLeft
						usr.overlays-=/obj/Nnoitora/TopMid
						usr.overlays-=/obj/Nnoitora/TopRight
						usr.overlays-=/obj/Nnoitora/MidLeft
						usr.overlays-=/obj/Nnoitora/MidMid
						usr.overlays-=/obj/Nnoitora/MidRight
						usr.overlays-=/obj/Szayel/LeftWings
						usr.overlays -= /obj/cirruciright
						usr.overlays -= 'dragonfist.dmi'
						usr.overlays -= /obj/dragoneast
						usr.overlays -= /obj/dragonwest
						if(usr.hasclothes["onarrmask1"]==1) usr.overlays += /obj/Ulquiorra
						if(usr.hasclothes["onarrmask1"]==2) usr.overlays += /obj/Arrancar2
						if(usr.hasclothes["onarrmask1"]==3) usr.overlays += /obj/Arrancar3
						if(usr.hasclothes["onarrmask1"]==4) usr.overlays += /obj/Arrancar4
						if(usr.hasclothes["onarrmask1"]==5) usr.overlays += /obj/Arrancar5
						if(usr.hasclothes["onarrmask1"]==6) usr.overlays += /obj/Arrancar6
						if(usr.hasclothes["onarrmask1"]==7) usr.overlays += /obj/Arrancar7
						if(usr.hasclothes["onarrmask1"]==8) usr.overlays += /obj/Arrancar8
						if(usr.hasclothes["onarrmask1"]==9) usr.overlays += /obj/Arrancar9
						if(usr.hasclothes["onarrmask1"]==10) usr.overlays += /obj/Arrancar10
						if(usr.hasclothes["onarrmask1"]==11) usr.overlays += /obj/Arrancar11
						if(usr.hasclothes["onarrmask1"]==12) usr.overlays += /obj/Arrancar12
						if(usr.hasclothes["onarrmask1"]==13) usr.overlays += /obj/Arrancar13
						if(usr.hasclothes["onarrmask1"]==14) usr.overlays += /obj/Arrancar14
						if(usr.hasclothes["onarrmask1"]==15) usr.overlays += /obj/Arrancar15
						if(usr.hasclothes["onarrmask1"]==16) usr.overlays += /obj/Arrancar16
						if(usr.hasclothes["onarrmask1"]==17) usr.overlays += /obj/Arrancar17
						if(usr.hasclothes["onarrmask1"]==18) usr.overlays += /obj/Arrancar18
						if(usr.hasclothes["onarrmask2"]==1) usr.overlays += /obj/Ulquiorra
						if(usr.hasclothes["onarrmask2"]==2) usr.overlays += /obj/Arrancar2
						if(usr.hasclothes["onarrmask2"]==3) usr.overlays += /obj/Arrancar3
						if(usr.hasclothes["onarrmask2"]==4) usr.overlays += /obj/Arrancar4
						if(usr.hasclothes["onarrmask2"]==5) usr.overlays += /obj/Arrancar5
						if(usr.hasclothes["onarrmask2"]==6) usr.overlays += /obj/Arrancar6
						if(usr.hasclothes["onarrmask2"]==7) usr.overlays += /obj/Arrancar7
						if(usr.hasclothes["onarrmask2"]==8) usr.overlays += /obj/Arrancar8
						if(usr.hasclothes["onarrmask2"]==9) usr.overlays += /obj/Arrancar9
						if(usr.hasclothes["onarrmask2"]==10) usr.overlays += /obj/Arrancar10
						if(usr.hasclothes["onarrmask2"]==11) usr.overlays += /obj/Arrancar11
						if(usr.hasclothes["onarrmask2"]==12) usr.overlays += /obj/Arrancar12
						if(usr.hasclothes["onarrmask2"]==13) usr.overlays += /obj/Arrancar13
						if(usr.hasclothes["onarrmask2"]==14) usr.overlays += /obj/Arrancar14
						if(usr.hasclothes["onarrmask2"]==15) usr.overlays += /obj/Arrancar15
						if(usr.hasclothes["onarrmask2"]==16) usr.overlays += /obj/Arrancar16
						if(usr.hasclothes["onarrmask2"]==17) usr.overlays += /obj/Arrancar17
						if(usr.hasclothes["onarrmask2"]==18) usr.overlays += /obj/Arrancar18
						usr.inshikai=0
						usr.shikaicool=1
						spawn(1500) if(usr) usr.shikaicool=0
						break
					else
						if(usr.ulqregen) usr.reiryoku-=rand(5,8)
						usr.reiryoku-=rand((usr.ability==3?5:usr.ability==2?9:usr.ability==1?13:usr.ability==0?17:17),(usr.ability==3?7:usr.ability==2?11:usr.ability==1?15:usr.ability==0?19:19))
						if(usr.barragan&&usr.inshikai&&!usr.knockedout&&!usr.safe)
							for(var/mob/M in oview(2+usr.drainradius)) if(M!=usr&&!M.knockedout&&!M.safe&&!M.died&&M.level>100)
								if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
									if(istype(M,/mob/enemies/SpiritBLN))
										usr.beingfollowed=0
										M.hasfollowing=null
										M.attacker=usr
										spawn()if(M)M.wakeUp()
									M.stam-=round((M.stam/(usr.ability==3?200:usr.ability==2?250:usr.ability==1?300:350))*(usr.drainradius==3?1.6:usr.drainradius==2?1.4:usr.drainradius==1?1.2:1.1))
									if(prob(usr.ability==3?20:usr.ability==2?15:usr.ability==1?10:5)) M.fatigue+=rand(0,(usr.drainradius))
									if(!M.ashed)
										M.overlays+='ash.dmi'
										M.ashed=1
										spawn(16) if(M)
											M.overlays-='ash.dmi'
											M.overlays-='ash.dmi'
											M.ashed=0
									if(M.stam<=0) M.Death(usr)
									if(usr.shikaiM<100) switch(rand(1,80)) if(1) usr.shikaiM+=1
							if(usr.drainradius==2) usr.reiryoku-=rand((usr.ability==3?5:usr.ability==2?6:usr.ability==1?7:8),(usr.ability==3?9:usr.ability==2?10:usr.ability==1?11:12))
							if(usr.drainradius==3) usr.reiryoku-=rand((usr.ability==3?8:usr.ability==2?9:usr.ability==1?10:11),(usr.ability==3?12:usr.ability==2?13:usr.ability==1?14:15))
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
						sleep(10)
		else
			src<<"You need 60% Momentum to use this!"
/*Sado: First Arm*/
obj/releaseeffects
	layer=MOB_LAYER+1
	New()
		..()
		spawn(14) if(src) del(src)
obj/sadoarms
	var/ihold
	firstarm
		ihold='Sado Arm.dmi'
	secondarm
		ihold='Sado2 Arm.dmi'
	thirdarm
		ihold='Sado Shield.dmi'
	diabloarm
		ihold='diablo.dmi'
	New()
		..()
		spawn(7) if(src&&src.owner)
			var/icon/I=new(src.ihold)
			I.icon+="[usr.color_arm]"
			src.owner.overlays+=I
			while(src&&src.owner&&src.owner.inrelease) sleep(10)
			if(src.owner)
				var/obj/releaseeffects/B=new(src.owner.loc)
				B.icon='Sado Arm Removal.dmi'
				if(istype(src,/obj/sadoarms/firstarm)) flick("Arm1",B)
				if(istype(src,/obj/sadoarms/secondarm)) flick("Arm2",B)
				if(istype(src,/obj/sadoarms/thirdarm)) flick("Arm3",B)
				if(istype(src,/obj/sadoarms/diabloarm)) flick("Arm4",B)
			spawn(5) if(src)
				src.owner.overlays-=I
				del(I)
				del(src)
mob/sado/verb
	SadoOne()
		set name="Brazo Derecha Del Gigante"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.animating||usr.inyoruichichallenge||usr.chargingblast||usr.Frozen) return
		var/roar=0
		if(usr.inrelease||usr.inreleasediablo)
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.inrelease=0
			usr.attackspeed=11
			usr<<"You end your release."
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.doing=1
			usr.dir=SOUTH
			roar=usr.safe
			usr.safe=1
			usr.Frozen=1
			spawn(14) if(src)
				usr.safe=roar
				usr.Frozen=0
			if(usr.inreleasediablo)
				usr.bankaicool=1
				spawn(3000) if(usr.bankaicool) usr.bankaicool=0
			usr.overlays-='eldirecto.dmi'
			usr.attackspeed=11
			usr.shikaicool=1
			spawn(300) if(usr.shikaicool) usr.shikaicool=0
			usr.inreleasediablo=0
			spawn(40) if(usr) usr.doing=0
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.logtraining)
			usr<<"You're training something."
			return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.animating||usr.knockedout)
			usr<<"You cannot use this just yet. Wait."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(!usr.inrelease)
			var/reimath=round(usr.reiryoku-(usr.Mreiryoku/20))
			if(reimath<=10)
				usr<<"Not enough reiryoku."
				return
			usr.reiryoku-=(usr.Mreiryoku/20)
			usr.inrelease=1
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
				if(M&&M!=usr) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Brazo Derecha Del Gigante!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Brazo Derecha Del Gigante!", "OutputPane.battleoutput")
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
			usr.defense=round(usr.Mdefense*(usr.speed==3?1.4:usr.speed==2?1.3:usr.speed==1?1.2:1.1))
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
			usr.dir=SOUTH
			usr.Frozen=1
			roar=usr.safe
			usr.safe=1
			spawn(14) if(src)
				usr.safe=roar
				usr.Frozen=0
			var/obj/releaseeffects/A=new(usr.loc)
			A.layer=MOB_LAYER+1
			A.icon='Sado Arm Creations.dmi'
			if(!usr.sadoarmtwo&&!usr.Lshieldarm)
				usr.strength=round(usr.Mstrength*(usr.power==3?1.5:usr.power==2?1.4:usr.power==1?1.3:1.2))
				flick("Arm1",A)
				spawn()
					var/obj/sadoarms/firstarm/F=new()
					F.owner=usr
			if(usr.sadoarmtwo&&!usr.Lshieldarm)
				usr.strength=round(usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:1.3))
				flick("Arm2",A)
				spawn()
					var/obj/sadoarms/secondarm/S=new()
					S.owner=usr
			if(usr.Lshieldarm)
				usr.strength=round(usr.Mstrength*(usr.power==3?1.7:usr.power==2?1.6:usr.power==1?1.5:1.4))
				flick("Arm3",A)
				spawn()
					var/obj/sadoarms/thirdarm/T=new()
					T.owner=usr
/*Sado: Second Arm*/
mob/sado/verb
	SadoTwo()
		set name="Brazo Izquierda Del Diablo"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.animating||usr.inyoruichichallenge||usr.chargingblast) return
		if(usr.inreleasediablo)
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.inrelease=0
			usr.attackspeed=11
			usr<<"You end your release."
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.dir=SOUTH
			usr.Frozen=1
			var/roar=usr.safe
			usr.safe=1
			spawn(14) if(usr)
				usr.safe=roar
				usr.Frozen=0
			if(usr.inreleasediablo)
				usr.inreleasediablo=0
				usr.bankaicool=1
				spawn(3000) if(usr.bankaicool) usr.bankaicool=0
			usr.overlays-='eldirecto.dmi'
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(!usr.certify2)
			usr<<"You have been stripped of certify two."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.logtraining)
			usr<<"You're training something."
			return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.momentum<=70)
			usr<<"You need over 70 momentum."
			return
		if(usr.shikaicool||usr.animating||usr.knockedout||usr.bankaicool)
			usr<<"You cannot use this just yet. Wait."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(usr.inrelease)
			usr.dir=SOUTH
			usr.Frozen=1
			var/roar=usr.safe
			usr.safe=1
			spawn(14) if(src)
				usr.safe=roar
				usr.Frozen=0
			var/obj/releaseeffects/A=new(usr.loc)
			A.icon='Sado Arm Creations.dmi'
			flick("Arm4",A)
			spawn()
				var/obj/sadoarms/diabloarm/D=new()
				D.owner=usr
			usr.inreleasediablo=1
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
				if(M&&M!=usr) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Brazo Izquierda Del Diablo!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Brazo Izquierda Del Diablo!", "OutputPane.battleoutput")
			usr.strength=round(usr.Mstrength*(usr.power==3?1.8:usr.power==2?1.7:usr.power==1?1.6:1.5))
			usr.defense=round(usr.Mdefense*(usr.speed==3?1.5:usr.speed==2?1.4:usr.speed==1?1.3:1.2))
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
			if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
				if(usr.intournament) usr.tournamentstam=1
				usr.stam+=(usr.ability==3?3000:usr.ability==2?2000:usr.ability==1?1000:usr.ability==0?500:500)
			spawn while(usr.inrelease&&usr.inreleasediablo)
				if(usr.reiryoku<=41)
					usr.strength=usr.Mstrength
					usr.reiatsu=usr.Mreiatsu
					usr.defense=usr.Mdefense
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.inrelease=0
					usr.attackspeed=11
					usr<<"You've run out of reiryoku."
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					usr.dir=SOUTH
					usr.Frozen=1
					roar=usr.safe
					usr.safe=1
					spawn(14) if(usr)
						usr.safe=roar
						usr.Frozen=0
					if(usr.inreleasediablo)
						usr.inreleasediablo=0
						usr.bankaicool=1
						spawn(3000) if(usr.bankaicool) usr.bankaicool=0
					usr.overlays-='eldirecto.dmi'
					break
				else
					if(!usr.inrelease) break
					var/drain=(usr.ability==3?16:usr.ability==2?14:usr.ability==1?12:usr.ability==0?10:10)
					var/drain2=rand(8,drain)
					usr.reiryoku-=drain2
					if(usr.chargingblast&&usr.lreiatsu>0) usr.lreiatsu-=drain2
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					sleep(10)
/*Quincy: Bow*/
mob/kidou/verb
	Wield_Bow()
		set category=null
		if(usr.inyoruichichallenge) return
		if(usr.hougpower||usr.tubehit) return
		if(usr.bowwield)
			usr.bowwield=0
			usr.strafe=0
			usr.icon_state=""
			usr.attackspeed=11
			usr.reiryokuupgrade=0
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			if(usr.bowstyle==1&&usr.finalbow)
				var/icon/Q=new('final bow.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==2&&usr.finalbow)
				var/icon/Q=new('final bowD.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==3&&usr.finalbow)
				var/icon/Q=new('final bowH.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==1&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2V.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==2&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2D.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==3&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2H.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBowFFVD.dmi'
			usr.overlays-='QuincyBowFFVH.dmi'
			usr.overlays-='final bow.dmi'
			usr.doing=1
			spawn(100) if(usr) usr.doing=0
			return
		if(usr.knockedout) return
		if(usr.resting) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(usr.logtraining) return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.safe)
			usr<<"You're in a safe zone."
			return
		if(!PVP) return
		if(!usr.bowwield)
			if(prob(usr.arrowM))
				usr.bowwield=1
				usr.icon_state="Bow Stance"
				usr.reiatsu=round(usr.Mreiatsu*(usr.ability==3?1.2:usr.ability==2?1.15:usr.ability==1?1.1:1.05))
				usr.reiryokuupgrade=round(usr.Mreiryoku*(usr.ability==3?1.2:usr.ability==2?1.15:usr.ability==1?1.1:1.05)-usr.Mreiryoku)
				usr.attackspeed=(usr.speed==3?25:usr.speed==2?30:usr.speed==1?35:40)
				spawn()
					usr.animating=1
					var/obj/kidou/Gritz/G=new()
					G.loc=usr.loc
				sleep(13)
				usr.animating=0
				for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
					if(M&&M!=usr) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[usr.sanreiM<=99&&!usr.finalbow?"Kojaku":""][usr.sanreiM>=100&&!usr.finalbow?"Sanrei Kojaku":""][usr.finalbow&&!usr.finalform?"Ginrei Kojaku":""]!", "OutputPane.battleoutput")
					else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[usr.sanreiM<=99&&!usr.finalbow?"Kojaku":""][usr.sanreiM>=100&&!usr.finalbow?"Sanrei Kojaku":""][usr.finalbow&&!usr.finalform?"Ginrei Kojaku":""]!", "OutputPane.battleoutput")
				if(usr.sanreiM <= 99&&!usr.finalbow)
					if(usr.bowstyle==1) usr.overlays+='QuincyBow1V.dmi'
					if(usr.bowstyle==2) usr.overlays+='QuincyBow1D.dmi'
					if(usr.bowstyle==3) usr.overlays+='QuincyBow1H.dmi'
				if(!usr.finalform&&usr.sanreiM >= 100&&!usr.finalbow)
					if(usr.bowstyle==1&&!usr.finalbow)
						var/icon/Q=new('QuincyBow2V.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays-=Q
						del(Q)
					if(usr.bowstyle==2&&!usr.finalbow)
						var/icon/Q=new('QuincyBow2D.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays-=Q
						del(Q)
					if(usr.bowstyle==3&&!usr.finalbow)
						var/icon/Q=new('QuincyBow2H.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays-=Q
						del(Q)
					usr.overlays-='QuincyBow1H.dmi'
					usr.overlays-='QuincyBow1D.dmi'
					usr.overlays-='QuincyBow1V.dmi'
					usr.overlays-='QuincyBow2H.dmi'
					usr.overlays-='QuincyBow2D.dmi'
					usr.overlays-='QuincyBow2V.dmi'
					usr.overlays-='QuincyBowFFV.dmi'
					usr.overlays-='QuincyBowFFVD.dmi'
					usr.overlays-='QuincyBowFFVH.dmi'
					usr.overlays-='final bow.dmi'
					if(usr.bowstyle==1)
						var/icon/Q=new('QuincyBow2V.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays+=Q
						del(Q)
					if(usr.bowstyle==2)
						var/icon/Q=new('QuincyBow2D.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays+=Q
						del(Q)
					if(usr.bowstyle==3)
						var/icon/Q=new('QuincyBow2H.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays+=Q
						del(Q)
				if(usr.finalform&&!usr.finalbow)
					if(usr.bowstyle==1&&!usr.finalbow)
						var/icon/Q=new('QuincyBow2V.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays-=Q
						del(Q)
					if(usr.bowstyle==2&&!usr.finalbow)
						var/icon/Q=new('QuincyBow2D.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays-=Q
						del(Q)
					if(usr.bowstyle==3&&!usr.finalbow)
						var/icon/Q=new('QuincyBow2H.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays-=Q
						del(Q)
					usr.overlays-='QuincyBow1H.dmi'
					usr.overlays-='QuincyBow1D.dmi'
					usr.overlays-='QuincyBow1V.dmi'
					usr.overlays-='QuincyBow2H.dmi'
					usr.overlays-='QuincyBow2D.dmi'
					usr.overlays-='QuincyBow2V.dmi'
					usr.overlays-='QuincyBowFFV.dmi'
					usr.overlays-='QuincyBowFFVD.dmi'
					usr.overlays-='QuincyBowFFVH.dmi'
					usr.overlays-='final bow.dmi'
					if(usr.bowstyle==1) usr.overlays+='QuincyBowFFV.dmi'
					if(usr.bowstyle==2) usr.overlays+='QuincyBowFFVD.dmi'
					if(usr.bowstyle==3) usr.overlays+='QuincyBowFFVH.dmi'
				if(usr.finalbow&&!usr.finalform&&usr.certify1)
					usr.overlays-='QuincyBow1H.dmi'
					usr.overlays-='QuincyBow1D.dmi'
					usr.overlays-='QuincyBow1V.dmi'
					usr.overlays-='QuincyBow2H.dmi'
					usr.overlays-='QuincyBow2D.dmi'
					usr.overlays-='QuincyBow2V.dmi'
					usr.overlays-='QuincyBowFFV.dmi'
					usr.overlays-='QuincyBowFFVD.dmi'
					usr.overlays-='QuincyBowFFVH.dmi'
					usr.overlays-='final bow.dmi'
					if(usr.bowstyle==1)
						var/icon/Q=new('final bow.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays+=Q
						del(Q)
					if(usr.bowstyle==2)
						var/icon/Q=new('final bowD.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays+=Q
						del(Q)
					if(usr.bowstyle==3)
						var/icon/Q=new('final bowH.dmi')
						Q.icon+="[usr.color_bow]"
						usr.overlays+=Q
						del(Q)
				usr<<"You wield your bow."
				while(usr.bowwield)
					if(usr.reiryoku<=10)
						usr.bowwield=0
						usr.strafe=0
						usr.icon_state=""
						if(usr.bowstyle==1&&usr.finalbow)
							var/icon/Q=new('final bow.dmi')
							Q.icon+="[usr.color_bow]"
							usr.overlays-=Q
							del(Q)
						if(usr.bowstyle==2&&usr.finalbow)
							var/icon/Q=new('final bowD.dmi')
							Q.icon+="[usr.color_bow]"
							usr.overlays-=Q
							del(Q)
						if(usr.bowstyle==3&&usr.finalbow)
							var/icon/Q=new('final bowH.dmi')
							Q.icon+="[usr.color_bow]"
							usr.overlays-=Q
							del(Q)
						if(usr.bowstyle==1&&!usr.finalbow)
							var/icon/Q=new('QuincyBow2V.dmi')
							Q.icon+="[usr.color_bow]"
							usr.overlays-=Q
							del(Q)
						if(usr.bowstyle==2&&!usr.finalbow)
							var/icon/Q=new('QuincyBow2D.dmi')
							Q.icon+="[usr.color_bow]"
							usr.overlays-=Q
							del(Q)
						if(usr.bowstyle==3&&!usr.finalbow)
							var/icon/Q=new('QuincyBow2H.dmi')
							Q.icon+="[usr.color_bow]"
							usr.overlays-=Q
							del(Q)
						usr.overlays-='QuincyBow1H.dmi'
						usr.overlays-='QuincyBow1D.dmi'
						usr.overlays-='QuincyBow1V.dmi'
						usr.overlays-='QuincyBow2H.dmi'
						usr.overlays-='QuincyBow2D.dmi'
						usr.overlays-='QuincyBow2V.dmi'
						usr.overlays-='QuincyBowFFV.dmi'
						usr.overlays-='QuincyBowFFVD.dmi'
						usr.overlays-='QuincyBowFFVH.dmi'
						usr.overlays-='final bow.dmi'
						usr.attackspeed=11
						usr.reiryokuupgrade=0
						usr.reiatsu=usr.Mreiatsu
						usr<<"Your bow deactivates, your reiatsu is drained."
						break
					else
						if(!usr.bowwield) break
						if(!usr.finalform)
							if(usr.ability==0) usr.reiryoku-=rand(5,13)
							if(usr.ability==1) usr.reiryoku-=rand(5,10)
							if(usr.ability==2) usr.reiryoku-=rand(5,9)
							if(usr.ability==3) usr.reiryoku-=rand(5,7)
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
						sleep(10)
			else
				usr<<"You failed to activate your bow."
				usr.fatigue+=rand(0,1)
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				usr.doing=1
				spawn(50) usr.doing=0
/*Inoue: Fairies*/
mob/orihime/verb
	FairyRelease()
		set name="Shun Shun Rikka"
		set category=null
		if(usr.hougpower||usr.tubehit) return
		if(usr.animating||usr.usingkesshun||usr.inyoruichichallenge) return
		var/roar=0
		if(usr.inrelease)
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			usr.reiryokuupgrade=0
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.inrelease=0
			usr.attackspeed=11
			usr<<"You end your release."
			spawn()
				usr.dir=SOUTH
				usr.Frozen=1
				var/obj/B=new(usr.loc)
				B.layer=MOB_LAYER+1
				B.icon='Fairies Creation.dmi'
				flick("flick2",B)
				roar=usr.safe
				usr.safe=1
				spawn(16)
					if(src)
						usr.safe=roar
						usr.Frozen=0
						for(var/obj/O in world) if(O.owner==usr) del(O)
					if(B) del(B)
			if(usr.bloodmistU)
				usr.Frozen=0
				usr.bloodmistU=0
				usr.doing=0
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.shikaicool=1
			spawn(300) if(usr) usr.shikaicool=0
			return
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.logtraining)
			usr<<"You're training something."
			return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.animating||usr.knockedout)
			usr<<"You cannot use this just yet. Wait."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(!usr.inrelease)
			spawn()
				usr.dir=SOUTH
				usr.Frozen=1
				var/obj/A=new(usr.loc)
				A.layer=MOB_LAYER+1
				A.icon='Fairies Creation.dmi'
				flick("flick",A)
				roar=usr.safe
				usr.safe=1
				spawn(16)
					if(src)
						usr.safe=roar
						usr.Frozen=0
					if(A) del(A)
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
				if(M&&M!=usr) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shun Shun Rikka!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shun Shun Rikka!", "OutputPane.battleoutput")
			usr.animating=0
			usr.inrelease=1
			usr.fairyrange=0
			usr.fairystam=0
			usr.fairystrength=0
			usr.fairyreiatsu=0
			usr.fairytracking=0
			usr.fairyshield=0
			spawn(15)if(src)
				var/obj/fairies/Fairy1/F1=new(usr.loc)
				F1.owner=usr
				var/obj/fairies/Fairy2/F2=new(usr.loc)
				F2.owner=usr
				var/obj/fairies/Fairy3/F3=new(usr.loc)
				F3.owner=usr
				var/obj/fairies/Fairy4/F4=new(usr.loc)
				F4.owner=usr
				var/obj/fairies/Fairy5/F5=new(usr.loc)
				F5.owner=usr
				var/obj/fairies/Fairy6/F6=new(usr.loc)
				F6.owner=usr
				fairies.Add(F1,F2,F3,F4,F5,F6)
			usr<<"Use F1-F6 to toggle between fairy passives."
			if(!usr.fairystrength)
				usr.strength=round(usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:1.3))
				usr.reiatsu=round(usr.Mreiatsu*(usr.ability==3?1.6:usr.ability==2?1.5:usr.ability==1?1.4:1.3))
				usr.attackspeed=(usr.speed==3?7:usr.speed==2?8:usr.speed==1?9:10)
			else
				usr.strength=round(usr.Mstrength*(usr.power==3?1.7:usr.power==2?1.6:usr.power==1?1.5:1.4))
				usr.reiatsu=round(usr.Mreiatsu*(usr.ability==3?1.7:usr.ability==2?1.6:usr.ability==1?1.5:1.4))
				usr.attackspeed=(usr.speed==3?6:usr.speed==2?7:usr.speed==1?8:9)
			while(usr.inrelease)
				if(usr.reiryoku<=10||!usr.inrelease)
					usr.inrelease=0
					if(usr.kesshundoing)
						usr.kesshundoing=0
						for(var/mob/orihime/trilink/K in usr.fairies) if(K&&K.owner==usr) del(K)
					usr.overlays-='fairies.dmi'
					usr.overlays-='fairies.dmi'
					spawn()
						usr.dir=SOUTH
						usr.Frozen=1
						var/obj/B=new(usr.loc)
						B.layer=MOB_LAYER+1
						B.icon='Fairies Creation.dmi'
						flick("flick2",B)
						roar=usr.safe
						usr.safe=1
						spawn(16)
							if(src)
								usr.safe=roar
								usr.Frozen=0
							if(B) del(B)
					usr<<"You have run out of reiatsu."
					usr.overlays-='fairies.dmi'
					if(usr.usingkesshun)
						for(var/mob/orihime/trilink/K in usr.fairies) if(K&&K.owner==usr) del(K)
						for(var/obj/fairies/Fairy2/F2 in usr.fairies) if(F2&&F2.owner==usr) F2.invisibility=0
						for(var/obj/fairies/Fairy3/F3 in usr.fairies) if(F3&&F3.owner==usr) F3.invisibility=0
						for(var/obj/fairies/Fairy5/F5 in usr.fairies) if(F5&&F5.owner==usr) F5.invisibility=0
						usr.usingkesshun=0
						usr.bloodmistU=0
						usr<<"You stop Santen Kesshun."
						usr.randomhit=2
						usr.kesshundoing=0
					usr.strength=usr.Mstrength
					usr.reiatsu=usr.Mreiatsu
					usr.defense=usr.Mdefense
					usr.reiryokuupgrade=0
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.inrelease=0
					usr.attackspeed=11
					usr<<"You end your release."
					for(var/obj/O in world) if(O.owner==usr) del(O)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					usr.shikaicool=1
					spawn(300) if(usr) usr.shikaicool=0
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					break
				else
					if(usr.ability==0) usr.reiryoku-=rand(5,13)
					if(usr.ability==1) usr.reiryoku-=rand(5,10)
					if(usr.ability==2) usr.reiryoku-=rand(5,9)
					if(usr.ability==3) usr.reiryoku-=rand(5,7)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					sleep(10)
/*Weaponist: Rage*/
mob/Weaponist/verb
	Rage()
		set category=null
		if(usr.animating||usr.tubehit) return
		if(usr.hougpower) return
		if(usr.inshikai)
			if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.inshikai=0
			usr.inbankai=0
			usr<<"You end your release."
			usr.overlays-=/obj/rage/aura
			usr.overlays-=/obj/rage/auratop
			if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
			if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
			usr.overlays-=/obj/rage/aura
			usr.overlays-=/obj/rage/auratop
			usr.shikaicool=1
			spawn(3200) usr.shikaicool=0
			return
		if(usr.momentum<70)
			usr<<"70% momentum required."
			return
		if(!usr.certify2)
			usr<<"You require certification two."
			return
		if(usr.hasusedtaunt)
			usr<<"You just taunted the enemy, clear indication you are not raged! There is a five minute cooldown on taunt, wait until the cooldown ends."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.inyoruichichallenge) return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shikaicool||usr.animating)
			usr<<"You cannot use this just yet. Wait."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(!usr.inshikai)
			view()<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] becomes enraged for some unknown reason and lashes out!", "OutputPane.battleoutput")
			usr.inshikai=1
			usr.animating=1
			spawn(10) if(usr) usr.animating=0
			usr.overlays+=/obj/rage/auratop
			usr.overlays+=/obj/rage/aura
			usr.strength=usr.Mstrength
			usr.reiatsu=usr.Mreiatsu
			usr.defense=usr.Mdefense
			usr.reiryokuupgrade=0
			usr.strength=round(usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:1.3))
			usr.defense=round(usr.Mdefense*(usr.speed==3?1.4:usr.speed==2?1.3:usr.speed==1?1.2:1.1))
			if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
				if(usr.intournament) usr.tournamentstam=1
				usr.stam+=rand((usr.ability==3?1000:usr.ability==2?750:usr.ability==1?500:250),(usr.ability==3?3000:usr.ability==2?2500:usr.ability==1?2000:1500))
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			spawn while(usr.inshikai)
				if(usr.reiryoku<=41)
					if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.inshikai=0
					usr.inbankai=0
					usr<<"You end your release."
					usr.overlays-=/obj/rage/aura
					usr.overlays-=/obj/rage/auratop
					usr.attackspeed=11
					usr.overlays-=/obj/rage/aura
					if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
					if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
					usr.overlays-=/obj/rage/auratop
					usr.shikaicool=1
					spawn(3200) if(usr) usr.shikaicool=0
					usr<<"You have run out of reiatsu."
					break
				else
					if(usr.ability==0) usr.reiryoku-=rand(8,16)
					if(usr.ability==1) usr.reiryoku-=rand(8,13)
					if(usr.ability==2) usr.reiryoku-=rand(8,11)
					if(usr.ability==3) usr.reiryoku-=rand(7,9)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					sleep(10)
//Vaizard: Mask
mob/vaizard
	verb
		Mask()
			set category = null
			if(usr.hougpower||usr.tubehit) return
			var/roar=0
			if(src.invaizard)
				if(src.vaiboosted)
					src.vaiboosted=0
					if(src.mask==1) src.strength-=round(((src.Mstrength*1.1)-src.Mstrength))
					if(src.mask==2) src.defense-=round(((src.Mdefense*1.1)-src.Mdefense))
					if(src.mask==3) src.reiatsu-=round(((src.Mreiatsu*1.1)-src.Mreiatsu))
					if(src.mask==4) src.reiryokuupgrade-=round(((src.Mreiryoku*1.1)-src.Mreiryoku))
				src.doing=1
				src.invaizard=0
				src.vaicool=1
				src.vaizardtime=src.Mvaizardtime
				src<<"You end your release."
				if(src.viewstat!=5&&!src.statdly) src.Stats2()
				spawn(600) if(src) vaicool=0
				spawn(40) if(src) doing=0
				src.dir=SOUTH
				var/obj/A=new(usr.loc)
				A.layer=MOB_LAYER+1
				A.icon='VaiMaskRemoval.dmi'
				flick("Vai[maskicon]",A)
				overlays-='ichigomask.dmi'
				overlays-='Vaizard mask2.dmi'
				overlays-='Vaizard mask3.dmi'
				overlays-='Vaizard mask4.dmi'
				overlays-='Vaizard mask6.dmi'
				overlays-='Vaizard mask5.dmi'
				overlays-='Vaizard mask1.dmi'
				overlays-='Vaizard mask7.dmi'
				roar=src.safe
				src.safe=1
				src.animating=1
				spawn(6) if(src)
					src.safe=roar
					src.animating=0
				spawn(14) if(A) del(A)
				return
			if(src.doing||src.viewing||src.gigai||src.animating||src.knockedout||src.Frozen||src.stunned||src.animating) return
			if(src.resting||src.vaicool||src.reiryoku<=10)
				src<<"[resting ? "Not while resting." : vaicool ? "You can't use this yet, wait a bit." : "You don't have enough reiryoku."]"
				return
			invaizard = 1
			if(!src.chosenmask1)
				var/int=input(src,"1.)+Strength || 2.)+Defense/Stamina Regen || 3.)+Reiatsu/Cero Upgrade || 4.) +Reiryoku/Reiryoku Regen || 5.)Stamina+Reiryoku Regen/Fatigueless Cero || 6.)","Vaizard Mask") as num
				int=max(1,min(8,int))
				mask=int
				maskicon=int
				chosenmask1=1
			src.dir=SOUTH
			roar=src.safe
			src.animating=1
			src.safe=1
			var/obj/A=new(usr.loc)
			A.layer=MOB_LAYER+1
			A.icon='VaiMaskCreation.dmi'
			flick("Vai[maskicon]",A)
			spawn(14)
				if(src)
					src.safe=roar
					src.animating=0
					switch(maskicon)
						if(1) overlays+='Vaizard mask1.dmi'
						if(2) overlays+='ichigomask.dmi'
						if(3) overlays+='Vaizard mask2.dmi'
						if(4) overlays+='Vaizard mask3.dmi'
						if(5) overlays+='Vaizard mask4.dmi'
						if(6) overlays+='Vaizard mask5.dmi'
						if(7) overlays+='Vaizard mask6.dmi'
						if(8) overlays+='Vaizard mask7.dmi'
				if(A) del(A)
			src.vaizardtime=(level/2)
			src.Mvaizardtime=(level/2)
			if(src.invaizard&&!src.vaiboosted)
				src.vaiboosted=1
				if(src.mask==1) src.strength+=round(((src.Mstrength*1.1)-src.Mstrength))
				if(src.mask==2) src.defense+=round(((src.Mdefense*1.1)-src.Mdefense))
				if(src.mask==3) src.reiatsu+=round(((src.Mreiatsu*1.1)-src.Mreiatsu))
				if(src.mask==4) src.reiryokuupgrade+=round(((src.Mreiryoku*1.1)-src.Mreiryoku))
			if(src.viewstat!=5&&!src.statdly) src.Stats2()
			spawn() while(src.invaizard)
				if(src.vaizardtime<1||src.knockedout)
					if(src.vaiboosted)
						src.vaiboosted=0
						if(src.mask==1) src.strength-=round(((src.Mstrength*1.1)-src.Mstrength))
						if(src.mask==2) src.defense-=round(((src.Mdefense*1.1)-src.Mdefense))
						if(src.mask==3) src.reiatsu-=round(((src.Mreiatsu*1.1)-src.Mreiatsu))
						if(src.mask==4) src.reiryokuupgrade-=round(((src.Mreiryoku*1.1)-src.Mreiryoku))
						if(src.strength<src.Mstrength) src.strength=src.Mstrength
						if(src.reiatsu<src.Mreiatsu) src.reiatsu=src.Mreiatsu
						if(src.defense<src.Mdefense) src.defense=src.Mdefense
						if(src.reiryokuupgrade<0) src.reiryokuupgrade=0
						if(src.stam>src.Mstam) src.stam=usr.Mstam
					src.doing=1
					src.vaicool=1
					src.vaizardtime=src.Mvaizardtime
					src<<"You have run out of time."
					spawn(600) if(src) vaicool=0
					spawn(40) if(src) doing=0
					invaizard=0
					src.dir=SOUTH
					var/obj/B=new(usr.loc)
					B.layer=MOB_LAYER+1
					B.icon='VaiMaskRemoval.dmi'
					flick("Vai[mask]",B)
					overlays-='ichigomask.dmi'
					overlays-='Vaizard mask2.dmi'
					overlays-='Vaizard mask6.dmi'
					overlays-='Vaizard mask3.dmi'
					overlays-='Vaizard mask4.dmi'
					overlays-='Vaizard mask5.dmi'
					overlays-='Vaizard mask1.dmi'
					overlays-='Vaizard mask7.dmi'
					roar=src.safe
					src.animating=1
					src.safe=1
					spawn(6) if(src)
						src.safe=roar
						src.animating=0
					spawn(14) if(B) del(B)
					break
				vaizardtime -= 1
				if(src.viewstat!=5&&!src.statdly) src.Stats2()
				sleep(10)