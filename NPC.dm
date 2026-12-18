mob/bystander
	NPC=1
	New()
		..()
		if(src.name!="|NPC| Trohan"&&src.name!="|NPC| Hyren"&&src.name!="|NPC| Buster"&&src.name!="|Figure NPC| Tsuki") src.overlays+='!.dmi'
		if(src.gender=="male"&&!src.wanderingsoul)
			if(src.name=="|NPC| Trohan"||src.name=="|NPC| Hyren"||src.name=="|NPC| Buster"||src.name=="|Figure NPC| Tsuki")
				if(src.name=="|NPC| Trohan")
					src.icon='Shinigami Base.dmi'
					src.overlays+='espadasuit.dmi'
					var/icon/I=new('hair renji.dmi')
					I.icon+=rgb(150,0,0)
					usr.overlays+=I
					del(I)
					var/icon/I2 = new('headband.dmi')
					I2.icon+=rgb(150,150,150)
					usr.overlays+=I2
					del(I2)
				if(src.name=="|NPC| Hyren")
					src.icon='Shinigami Base.dmi'
					src.overlays+='Bleachshoes.dmi'
					src.overlays+='Suit.dmi'
					src.overlays+='Shades.dmi'
					src.overlays+='hair sado.dmi'
				if(src.name=="|NPC| Buster")
					src.icon='Shinigami Base.dmi'
					src.overlays+='Bleachshoes.dmi'
					src.overlays+='BleachPants.dmi'
					var/icon/I=new('BleachShirt.dmi')
					I.icon+=rgb(60,0,60)
					usr.overlays+=I
					del(I)
					src.overlays+='Shades.dmi'
					var/icon/I2=new('hair kira.dmi')
					I2.icon+=rgb(60,111,122)
					usr.overlays+=I2
					del(I2)
				if(src.name=="|Figure NPC| Tsuki")
					src.icon='ShinigamiFem Base.dmi'
					src.overlays+='Bleachshoes.dmi'
					var/icon/I=new('Chick hair.dmi')
					I.icon+="#ffcccc"
					usr.overlays+=I
					del(I)
					src.overlays+='maid.dmi'
			else
				switch(rand(1,3))
					if(1) src.icon='Shinigami Base.dmi'
					if(2) src.icon='Shinigami Base Tan.dmi'
					if(3) src.icon='Shinigami Base Black.dmi'
				if(src.icon=='Shinigami Base.dmi'||src.icon=='Shinigami Base Tan.dmi'||src.icon=='Shinigami Base Black.dmi')
					switch(rand(1,10))
						if(1) src.overlays+='npcattire/mshirt1.dmi'
						if(2) src.overlays+='npcattire/mshirt2.dmi'
						if(3) src.overlays+='npcattire/mshirt3.dmi'
						if(4) src.overlays+='npcattire/mshirt4.dmi'
						if(5) src.overlays+='npcattire/mshirt5.dmi'
						if(6) src.overlays+='npcattire/mshirt6.dmi'
						if(7) src.overlays+='npcattire/mshirt7.dmi'
						if(8) src.overlays+='npcattire/mshirt8.dmi'
						if(9) src.overlays+='npcattire/mshirt9.dmi'
						if(10) src.overlays+='npcattire/mshirt10.dmi'
					switch(rand(1,10))
						if(1) src.overlays+='npcattire/pants1.dmi'
						if(2) src.overlays+='npcattire/pants2.dmi'
						if(3) src.overlays+='npcattire/pants3.dmi'
						if(4) src.overlays+='npcattire/pants4.dmi'
						if(5) src.overlays+='npcattire/pants5.dmi'
						if(6) src.overlays+='npcattire/pants6.dmi'
						if(7) src.overlays+='npcattire/pants7.dmi'
						if(8) src.overlays+='npcattire/pants8.dmi'
						if(9) src.overlays+='npcattire/pants9.dmi'
						if(10) src.overlays+='npcattire/pants10.dmi'
					switch(rand(1,10))
						if(1) src.overlays+='npcattire/shoes1.dmi'
						if(2) src.overlays+='npcattire/shoes2.dmi'
						if(3) src.overlays+='npcattire/shoes3.dmi'
						if(4) src.overlays+='npcattire/shoes4.dmi'
						if(5) src.overlays+='npcattire/shoes5.dmi'
						if(6) src.overlays+='npcattire/shoes6.dmi'
						if(7) src.overlays+='npcattire/shoes7.dmi'
						if(8) src.overlays+='npcattire/shoes8.dmi'
						if(9) src.overlays+='npcattire/shoes9.dmi'
						if(10) src.overlays+='npcattire/shoes10.dmi'
					switch(rand(1,50))
						if(1) src.overlays+='npcattire/afro1.dmi'
						if(2) src.overlays+='npcattire/afro2.dmi'
						if(3) src.overlays+='npcattire/afro3.dmi'
						if(4) src.overlays+='npcattire/afro4.dmi'
						if(5) src.overlays+='npcattire/afro5.dmi'
						if(6) src.overlays+='npcattire/gin1.dmi'
						if(7) src.overlays+='npcattire/gin2.dmi'
						if(8) src.overlays+='npcattire/gin3.dmi'
						if(9) src.overlays+='npcattire/gin4.dmi'
						if(10) src.overlays+='npcattire/gin5.dmi'
						if(11) src.overlays+='npcattire/ichigo1.dmi'
						if(12) src.overlays+='npcattire/ichigo2.dmi'
						if(13) src.overlays+='npcattire/ichigo3.dmi'
						if(14) src.overlays+='npcattire/ichigo4.dmi'
						if(15) src.overlays+='npcattire/ichigo5.dmi'
						if(16) src.overlays+='npcattire/kenpachi1.dmi'
						if(17) src.overlays+='npcattire/kenpachi2.dmi'
						if(18) src.overlays+='npcattire/kenpachi3.dmi'
						if(19) src.overlays+='npcattire/kenpachi4.dmi'
						if(20) src.overlays+='npcattire/kenpachi5.dmi'
						if(21) src.overlays+='npcattire/kira1.dmi'
						if(22) src.overlays+='npcattire/kira2.dmi'
						if(23) src.overlays+='npcattire/kira3.dmi'
						if(24) src.overlays+='npcattire/kira4.dmi'
						if(25) src.overlays+='npcattire/kira5.dmi'
						if(26) src.overlays+='npcattire/renji1.dmi'
						if(27) src.overlays+='npcattire/renji2.dmi'
						if(28) src.overlays+='npcattire/renji3.dmi'
						if(29) src.overlays+='npcattire/renji4.dmi'
						if(30) src.overlays+='npcattire/renji5.dmi'
						if(31) src.overlays+='npcattire/sado1.dmi'
						if(32) src.overlays+='npcattire/sado2.dmi'
						if(33) src.overlays+='npcattire/sado3.dmi'
						if(34) src.overlays+='npcattire/sado4.dmi'
						if(35) src.overlays+='npcattire/sado5.dmi'
						if(36) src.overlays+='npcattire/toushirou1.dmi'
						if(37) src.overlays+='npcattire/toushirou2.dmi'
						if(38) src.overlays+='npcattire/toushirou3.dmi'
						if(39) src.overlays+='npcattire/toushirou4.dmi'
						if(40) src.overlays+='npcattire/toushirou5.dmi'
						if(41) src.overlays+='npcattire/ukitake1.dmi'
						if(42) src.overlays+='npcattire/ukitake2.dmi'
						if(43) src.overlays+='npcattire/ukitake3.dmi'
						if(44) src.overlays+='npcattire/ukitake4.dmi'
						if(45) src.overlays+='npcattire/ukitake5.dmi'
		if(src.gender=="female"&&!src.wanderingsoul)
			switch(rand(1,3))
				if(1) src.icon='ShinigamiFem Base.dmi'
				if(2) src.icon='ShinigamiFem Tan.dmi'
				if(3) src.icon='ShinigamiFem Black.dmi'
			if(src.icon=='ShinigamiFem Base.dmi'||src.icon=='ShinigamiFem Tan.dmi'||src.icon=='ShinigamiFem Black.dmi')
				switch(rand(1,10))
					if(1) src.overlays+='npcattire/fshirt1.dmi'
					if(2) src.overlays+='npcattire/fshirt2.dmi'
					if(3) src.overlays+='npcattire/fshirt3.dmi'
					if(4) src.overlays+='npcattire/fshirt4.dmi'
					if(5) src.overlays+='npcattire/fshirt5.dmi'
					if(6) src.overlays+='npcattire/fshirt6.dmi'
					if(7) src.overlays+='npcattire/fshirt7.dmi'
					if(8) src.overlays+='npcattire/fshirt8.dmi'
					if(9) src.overlays+='npcattire/fshirt9.dmi'
					if(10) src.overlays+='npcattire/fshirt10.dmi'
				switch(rand(1,10))
					if(1) src.overlays+='npcattire/pants1.dmi'
					if(2) src.overlays+='npcattire/pants2.dmi'
					if(3) src.overlays+='npcattire/pants3.dmi'
					if(4) src.overlays+='npcattire/pants4.dmi'
					if(5) src.overlays+='npcattire/pants5.dmi'
					if(6) src.overlays+='npcattire/pants6.dmi'
					if(7) src.overlays+='npcattire/pants7.dmi'
					if(8) src.overlays+='npcattire/pants8.dmi'
					if(9) src.overlays+='npcattire/pants9.dmi'
					if(10) src.overlays+='npcattire/pants10.dmi'
				switch(rand(1,10))
					if(1) src.overlays+='npcattire/shoes1.dmi'
					if(2) src.overlays+='npcattire/shoes2.dmi'
					if(3) src.overlays+='npcattire/shoes3.dmi'
					if(4) src.overlays+='npcattire/shoes4.dmi'
					if(5) src.overlays+='npcattire/shoes5.dmi'
					if(6) src.overlays+='npcattire/shoes6.dmi'
					if(7) src.overlays+='npcattire/shoes7.dmi'
					if(8) src.overlays+='npcattire/shoes8.dmi'
					if(9) src.overlays+='npcattire/shoes9.dmi'
					if(10) src.overlays+='npcattire/shoes10.dmi'
				switch(rand(1,35))
					if(1) src.overlays+='npcattire/gin1.dmi'
					if(2) src.overlays+='npcattire/gin2.dmi'
					if(3) src.overlays+='npcattire/gin3.dmi'
					if(4) src.overlays+='npcattire/gin4.dmi'
					if(5) src.overlays+='npcattire/gin5.dmi'
					if(6) src.overlays+='npcattire/kira1.dmi'
					if(7) src.overlays+='npcattire/kira2.dmi'
					if(8) src.overlays+='npcattire/kira3.dmi'
					if(9) src.overlays+='npcattire/kira4.dmi'
					if(10) src.overlays+='npcattire/kira5.dmi'
					if(11) src.overlays+='npcattire/ukitake1.dmi'
					if(12) src.overlays+='npcattire/ukitake2.dmi'
					if(13) src.overlays+='npcattire/ukitake3.dmi'
					if(14) src.overlays+='npcattire/ukitake4.dmi'
					if(15) src.overlays+='npcattire/ukitake5.dmi'
					if(16) src.overlays+='npcattire/hair1.dmi'
					if(17) src.overlays+='npcattire/hair2.dmi'
					if(18) src.overlays+='npcattire/hair3.dmi'
					if(19) src.overlays+='npcattire/hair4.dmi'
					if(20) src.overlays+='npcattire/hair5.dmi'
					if(21) src.overlays+='npcattire/rukia1.dmi'
					if(22) src.overlays+='npcattire/rukia2.dmi'
					if(23) src.overlays+='npcattire/rukia3.dmi'
					if(24) src.overlays+='npcattire/rukia4.dmi'
					if(25) src.overlays+='npcattire/rukia5.dmi'
					if(26) src.overlays+='npcattire/hinamori1.dmi'
					if(27) src.overlays+='npcattire/hinamori2.dmi'
					if(28) src.overlays+='npcattire/hinamori3.dmi'
					if(29) src.overlays+='npcattire/hinamori4.dmi'
					if(30) src.overlays+='npcattire/hinamori5.dmi'
					if(31) src.overlays+='npcattire/lisa1.dmi'
					if(32) src.overlays+='npcattire/lisa2.dmi'
					if(33) src.overlays+='npcattire/lisa3.dmi'
					if(34) src.overlays+='npcattire/lisa4.dmi'
					if(35) src.overlays+='npcattire/lisa5.dmi'
				if(src.name=="|NPC| 3"||src.name=="|NPC| Ryuu") src.overlays+='soulchain.dmi'
	BystanderKara1
		gender="male"
		name="|NPC| Ichiro"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findprofessor!=7&&usr.level<300)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Nice day out huh? Always pretty quiet in this town.", "OutputPane.battleoutput")
					sleep(20)
					usr<<"To activate the Trapped Family quest, you require a good grade from the professor and level 300."
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>'Course, just between you and me, I'm been seeing some pretty weird stuff around here lately. You better watch yourself...", "OutputPane.battleoutput")
				else
					if(usr.familyquest==0)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Sup dude, check this newspaper article out. Apparantly, this chick who lived a few blocks away from the hospital died while saving a family 10 years ago. People have been reporting seeing her near apartments! Wouldn't it be crazy if she was back from the dead to get revenge or something? To bad...she looked SOOO good...", "OutputPane.battleoutput")
						sleep(30)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>She is attractive, but whats more interesting is the story of her death being mysterious and so close to a hospital... I better go ask people at the hospital for more information.", "OutputPane.battleoutput")
						if(!usr.mob1)
							usr.npctalks+=1
							usr.mob1=1
							usr.objective="Talk to someone at a park near apartments for more information."
							usr.familyquest=1
							if(usr.npctalks==15)
								if(!usr.certify1&&!usr.certify2)
									usr.certify1=1
									usr<<"<font color=silver>Achievement! You've upgraded on certification."
								else if(!usr.certify2)
									usr.certify2=1
									usr<<"<font color=silver>Achievement! You've upgraded on certification."
					else
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Nice day out huh? Always pretty quiet in this town.", "OutputPane.battleoutput")
						sleep(20)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>'Course, just between you and me, I'm been seeing some pretty weird stuff around here lately. You better watch yourself...", "OutputPane.battleoutput")
	BystanderKara2
		gender="male"
		name="|NPC| Jinga"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>What? You want to start something?", "OutputPane.battleoutput")
				sleep(30)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>That's what I thought. Now piss off.", "OutputPane.battleoutput")
				if(!usr.mob2)
					usr.npctalks+=1
					usr.mob2=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderSchool3
		gender="male"
		name="|NPC| Makoto"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findprofessor<=5&&usr.findprofessor>=2)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>That sounds interesting, I'll fill it out.", "OutputPane.battleoutput")
					usr.Frozen=1
					sleep(40)
					usr.Frozen=0
					alert(usr,"Makoto hands you the completed survey.")
					if(!usr.mob3)
						usr.npctalks+=1
						usr.findprofessor+=1
						usr.mob3=1
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
				else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hello.", "OutputPane.battleoutput")
	BystanderDeadGirl4
		name="|NPC| Mari"
		gender="female"
		invisibility=1
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.familyquest==0||usr.familyquest>=7)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>You...", "OutputPane.battleoutput")
					sleep(20)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>You can see me?", "OutputPane.battleoutput")
				else
					if(usr.familyquest==2)
						usr.objective="Go up floor by floor and save the family from the intruding hollows and return to Mari."
						if(usr.in_team) usr.distribute_exp(3000,"Special",usr)
						else
							usr.exp+=3000
							usr<<"+3000 experience."
						usr.familyquest=3
						usr.LevelUp()
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Can you see me?!? Your name is [usr] right??? You have to save the innocent family inside this apartment! They have no idea the dangerous creatures inside! I beg of you please save them! If you succeed please return and tell me the news...", "OutputPane.battleoutput")
						sleep(30)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>So she's been reappearing to warn people of hollows! This must be the reason she died...well I should respect the wishes of someone so honorable.", "OutputPane.battleoutput")
						if(!usr.mob4)
							usr.npctalks+=1
							usr.mob4=1
							if(usr.npctalks==15)
								if(!usr.certify1&&!usr.certify2)
									usr.certify1=1
									usr<<"<font color=silver>Achievement! You've upgraded on certification."
								else if(!usr.certify2)
									usr.certify2=1
									usr<<"<font color=silver>Achievement! You've upgraded on certification."
					if(usr.familyquest==6)
						usr.objective="Pass on the last words of the Nurse's sister."
						if(usr.in_team) usr.distribute_exp(3500,"Special",usr)
						else
							usr.exp+=3500
							usr<<"+3500 experience."
						usr.familyquest=7
						usr.LevelUp()
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Thank you [usr], but I have one final request before I can pass on. Please tell my sister that I care for her and she will always be my true hero for saving lives.", "OutputPane.battleoutput")
						sleep(30)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>What a great woman, guess I should respect her wishes and see the Nurse.", "OutputPane.battleoutput")
	BystanderTutorialFront5
		name="|NPC| Hisaaki"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hey there man! Its great to see new faces around these parts, gets kind of boring ya know? I guess you were talking to those guys insidE.. Well, the professor told me to tell the people I see leaving to meet up with him. Head to the school just right of here, he's inside.", "OutputPane.battleoutput")
				sleep(40)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Ugh...having to go to classes just after coming out of a coma. Guess I got to do what I have to do.", "OutputPane.battleoutput")
				if(!usr.mob5)
					usr.npctalks+=1
					usr.mob5=1
					usr.findprofessor=1
					if(usr.in_team) usr.distribute_exp(100,"Special",usr)
					else
						usr.exp+=100
						usr<<"+8000000 experience."
					usr.objective="Find and talk to the professor."
					usr.LevelUp()
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderProfessor
		name="|NPC| Professor"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findprofessor<8)
					if(usr.findprofessor==1)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hello young man, the curriculum has changed a bit so I'll be taking over for now. So, allow me to tell you about myself. I have an interest in the paranormal, so I study and always ask my new students to carry out a survey asking 3 individuals their opinion. Go ahead and ask 3 of the students in this school.", "OutputPane.battleoutput")
						sleep(40)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>This guy needs a new hobby, anyway surveys are easy.", "OutputPane.battleoutput")
						if(!usr.mobP)
							usr.npctalks+=1
							usr.mobP=1
							usr.findprofessor=2
							usr.objective="Talk to Students, after speaking to 3 students return to the professor."
							usr.LevelUp()
							if(usr.npctalks==15)
								if(!usr.certify1&&!usr.certify2)
									usr.certify1=1
									usr<<"<font color=silver>Achievement! You've upgraded on certification."
								else if(!usr.certify2)
									usr.certify2=1
									usr<<"<font color=silver>Achievement! You've upgraded on certification."
					else
						if(usr.findprofessor==0) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hello young man.", "OutputPane.battleoutput")
						else
							if(usr.findprofessor==5)
								usr.objective="Find this strange man known as Akane and convince him to fill out a form depicting what he saw."
								if(usr.in_team) usr.distribute_exp(200,"Special",usr)
								else
									usr.exp+=200
									usr<<"+200 experience."
								usr.findprofessor=6
								usr.LevelUp()
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I see, they all think they don't exist. Young man, I have seen many things in my day and I have the feeling we're protected by something that can't be explained through conventional means. I know of a retired scientist named Akane. He claims to have seen such spirits but no one believes him. Can you have him write a detailed documentation of his findings?", "OutputPane.battleoutput")
								sleep(40)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>The unexplained usually isn't suppose to be sought after... but I suppose this will get me an A.", "OutputPane.battleoutput")
							if(usr.findakane==1&&usr.findprofessor==6)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I see, so he is in a bit of a pinch huh. There is nothing I can do but call this number of an old friend of mine. Go back to Akane, my old acquaintance is very quick. ", "OutputPane.battleoutput")
								usr.objective="Go back to Akane."
								if(usr.in_team) usr.distribute_exp(400,"Special",usr)
								else
									usr.exp+=400
									usr<<"+400 experience."
								usr.findprofessor=7
								usr.LevelUp()
								sleep(40)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Really don't want to walk back and forth doing all this...but an A is what I need to pass! Better go find that crazy quack doctor. ", "OutputPane.battleoutput")
							if(usr.findakane==7)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Thank you [usr], I don't know how I can ever repay you. However...there is one thing. I think you should learn more about these creatures and I know just the man to tell you. However I don't know how to reach him since he cut contact with me, but his house is at the northwest area of this city see if you can reach him if possible. Oh and heres your A+ you deserve it!", "OutputPane.battleoutput")
								usr.findprofessor=8
								usr.objective="N/A"
								if(usr.in_team) usr.distribute_exp(700,"Special",usr)
								else
									usr.exp+=700
									usr<<"+700 experience."
								usr.LevelUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>How's my favorite student?", "OutputPane.battleoutput")
	BystanderFrontBarber6
		name="|NPC| Toshio"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Is that a new haircut?", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>HAHAHA, It really sucks, you should get a refund.", "OutputPane.battleoutput")
				if(!usr.mob6)
					usr.npctalks+=1
					usr.mob6=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderInsideSchoolMission
		name="|NPC| Zythe"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.level<200)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Sorry, this job seems to be too much for someone like you to handle. (Lv.200 Requirement.)", "OutputPane.battleoutput")
					return
				if(usr.level>=200&&usr.level<=400)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Thank god you're here! I keep hearing a bunch of strange noises coming from this room, would you check it out for me?", "OutputPane.battleoutput")
					sleep(25)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Thanks, I appreciate it.", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Sorry, this job is a waste of time for someone of your calibur.", "OutputPane.battleoutput")
	BystanderFemaleBeach7
		name="|NPC| Akane"
		gender="female"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findakane==7&&usr.findprofessor==8)
					if(usr.level>=500)
						if(usr.buntacollect) switch(alert(usr,"Do you wish to cancel your Bunta quest?",,"Yes","No")) if("Yes")
							usr.buntacollect=0
							usr.buntaparts=0
							usr.opobjective="N/A"
						if(!usr.buntacollect)
							if(!usr.akanecollect)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hey I don't know if you remember me, but I sure remember you! Perhaps you can slay more of these beasts for my research? If you can acquire 50 body parts of every type of hollow you can find, it'd be a very big help.", "OutputPane.battleoutput")
								switch(alert(usr,"Do you wish to accept this quest?",,"Yes","No"))
									if("Yes")
										usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Oh thank you, I'll be here when you finish!", "OutputPane.battleoutput")
										usr.akanecollect=1
										usr.akaneparts=0
										usr.opobjective="When collected 50 hollow parts, talk to Akane. You have [usr.akaneparts]."
									if("No") usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I understand, it's a tedious task.", "OutputPane.battleoutput")
							else
								if(usr.akaneparts>=50)
									usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Great! I don't know how I could ever repay you.", "OutputPane.battleoutput")
									if(usr.in_team) usr.distribute_exp(10000,"Special",usr)
									else
										usr.exp+=10000
										usr<<"+10000 experience."
									usr.akaneparts=0
									usr.akanecollect=0
									usr.opobjective="N/A"
									usr.LevelUp()
								else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hmm, this doesn't add to 50, keep trying!", "OutputPane.battleoutput")
						else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hmm, you seem to be busy, come back to me when you aren't.", "OutputPane.battleoutput")
					else usr<<"Level 500 required for this repeatable quest."
					return
				if(usr.findakane==0&&usr.findprofessor==6)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I seE..the professor has sent you. I...have seen these things he asks me of, but... I must warn you! These, creatures are all around us right now in the city! They always attack innocent people who simply walk by them and I don't know what to do. I tried several methods to stop them but my efforts were in vain. Please, run back and tell the professor I need all the help I can get!", "OutputPane.battleoutput")
					sleep(40)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Unsuccessful in receiving a report, but this seems like an urgent matter. Better contact the professor quickly!", "OutputPane.battleoutput")
					if(!usr.mob7)
						usr.npctalks+=1
						usr.mob7=1
						if(usr.in_team) usr.distribute_exp(300,"Special",usr)
						else
							usr.exp+=300
							usr<<"+300 experience."
						usr.objective="Find and notify the professor."
						usr.findakane=1
						usr.LevelUp()
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
				if(usr.findakane==1&&usr.findprofessor==7)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Thank god, its you! I recieved a book and device from a strange man with a straw hat. He said This tool can measure the power of ones spirit. He also told me Everyone who comes here with level 100 or under will most likely die on their 2nd visit. Forgive mE..but please. If possible, stay here until your level reads 100 or above before going back! I need you to go to my shack and bring back my Basics of Reiatsu book first though, it's just west of here.", "OutputPane.battleoutput")
					usr.objective="Bring Akane the Basics of Reiatsu book."
					sleep(30)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Yeah, got it.", "OutputPane.battleoutput")
					usr.findakane=2
				if(usr.findakane==3)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Here, obtain level 100 and return to me", "OutputPane.battleoutput")
					usr.objective="Acquire Level 100 and return to Akane"
					sleep(30)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Pfft Level 100 is nothing...better check what I have and tell him.", "OutputPane.battleoutput")
					usr.findakane=4
				if(usr.findakane==4&&usr.level>=150)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Ok you can head to the professor..just be cautious. There is a monster right by my shack... if you somehow figure a way to get rid of it, return to me and I'll work on a paper containing all that transpired.", "OutputPane.battleoutput")
					usr.objective="Defeat the Weak Hollow."
					sleep(30)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Killing those will be a walk in the park, time to demonstrate!", "OutputPane.battleoutput")
					usr.findakane=5
				if(usr.findakane==6)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>You...you truly are a great man! As promised here is all my material on these beasts! Make sure to give the professor my thanks for sending you here!", "OutputPane.battleoutput")
					usr.objective="Return to the professor with the documents."
					sleep(30)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Yes! I have those papers! I can feel the money coming for tuition flowing in!", "OutputPane.battleoutput")
					usr.findakane=7
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
	BystanderUraharaFront8
		gender="female"
		name="|NPC| Suzuya"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>The candy they sell here is REAAAALLLYYY good! You should buy some!", "OutputPane.battleoutput")
				if(!usr.mob8)
					usr.npctalks+=1
					usr.mob8=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderFemaleForest9
		name="|NPC| Kensuka"
		gender="female"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>...", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>...I see dead people.", "OutputPane.battleoutput")
				if(!usr.mob9)
					usr.npctalks+=1
					usr.mob9=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderVaiFront10
		name="|NPC| Gendho"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>HEY! Have you ever been in this building?", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I want to go in and check it out, but I hear it's haunted by spirits!", "OutputPane.battleoutput")
				sleep(30)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>If you decide to go in, let me know what you find, OK?", "OutputPane.battleoutput")
				if(!usr.mob10)
					usr.npctalks+=1
					usr.mob10=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderHospFront11
		name="|NPC| Nurse"
		gender="female"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findprofessor==8&&usr.findakane==7)
					if(usr.familyquest==0||usr.familyquest==8)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Oh dear, you look a little beat up! Maybe you should pop in here and take a little rest.", "OutputPane.battleoutput")
						sleep(20)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>A little bit of theraputic exercise might do you some good too!", "OutputPane.battleoutput")
					else
						if(usr.familyquest==1)
							usr.familyquest=2
							usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Listen you, my sister sacrificed herself to save a whole family! If you're going to harass me and use her image in such inhumane methods go away!!!", "OutputPane.battleoutput")
							sleep(30)
							usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Oh...I'm sorry for misjudging you. I've just been getting bothered by people lately about my sister. I supported her wish to save a whole family and decided to help out at this hospital so no one else has to make such a choice. If you're interested, I guess you can check out the house she passed away at...just go left to the first street light and up 2 apartments. Theres a family who are living there now though.", "OutputPane.battleoutput")
							sleep(30)
							usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Seems her sister trusted her sister made the right choice. I still want to know about these mystery appearances. I wonder if she is therE..?", "OutputPane.battleoutput")
							usr.objective="Find the spirit known as Mari."
							if(usr.in_team) usr.distribute_exp(2000,"Special",usr)
							else
								usr.exp+=2000
								usr<<"+2000 experience."
							usr.LevelUp()
							if(!usr.mob11)
								usr.npctalks+=1
								usr.mob11=1
								if(usr.npctalks==15)
									if(!usr.certify1&&!usr.certify2)
										usr.certify1=1
										usr<<"<font color=silver>Achievement! You've upgraded on certification."
									else if(!usr.certify2)
										usr.certify2=1
										usr<<"<font color=silver>Achievement! You've upgraded on certification."
						if(usr.familyquest==7)
							usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>She really said that? Well that gives me even more confidence in myself. Perhaps I can become a doctor very soon. On behalf of my sister I thank you!", "OutputPane.battleoutput")
							usr.objective="N/A"
							if(usr.in_team) usr.distribute_exp(4000,"Special",usr)
							else
								usr.exp+=4000
								usr<<"+4000 experience."
							usr.familyquest=8
							usr.LevelUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
	BystanderQOFront12
		name="|NPC| Hayate"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>What business do you have with us? If you don't have any reason to be here then you best be off.", "OutputPane.battleoutput")
				if(!usr.mob12)
					usr.npctalks+=1
					usr.mob12=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderCafeSchool13
		name="|NPC| Bunta"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findprofessor>=5)
					if(usr.akanecollect) switch(alert(usr,"Do you wish to cancel your Akane quest?",,"Yes","No")) if("Yes")
						usr.akaneparts=0
						usr.akanecollect=0
						usr.opobjective="N/A"
					if(!usr.akanecollect)
						if(!usr.buntacollect)
							usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hey there! I sure love my food!! Nothing beats waking up and going to a friends house with 2 cheeseburgers large fries and a giant cup of sprite. Think you can outeat me? I dare you to try! Wear this bracelet and eat a total of 20 times and come back! The bracelet will keep track of how many times you've eaten hahaha!", "OutputPane.battleoutput")
							switch(alert(usr,"Do you wish to accept this quest?",,"Yes","No"))
								if("Yes")
									usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hahaha I'll be here when you finish!", "OutputPane.battleoutput")
									usr.buntacollect=1
									usr.buntaparts=0
									usr.opobjective="When you've eaten 20 times, talk to Bunta."
								if("No") usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I knew you couldn't outeat the master.", "OutputPane.battleoutput")
						else
							if(usr.buntaparts>=20)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>BAH fine, you win.", "OutputPane.battleoutput")
								if(usr.in_team) usr.distribute_exp(4000,"Special",usr)
								else
									usr.exp+=4000
									usr<<"+4000 experience."
								usr.buntacollect=0
								usr.buntaparts=0
								usr.opobjective="N/A"
								usr.LevelUp()
							else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>HAHAHA trying to cheat? You didn't eat 20 times yet!", "OutputPane.battleoutput")
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Bah, talk to me when you aren't busy.", "OutputPane.battleoutput")
					return
				if(usr.findprofessor<=5&&usr.findprofessor>=2)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Can't you see I'm busy eating?!!! Just say yes to everything you're asking me to for the survey!", "OutputPane.battleoutput")
					if(!usr.mob13)
						usr.npctalks+=1
						usr.findprofessor+=1
						usr.mob13=1
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Uh hello? Eating here.", "OutputPane.battleoutput")
	BystanderBasketball14
		name="|NPC| Tenshi"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Nothing like a little bit of sparring to get the blood flowing!", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>You should try it yourself sometime!", "OutputPane.battleoutput")
				if(!usr.mob14)
					usr.npctalks+=1
					usr.mob14=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderSchool15
		name="|NPC| Rika"
		gender="female"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.findprofessor<=5&&usr.findprofessor>=2)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>I'm finishing the homework I got for class in the next hour just put what you would!", "OutputPane.battleoutput")
					if(!usr.mob15)
						usr.npctalks+=1
						usr.findprofessor+=1
						usr.mob15=1
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
				else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Zzzzz", "OutputPane.battleoutput")
	BystanderRukonBar16
		name="|NPC| Yoshitaka"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.familyquest<6&&usr.familyquest>=3)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Ahh!", "OutputPane.battleoutput")
					usr<<"Saved a family member."
					if(!usr.mob16)
						usr.npctalks+=1
						usr.mob16=1
						usr.familyquest+=1
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderAnywhere17
		name="|NPC| Kaiyo"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Fuck, I'm pretty damn hungry.", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Any chance you got some extra food to spare?", "OutputPane.battleoutput")
				if(!usr.mob17)
					usr.npctalks+=1
					usr.mob17=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderHouse18
		name="|NPC| Yuki"
		gender="female"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Woah, who told you you could come in? Do you enjoy walking into stranger's houses?", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hurry up and get out!", "OutputPane.battleoutput")
				if(!usr.mob18)
					usr.npctalks+=1
					usr.mob18=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderSpawn19
		name="|NPC| Ikki"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Another new arrival?", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>We've sure seen a lot of new guys today...", "OutputPane.battleoutput")
				if(!usr.mob19)
					usr.npctalks+=1
					usr.mob19=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderRukonBartender20
		name="|NPC| Letsuami"
		density=1
		gender="male"
		verb/Purchase()
			set src in oview(2)
			if(usr.shopping)return
			usr.Shop_Bar()
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Whacha need baby? I got all you'll ever need. ;)":"Yeah, the hell you want?"]", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"You lookin real good today honey, stay beautiful k":"Hurry up already, damn."]", "OutputPane.battleoutput")
				if(!usr.mob20)
					usr.npctalks+=1
					usr.mob20=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
				if(!usr.IShollow&&(!usr.ISshinigami||usr.representative))
					switch(input(usr,"I used to work for Seireitei and I've picked up handy tricks, you seem skilled enough to handle them. Wish to learn a kidou? || Shakkahou: 1000 Yen, 10 SP, makes an area damage of one tile when it explodes. (Does more damage than Byakurai) || Byakurai: 1500 Yen, 20 SP, pierces through enemies and stuns them for 1 second. (Weakest damage) || Soukatsui: 2000 Yen, 30 SP, the highest damager does severe wounds per hit at the cost of heightened fatigue loss. (Does most damage)","Kidou Purchase") in list ("Shakkahou","Byakurai","Soukatsui","Cancel"))
						if("Shakkahou")
							if(usr.yen>=1000&&usr.skillpoints>=10&&!usr.Lshakkahou)
								usr.yen-=1000
								usr.skillpoints-=10
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Have fun with it ;)":"There, now go."]", "OutputPane.battleoutput")
								usr.Lshakkahou=1
								usr.verbs+=/mob/kidou/verb/Shakkahou
								usr<<"You have learned Shakkahou."
							else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Don't look like you got the yen or sp baby, or you already got the tech :(.":"You don't got the yen, sp, or you got the tech."]", "OutputPane.battleoutput")
						if("Byakurai")
							if(usr.yen>=1500&&usr.skillpoints>=20&&!usr.Lbyakurai)
								usr.yen-=1500
								usr.skillpoints-=20
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Have fun with it ;)":"There, now go."]", "OutputPane.battleoutput")
								usr.Lbyakurai=1
								usr.verbs+=/mob/kidou/verb/Byakurai
								usr<<"You have learned Byakurai."
							else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Don't look like you got the yen or sp baby, or you already got the tech :(.":"You don't got the yen, sp, or you got the tech."]", "OutputPane.battleoutput")
						if("Soukatsui")
							if(usr.yen>=2000&&usr.skillpoints>=30&&!usr.Lsoukatsui)
								usr.yen-=2000
								usr.skillpoints-=30
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Have fun with it ;)":"There, now go."]", "OutputPane.battleoutput")
								usr.Lsoukatsui=1
								usr.verbs+=/mob/kidou/verb/Soukatsui
								usr<<"You have learned Soukatsui."
							else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>[usr.gender=="female"?"Don't look like you got the yen or sp baby, or you already got the tech :(.":"You don't got the yen, sp, or you got the tech."]", "OutputPane.battleoutput")
	BystanderFemRukonBar21
		name="|NPC| Ukio"
		density=1
		gender="female"
		verb
			Talk()
				set src in oview(1)
				if(usr.familyquest<6&&usr.familyquest>=3)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Ahh!", "OutputPane.battleoutput")
					usr<<"Saved a family member."
					if(!usr.mob21)
						usr.npctalks+=1
						usr.mob21=1
						usr.familyquest+=1
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderRukonBar22
		name="|NPC| Miso Honii"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.familyquest<6&&usr.familyquest>=3)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Ahh!", "OutputPane.battleoutput")
					usr<<"Saved a family member."
					if(!usr.mob22)
						usr.npctalks+=1
						usr.familyquest+=1
						usr.mob22=1
						if(usr.npctalks==15)
							if(!usr.certify1&&!usr.certify2)
								usr.certify1=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
							else if(!usr.certify2)
								usr.certify2=1
								usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderRukon23
		name="|NPC| Monta"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hey bro, how long have you been here?", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Me, I've been around for a good 100 years. And let me tell ya, it just gets more boring as time goes by.", "OutputPane.battleoutput")
				if(!usr.mob23)
					usr.npctalks+=1
					usr.mob23=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderDeadMaleKara24
		name="|NPC| Ryuu"
		gender="male"
		invisibility=1
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>What a way for me to go.. Getting hit by a freakin car.", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>That's some bullshit, ya know?", "OutputPane.battleoutput")
				if(!usr.mob24)
					usr.npctalks+=1
					usr.mob24=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderRukon25
		name="|NPC| Hiro"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Another boring day here in the Rukongai... Ever wish that you could get out of here?", "OutputPane.battleoutput")
				if(!usr.mob25)
					usr.npctalks+=1
					usr.mob25=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderLeon26
		name="|NPC| Zanzuken"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>DON'T BOTHER ME! I'm practicing my Capoeira and Kung-Fu.", "OutputPane.battleoutput")
				sleep(20)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>You laugh now, but I'll become more powerful than you can ever imaginE..", "OutputPane.battleoutput")
				flick("punch",src)
				sleep(6)
				src.dir=turn(src.dir,90)
				flick("punch",src)
				sleep(6)
				src.dir=turn(src.dir,90)
				flick("punch",src)
				sleep(6)
				src.dir=turn(src.dir,90)
				flick("punch",src)
				sleep(6)
				src.dir=turn(src.dir,90)
				flick("punch",src)
				if(!usr.mob26)
					usr.npctalks+=1
					usr.mob26=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderTrohan27
		name = "|NPC| Trohan"
		gender="male"
		density=1
		verb/Talk()
			set src in oview(2)
			if(usr.popup2) return
			if(usr.level<500||usr.trohanquest==2)
				switch(rand(1,2))
					if(1)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>Eww, get away from me you ugly freak.", "OutputPane.battleoutput")
						sleep(25)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>On second thought, standing next to you only enhances how good I look by comparison.", "OutputPane.battleoutput")
					if(2)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>*Scans you up and down as his soft, moist tongue caresses his lips*", "OutputPane.battleoutput")
						sleep(25)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>Lookin for a good time, sailor? ;)", "OutputPane.battleoutput")
				if(usr.trohanquest==2)
					sleep(25)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>Also, you're still on delay for [round(((usr.trohanquesttime+864000)-world.realtime)/36000)]hrs.", "OutputPane.battleoutput")

			else
				if(!usr.trohanquest)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>So, I have grown bored of this park and require entertainment. How about we play a game? How about you engage in combat with the rest of the scum around here by slaying Kurosaki, Ichigo and emerging victorious in a CTF, conquering Survival, as well as an Invasion? If you do I'll reward you for your dedication to the slaughter.", "OutputPane.battleoutput")
					usr.popup2=1
					switch(alert(usr,"Accept Quest: Trohan Challenge?","|NPC| Trohan","Accept","Decline"))
						if("Accept")
							usr.trohanquesttime=world.realtime
							usr.trohanquest=1
							usr.trohanquestinvasion=0
							usr.trohanquestsurvival=0
							usr.trohanquestCTF=0
							usr.trohanquestichigo=0
							usr.popup2=0
							usr<<"You've started the: Trohan Quest, complete it within 24hrs."
						if("Decline")
							usr.popup2=0
							return
				else
					if(usr.trohanquestichigo&&usr.trohanquestCTF&&usr.trohanquestinvasion&&usr.trohanquestsurvival)
						usr.trohanquest=2
						usr.trohanquesttime=world.realtime
						usr.trohanquestinvasion=0
						usr.trohanquestsurvival=0
						usr.trohanquestCTF=0
						usr.trohanquestichigo=0
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>Good, good. The blood you spilled sustains me another day. Here is your reward, sugar. Come back tomorrow, or when you're less ugly. Whichever comes first.", "OutputPane.battleoutput")
						if(usr.in_team) usr.distribute_exp((usr.level*(usr.level>1000?100:50)),"Special",usr)
						else
							usr.exp+=(usr.level*(usr.level>1000?100:50))
							usr<<"+[(usr.level*(usr.level>1000?100:50))] experience."
					else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Trohan says: <font color=#b0c4de>You currently have the following tasks to complete such as: (|[usr.trohanquestichigo?"":"Defeat Kurosaki, Ichigo|"][usr.trohanquestCTF?"":"CTF|"][usr.trohanquestsurvival?"":"Survival|"][usr.trohanquestinvasion?"":"Invasion"]|).", "OutputPane.battleoutput")
	BystanderHyren28
		name = "|NPC| Hyren"
		gender="male"
		density=1
		verb
			Talk()
				set src in oview(1)
				if(usr.shopping)return
				if(holdinghougyoku=="[usr.name]")
					src.quincyhit()
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Success!", "OutputPane.battleoutput")
					usr.Shop_Special()
				else
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Hello, seems you've found my little slice of paradise.", "OutputPane.battleoutput")
					sleep(15)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Down here grows a special ingredient which I've used to create a very unique item, but its still lacking one final peice - the Hougyoku, bring it to me and I'll sell you it.", "OutputPane.battleoutput")
					sleep(30)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>The exit? You get out the way you came in, hint hint. :)", "OutputPane.battleoutput")
				if(!usr.mob20)
					usr.npctalks+=1
					usr.mob20=1
					if(usr.npctalks==15)
						if(!usr.certify1&&!usr.certify2)
							usr.certify1=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
						else if(!usr.certify2)
							usr.certify2=1
							usr<<"<font color=silver>Achievement! You've upgraded on certification."
	BystanderBuster29
		name = "|NPC| Buster"
		gender="male"
		density=1
		verb/Purchase()
			set src in oview(2)
			if(usr.shopping)return
			if(usr.Lmask) usr.Shop_Vaizard()
			else usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Dude, don't even think about talking to me unless you want me to get rid of you.", "OutputPane.battleoutput")
	BystanderTsuki30
		name = "|Figure NPC| Tsuki"
		gender="male"
		density=1
		verb/Purchase()
			set src in oview(2)
			if(usr.shopping)return
			usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Welcome master, how may I serve you..? :3", "OutputPane.battleoutput")
			usr.Shop_Food()
//-Procs-------------------------------------------------------------------------
mob/var
	tmp/shopping=0
	mob1=0
	mob2=0
	mob3=0
	mob4=0
	mob5=0
	mob6=0
	mob7=0
	mob8=0
	mob9=0
	mob10=0
	mob11=0
	mob12=0
	mob13=0
	mob14=0
	mob15=0
	mob16=0
	mob17=0
	mob18=0
	mob19=0
	mob20=0
	mob21=0
	mob22=0
	mob23=0
	mob24=0
	mob25=0
	mob26=0
mob/SYSTEM
	BLN
		name="BLN"
mob/var/reiatsutalked=0
mob/NPCs
	/*OriginBLN
		name="Origin of BLN"
		icon='waterprison.dmi'
		pixel_x=16
		NPC=1
		verb/Talk()
			set src in oview(3)
			if(usr.level<1400||usr.popup2)
				usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>...", "OutputPane.battleoutput")
				return
			usr.popup2=1
			usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Complete the puzzle and obtain a prize, are you up for the challenge?", "OutputPane.battleoutput")
			switch(alert("Would you like to try the puzzle?","Origin of BLN","Yes","No"))
				if("Yes")
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>To exit the puzzle, simply click the center. Also, you'll need speakers with the sound turned on.", "OutputPane.battleoutput")
					usr.viewingtestness=1
					for(var/obj/testmovers/testmoverC/A in world)
						usr.client.eye=A
						usr.client.perspective=EYE_PERSPECTIVE
						break
					usr.popup2=0
				if("No")
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Very well, not everyone has the intelligence to complete this anyways.", "OutputPane.battleoutput")
					usr.popup2=0*/
	OriginBLN
		name="Origin of BLN"
		icon='waterprison.dmi'
		NPC=1
		verb/Talk()
			set src in oview(1)
			set category="Talk"
			if(TargetShooter){usr<<"Sorry, someone is already shooting.";return}
			if(usr.targetshooting||usr.popup2||holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
			usr.popup2=1
			switch(alert("Would you like to play some Target Shooting? Price: ¥10","Target Shooting","Accept","Decline"))
				if("Accept")
					usr.popup2=0
					if(usr.targetshooting||holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
					if(TargetShooter){usr<<"Sorry, someone is already shooting.";return}
					if(usr.yen<=9){usr<<"You don't have enough yen.";return}
					usr.yen-=10
					minigameyen+=10
					usr.targetshooting=1
					usr.targetpoints=0
					usr.safe=1
					usr.dir=NORTH
					TargetShooter=1
					usr.loc=locate(src.x,src.y+2,src.z)
					usr<<"You have 10 shots. Gold is worth 20, Red is worth 10, Blue is worth 5, and Green is worth 1. Use the Artifical Kidou launcher to shoot."
					for(var/obj/targetpractice/T in world)
						T.invisibility=0
						T.density=1
						T.loc=locate(T.startloc[1],T.startloc[2],T.startloc[3])
						if(istype(T,/obj/targetpractice/TargetG)) T.icon_state="5"
						if(istype(T,/obj/targetpractice/TargetM)) walk(T,EAST,T.Move_Delay)
						else walk(T,WEST,T.Move_Delay)
				if("Decline") usr.popup2=0
	School_Nurse
		name = "|Healing NPC| School Nurse"
		NPC=1
		icon='BLN Base Black.dmi'
		New()
			..()
			switch(rand(1,3))
				if(1) src.icon='ShinigamiFem Base.dmi'
				if(2) src.icon='ShinigamiFem Tan.dmi'
				if(3) src.icon='ShinigamiFem Black.dmi'
			if(src.icon=='ShinigamiFem Base.dmi'||src.icon=='ShinigamiFem Tan.dmi'||src.icon=='ShinigamiFem Black.dmi')
				switch(rand(1,10))
					if(1) src.overlays+='fshirt1.dmi'
					if(2) src.overlays+='fshirt2.dmi'
					if(3) src.overlays+='fshirt3.dmi'
					if(4) src.overlays+='fshirt4.dmi'
					if(5) src.overlays+='fshirt5.dmi'
					if(6) src.overlays+='fshirt6.dmi'
					if(7) src.overlays+='fshirt7.dmi'
					if(8) src.overlays+='fshirt8.dmi'
					if(9) src.overlays+='fshirt9.dmi'
					if(10) src.overlays+='fshirt10.dmi'
				switch(rand(1,10))
					if(1) src.overlays+='pants1.dmi'
					if(2) src.overlays+='pants2.dmi'
					if(3) src.overlays+='pants3.dmi'
					if(4) src.overlays+='pants4.dmi'
					if(5) src.overlays+='pants5.dmi'
					if(6) src.overlays+='pants6.dmi'
					if(7) src.overlays+='pants7.dmi'
					if(8) src.overlays+='pants8.dmi'
					if(9) src.overlays+='pants9.dmi'
					if(10) src.overlays+='pants10.dmi'
				switch(rand(1,10))
					if(1) src.overlays+='shoes1.dmi'
					if(2) src.overlays+='shoes2.dmi'
					if(3) src.overlays+='shoes3.dmi'
					if(4) src.overlays+='shoes4.dmi'
					if(5) src.overlays+='shoes5.dmi'
					if(6) src.overlays+='shoes6.dmi'
					if(7) src.overlays+='shoes7.dmi'
					if(8) src.overlays+='shoes8.dmi'
					if(9) src.overlays+='shoes9.dmi'
					if(10) src.overlays+='shoes10.dmi'
				switch(rand(1,35))
					if(1) src.overlays+='gin1.dmi'
					if(2) src.overlays+='gin2.dmi'
					if(3) src.overlays+='gin3.dmi'
					if(4) src.overlays+='gin4.dmi'
					if(5) src.overlays+='gin5.dmi'
					if(6) src.overlays+='kira1.dmi'
					if(7) src.overlays+='kira2.dmi'
					if(8) src.overlays+='kira3.dmi'
					if(9) src.overlays+='kira4.dmi'
					if(10) src.overlays+='kira5.dmi'
					if(11) src.overlays+='ukitake1.dmi'
					if(12) src.overlays+='ukitake2.dmi'
					if(13) src.overlays+='ukitake3.dmi'
					if(14) src.overlays+='ukitake4.dmi'
					if(15) src.overlays+='ukitake5.dmi'
					if(16) src.overlays+='hair1.dmi'
					if(17) src.overlays+='hair2.dmi'
					if(18) src.overlays+='hair3.dmi'
					if(19) src.overlays+='hair4.dmi'
					if(20) src.overlays+='hair5.dmi'
					if(21) src.overlays+='rukia1.dmi'
					if(22) src.overlays+='rukia2.dmi'
					if(23) src.overlays+='rukia3.dmi'
					if(24) src.overlays+='rukia4.dmi'
					if(25) src.overlays+='rukia5.dmi'
					if(26) src.overlays+='hinamori1.dmi'
					if(27) src.overlays+='hinamori2.dmi'
					if(28) src.overlays+='hinamori3.dmi'
					if(29) src.overlays+='hinamori4.dmi'
					if(30) src.overlays+='hinamori5.dmi'
					if(31) src.overlays+='lisa1.dmi'
					if(32) src.overlays+='lisa2.dmi'
					if(33) src.overlays+='lisa3.dmi'
					if(34) src.overlays+='lisa4.dmi'
					if(35) src.overlays+='lisa5.dmi'
		verb
			Talk()
				set src in oview(1)
				if(usr.level<150)
					alert("Oh hey I suppose you got roughed up a bit by the other kids, hah kids will be kids -slurp- ahh, well here you go you know how to patch yourself.")
					usr.wound=0
					usr<<"Your wounds have been healed!"
				else alert("OY YOU! Haven't you graduated? Wooow big and tough now, I remember the days you were getting beat up like no other wimpy brat.-slurp-")
	guildmasters
		icon='triforce.dmi'
		Mstam=350000
		stam=350000
		NPC=1
		GHMaster1
			icon_state="HMfloat"
			name = "|Power| Triforce of HM"
			New()
				..()
				spawn(10) if(src)
					if(GH1Owners==GH2Owners)
						src.Mstam+=150000
						src.icon_state="EHMfloat"
					if(GH1Owners==GH3Owners)
						src.Mstam+=150000
						src.icon_state="SSHMfloat"
					if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) src.icon_state="ESSHMfloat"
					src.stam=src.Mstam
		GHMaster2
			icon_state="Earthfloat"
			name = "|Courage| Triforce of Earth"
			New()
				..()
				spawn(10) if(src)
					if(GH2Owners==GH1Owners)
						src.Mstam+=150000
						src.icon_state="EHMfloat"
					if(GH2Owners==GH3Owners)
						src.Mstam+=150000
						src.icon_state="ESSfloat"
					if(GH2Owners==GH1Owners&&GH2Owners==GH3Owners) src.icon_state="ESSHMfloat"
					src.stam=src.Mstam
		GHMaster3
			icon_state="SSfloat"
			name = "|Wisdom| Triforce of SS"
			New()
				..()
				spawn(10) if(src)
					if(GH3Owners==GH1Owners)
						src.Mstam+=150000
						src.icon_state="SSHMfloat"
					if(GH3Owners==GH2Owners)
						src.Mstam+=150000
						src.icon_state="ESSfloat"
					if(GH3Owners==GH1Owners&&GH3Owners==GH2Owners) src.icon_state="ESSHMfloat"
					src.stam=src.Mstam
	QuestNPC1
		icon='shopkeeper.dmi'
		name = "|Figure NPC| Teacher"
		NPC=1
		verb
			Talk()
				set src in oview(1)
				alert("Oh, hello there, I'm a teacher here so let me know if you need any information or tips regarding anything.")
				switch(input("Pick something to ask the teacher.","Have anything to ask?") in list ("Training","Cancel","World Balance"))
					if("Training")
						if(usr.reiatsutalked==0)
							alert("Ah yes, this is a very important topic if you wish to become one of the many classes in this game, you will be immune to death until you reach level 100, this is to give the new people a chance to get a feel for the game without having to bear the PvP conditions. Spiritual things such as Shinigami and Hollows cannot be seen. yes you will not be able to SEE them unless you have 100 level. So in that case, talk to me about reiatsu again after you get level 100, and I'll give you a reward!")
							usr.reiatsutalked=1
						else if(usr.reiatsutalked==1)
							if(usr.level<=100) alert("Well hop to it, get to 100 level and talk to me again about it, I'll give you a reward.")
							else
								usr.reiatsutalked=2
								alert("Well done! You're definately on your way to becoming a powerful contender here in this cruel world, here is your reward!")
								if(usr.in_team) usr.distribute_exp(500,"Special",usr)
								else
									usr.exp+=500
									usr<<"+500 experience."
								usr.LevelUp()
					if("Cancel") return
					if("World Balance") alert("There is a fine line between purity and impurity in this world, and it all has to do with Hollows and how they're sent off to the next world. A Shinigami has the ability to purify souls and hollows, allowing the world to become much cleaner in the long run, a Human has the ability to ruin the purity through killing hollows, with a Shinigami they send the Hollow to Heaven or Hell depending on how they were in their past life, and from there on the Hollow is purified, Humans cannot purify, they destroy the hollow's essence, removing it from existance. The more the Humans unpurify the world, the more Hollows will appear, the bigger the difference, the stronger the hollows that appear. Humans get an enhanced experience gain when the balance is unpure. (Hit the story button to see Hougyoku status/info and the world balance information)")
	HelperNPC1
		name = "|Figure NPC| Helper One"
		NPC=1
		icon='shopkeeper.dmi'
		verb
			Talk()
				set src in oview(1)
				alert("Welcome to the world of Bleach, my only bit of advice is you read this help guide that will pop up in a browser after you click out of this, it can always be accessed by hitting the Help button. It'll tell you anything you need to know about general BLN issues.")
				usr.sparlearn1=1
				winshow(usr,"browsewindow",2)
				usr<<browse("<center>[Style][generalhelp]</center>")
				usr <<output("Talk to |NPC| Helper Two.", "OutputPane.battleoutput")

	HelperNPC2
		name = "|Figure NPC| Helper Two"
		NPC=1
		icon='shopkeeper.dmi'
		verb
			Talk()
				set src in oview(1)
				alert("This is the Kitchen, yeah.. basically what you need to learn is how food impacts your Stamina and experience, eating food gives you experience, even more so by drinking Sake directly after eating, but to the point, it can heal your Stamina in fast amounts if ever needed. Grab some if there's any left.")
				usr.foodlearn=1
				usr <<output("Talk to |NPC| Helper Three.", "OutputPane.battleoutput")

	HelperNPC3
		name = "|Figure NPC| Helper Three"
		NPC=1
		icon='shopkeeper.dmi'
		verb
			Talk()
				set src in oview(1)
				alert("Now I'm going to tell you all you need to know about Schooling for us Humans, by merely going to school, regenerating health gives you a whopping load of experience from just by attending class. You'll know the school from any other building in Karakura. It's about south east from here. Head out and explore! And REMEMBER, click HELP if you NEED HELP.")
				usr.trainlearn=1
				usr <<output("Welcome to Bleach: Las Noches.", "OutputPane.battleoutput")
				usr.objective="Talk to Hisaaki outside the tutorial exit."
	Banker
		name = "|Figure NPC| Banker"
		NPC=1
		icon='shopkeeper.dmi'
		verb/Banking()
			set src in oview(2)
			if(usr.shopping)return
			usr.Shop_Bank()
	Sado
		name = "|Figure NPC| Yasutora, Sado"
		NPC=1
		icon='figuremobs.dmi'
		icon_state="sado"
		verb
			Talk()
				set src in oview(1)
				if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
				if(usr.level>=350&&!usr.haschallengedsado&&sadochallenger==""&&!usr.popupsado&&!usr.haschallengedishida&&!usr.haschallengedorihime)
					usr.popupsado=1
					switch(alert(usr,"Do you wish to help Sado defend Karakura? You get experience depending on how many hollows you deflect.",,"Yes","No")) if("Yes") if(!usr.haschallengedsado&&sadochallenger==""&&!usr.haschallengedsado&&src in oview(usr))
						if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||!usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
						for(var/mob/targetdummies/HollowTarget2/T in world) del(T)
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Yasutora, Sado says: <font color=#b0c4de>Hello there, I could really use your assistance in holding off these things, one problem, I can't quite see what I'm attacking...can you?", "OutputPane.battleoutput")
						usr<<"<font size=3>Prepare to help Yasutora, Sado in blind combat, defeat the hollows, try not to let them pass you into Karakura! Assure the hollows run into you and not passed you! You can only move left and right."
						sadochallenger="[usr.name]"
						usr.loc=locate(8,124,10)
						usr.haschallengedsado=1
						usr.insadochallenge=1
						usr.safe=1
						usr<<"BEGIN!"
						usr.popupsado=0
						spawn(30) SadoChallenge()
					usr.popupsado=0
				else
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Yasutora, Sado says: <font color=#b0c4de>I'm sorry I can't help you right now.", "OutputPane.battleoutput")
					if(usr.level<400) usr<<"Try again at level 350+"
					if((usr.haschallengedsado||usr.haschallengedishida||usr.haschallengedorihime)&&!usr.coolingminigame)
						usr.coolingminigame=1
						usr<<"Try this again in ten minutes. (The count down of your ten minutes begins now, if you log out and try to do this again you need to come back here to start your ten minutes again.)"
						spawn(7000) if(usr)
							usr.coolingminigame=0
							usr.haschallengedishida=0
							usr.haschallengedorihime=0
							usr.haschallengedsado=0
					else if(usr.coolingminigame) usr<<"You're on your ten minute cooldown."
					if(sadochallenger!="") usr<<"[sadochallenger] is currently occupying this challenge."
	Orihime
		name = "|Figure NPC| Inoue, Orihime"
		NPC=1
		icon='figuremobs.dmi'
		icon_state="orihime"
		verb
			Talk()
				set src in oview(1)
				if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
				if(usr.level>=350&&!usr.haschallengedorihime&&orihimechallenger==""&&!usr.popuporihime&&!usr.haschallengedishida&&!usr.haschallengedsado)
					usr.popuporihime=1
					switch(alert(usr,"Do you wish to protect Orihime while she heals Sado? You get experience depending on how healthy she is by the end of the challenge.",,"Yes","No")) if("Yes") if(!usr.haschallengedorihime&&orihimechallenger==""&&src in oview(usr))
						if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
						usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Inoue, Orihime says: <font color=#b0c4de>Hey please help me I need to heal my friend but I can't hold off the hollows at the same time please!", "OutputPane.battleoutput")
						usr<<"<font size=3>Protect Orihime."
						orihimechallenger="[usr.name]"
						usr.loc=locate(22,126,10)
						usr.inorihimechallenge=1
						usr.stam=1
						for(var/mob/targetdummies/HollowTarget3/H in world) del(H)
						for(var/mob/NPCs/Orihime2/O in world) O.stam=300
						usr.haschallengedorihime=1
						usr.safe=1
						usr<<"BEGIN!"
						usr.popuporihime=0
						spawn(30) OrihimeChallenge()
					usr.popuporihime=0
				else
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Inoue, Orihime says: <font color=#b0c4de>I'm sorry I can't help you right now.", "OutputPane.battleoutput")
					if(usr.level<400) usr<<"Try again at level 350+"
					if((usr.haschallengedsado||usr.haschallengedishida||usr.haschallengedorihime)&&!usr.coolingminigame)
						usr.coolingminigame=1
						usr<<"Try this again in ten minutes. (The count down of your ten minutes begins now, if you log out and try to do this again you need to come back here to start your ten minutes again.)"
						spawn(7000) if(usr)
							usr.coolingminigame=0
							usr.haschallengedishida=0
							usr.haschallengedorihime=0
							usr.haschallengedsado=0
					else if(usr.coolingminigame) usr<<"You're on your ten minute cooldown."
					if(orihimechallenger!="") usr<<"[orihimechallenger] is currently occupying this challenge."
	Orihime2
		icon='figuremobs.dmi'
		icon_state="orihime"
		name="Inoue, Orihime"
		NPC=1
		stam=300
	Sado2
		NPC=1
		icon='figuremobs.dmi'
		name="Yasutora, Sado"
		icon_state="sadohealing"
	Yoruichi
		name = "|Figure NPC| Shihouin, Yoruichi"
		NPC = 1
		icon = 'yoruichi.dmi'
		icon_state = ""
		verb
			Talk()
				set src in oview(1)
				if(usr.yoruichichallengedelay==1)
					usr.yoruichichallengedelay=2
					spawn(6000) if(usr) usr.yoruichichallengedelay=0
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>|Figure NPC| Shihouin, Yoruichi says: <font color=#b0c4de>You've started your Ten Minute delay, now go do something productive while I set up the challenge again.", "OutputPane.battleoutput")
					return
				if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
				if(usr.level >= 350 && !(usr.popupishida) && (!usr.yoruichichallengedelay) && !(usr.inyoruichichallenge) && yoruichichallenger == "")
					usr.popupishida=1
					var/levelselect=""
					switch(alert("Do you wish to undo Yoruichis Cero Dodging Challenge?","Yoruichi Challenge","Easy","Medium","Hard"))
						if("Easy") levelselect="Easy"
						if("Medium") levelselect="Medium"
						if("Hard") levelselect="Hard"
					switch(alert("Difficulty: [levelselect]?","Acceptance","Yes","No"))
						if("No")
							usr.popupishida = 0
							return
						if("Yes")
							if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popuporihime||usr.popupsado||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
							if( (!usr.yoruichichallengedelay) && !(usr.inyoruichichallenge) && yoruichichallenger == "")
								if(usr&&levelselect!="")
									usr.popupishida=0
									usr.inhyren=0
									usr.beingfollowed=0
									usr.inyoruichichallenge=1
									usr.reiryoku=0
									usr.hitinyoruichi=0
									usr.UndoRelease()
									usr.loc=locate(189,64,10)
									yoruichichallenger="[usr.name]"
									yoruichilevel="[levelselect]"
									spawn(10) YoruichiChallenge()
							else usr<<"[yoruichichallenger] is currently occupying this challenge."
				else
					if(usr.level<350) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>|Figure NPC| Shihouin, Yoruichi says: <font color=#b0c4de>You must be Lv.350+ to take this challenge.", "OutputPane.battleoutput")
					else
						if(usr.yoruichichallengedelay) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>|Figure NPC| Shihouin, Yoruichi says: <font color=#b0c4de>HEY! Wait your turn, you've taken this challenge recently.", "OutputPane.battleoutput")
						else if(yoruichichallenger!="") usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>|Figure NPC| Shihouin, Yoruichi says: <font color=#b0c4de>Sorry, [yoruichichallenger] is already taking the challenge, try again in a moment.", "OutputPane.battleoutput")

	Ishida
		name = "|Figure NPC| Ishida, Uryuu"
		NPC=1
		icon='figuremobs.dmi'
		icon_state="ishida"
		verb
			Talk()
				set src in oview(1)
				if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
				if(usr.level>=400&&!usr.haschallengedishida&&ishidachallenger==""&&!usr.popupishida&&!usr.haschallengedsado&&!usr.haschallengedorihime)
					usr.popupishida=1
					switch(alert(usr,"Do you wish to challenge Ishida to a Hollow face-off? Easy=5k exp, Medium=15k exp, Hard=25k exp.",,"Yes","No")) if("Yes")
						if(!usr.haschallengedishida)switch(alert(usr,"Which difficulty?",,"Easy","Medium","Hard"))
							if("Easy") if(ishidachallenger==""&&!usr.haschallengedishida&&src in oview(usr))
								if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
								for(var/mob/targetdummies/HollowTarget1/T in world) del(T)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Ishida, Uryuu says: <font color=#b0c4de>I see you have your own powers you believe can be used to purge this world of hollows better than that of my own, we'll put this to the test!", "OutputPane.battleoutput")
								usr<<"<font size=3>Prepare to face Ishida, Uryuu in a hollow destroying face-off, first one to 50 hollow kills wins! The Hollow bait has been applied..."
								ishidachallenger="[usr.name]"
								usr.loc=locate(177,37,8)
								usr<<"BEGIN!"
								usr.stam=10
								usr.haschallengedishida=1
								usr.popupishida=0
								spawn() IshidaChallenge1()
							if("Medium") if(ishidachallenger==""&&!usr.haschallengedishida&&src in oview(usr))
								if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
								for(var/mob/targetdummies/HollowTarget1/T in world) del(T)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Ishida, Uryuu says: <font color=#b0c4de>I see you have your own powers you believe can be used to purge this world of hollows better than that of my own, we'll put this to the test!", "OutputPane.battleoutput")
								usr<<"<font size=3>Prepare to face Ishida, Uryuu in a hollow destroying face-off, first one to 100 hollow kills wins! The Hollow bait has been applied..."
								ishidachallenger="[usr.name]"
								usr.loc=locate(177,37,8)
								usr.stam=10
								usr.haschallengedishida=1
								usr.popupishida=0
								usr<<"BEGIN!"
								spawn() IshidaChallenge2()
							if("Hard") if(ishidachallenger==""&&!usr.haschallengedishida&&src in oview(usr))
								if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
								for(var/mob/targetdummies/HollowTarget1/T in world) del(T)
								usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Ishida, Uryuu says: <font color=#b0c4de>I see you have your own powers you believe can be used to purge this world of hollows better than that of my own, we'll put this to the test!", "OutputPane.battleoutput")
								usr<<"<font size=3>Prepare to face Ishida, Uryuu in a hollow destroying face-off, first one to 150 hollow kills wins! The Hollow bait has been applied..."
								ishidachallenger="[usr.name]"
								usr.loc=locate(177,37,8)
								usr<<"BEGIN!"
								usr.haschallengedishida=1
								usr.stam=10
								usr.popupishida=0
								spawn() IshidaChallenge3()
					usr.popupishida=0
				else
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Ishida, Uryuu says: <font color=#b0c4de>By all logical standards you speaking to me is as useless as your existance.", "OutputPane.battleoutput")
					if(usr.level<400) usr<<"Try again at level 400+"
					if((usr.haschallengedsado||usr.haschallengedishida||usr.haschallengedorihime)&&!usr.coolingminigame)
						usr.coolingminigame=1
						usr<<"Try this again in ten minutes. (The count down of your ten minutes begins now, if you log out and try to do this again you need to come back here to start your ten minutes again.)"
						spawn(7000) if(usr)
							usr.coolingminigame=0
							usr.haschallengedishida=0
							usr.haschallengedorihime=0
							usr.haschallengedsado=0
					else if(usr.coolingminigame) usr<<"You're on your ten minute cooldown."
					if(ishidachallenger!="") usr<<"[ishidachallenger] is currently occupying this challenge."
	Shinji
		name = "|Figure NPC| Hirako, Shinji"
		NPC=1
		icon='figuremobs.dmi'
		verb
			Talk()
				set src in oview(1)
				if(src.doing)
					view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Can'tcha see I'm busy? Go away.", "OutputPane.battleoutput")
					return
				if(!usr.isvaizard) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Eh? Who are ya'? I don't take kindly to uninvited guests, so ya better leave.", "OutputPane.battleoutput")
				else if(usr.level>=750)
					src.doing=1
					spawn(230) if(src) src.doing=0
					view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>I seE. I knew you would seek us eventually, let me show you around.", "OutputPane.battleoutput")
					sleep(40)
					view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Follow me.", "OutputPane.battleoutput")
					sleep(20)
					walk_to(src,locate(182,66,7))
					sleep(40)
					walk(src,0)
					view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Walking up from this point on will bring you to our secluded basement hideout, we have a barrier to shield our spiritual pressure.", "OutputPane.battleoutput")
					sleep(40)
					walk_to(src,locate(169,64,7))
					sleep(40)
					walk(src,0)
					walk_to(src,locate(165,65,7))
					view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>And this is where we eat... Mmm...", "OutputPane.battleoutput")
					sleep(20)
					walk_to(src,locate(169,64,7))
					sleep(30)
					walk(src,0)
					if(usr.isvaizard&&usr.encounter>=10&&!usr.Lmask&&usr.level>=750) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Hmm, ya aren't ready to face your demons just yet, when ya are, come back and we'll help out.", "OutputPane.battleoutput")
					else view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Well then champ, you seem to be ready to face your demons, ya better win.", "OutputPane.battleoutput")
					src.dir=SOUTH
					if(!invaizardfight)
						if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
						if(usr.isvaizard&usr.encounter>=10&&!usr.Lmask&&usr.level>=750)
							usr.loc=locate(189,182,7)
							var/mob/enemies/HollowSelf/H = new()
							H.loc=locate(189,199,7)
							H.overlays=usr.overlays
							if(usr.ISshinigami)
								if(!H.ichigo) H.overlays+='Zanpaktou.dmi'
								else H.overlays+=/obj/Z_Zangetsu
								H.overlays-=/obj/Z_ZangetsuSheath
								H.wieldingsword=1
							H.level=usr.level
							H.stam=usr.Mstam*1.1
							H.Mstam=usr.Mstam*1.1
							H.Mstrength=usr.Mstrength*1.2
							H.Mreiatsu=usr.Mreiatsu*1.2
							H.strength=usr.Mstrength*1.2
							H.reiatsu=usr.Mreiatsu*1.2
							H.loc=locate(H.startloc[1],H.startloc[2],H.startloc[3])
							invaizardfight=1
							H.name=usr.name
						else usr<<"You aren't ready. (Either need 10 half mask encounters or level 750, OR you already have the mask.)"
					else usr<<"Come back another time, a fight is already occurring."
				else view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Hirako, Shinji says: <font color=#b0c4de>Eh? Who are ya'? I don't take kindly to uninvited guests, so ya better leave.", "OutputPane.battleoutput")
	Captain_Commander
		name = "|Event| Yamamoto, Genryuusai"
		NPC=1
		stam=1000000
		Mstam=1000000
		icon='yamamoto.dmi'
	CapCom
		name = "|Figure NPC| Yamamoto, Genryuusai"
		NPC=1
		icon='yamamoto.dmi'
		verb
			Claim_Captainship()
				set src in oview(1)
			Squads()
				set src in oview(1)
				if(usr.ISshinigami&&usr.Position!="Shinigami Trainee"&&!usr.chosensquad)
					if(!usr.representative)
						var/squadnumb=input(usr,"Squad","Choose a squad to join.") as num
						squadnumb=round(squadnumb)
						if(squadnumb>0&&squadnumb<14)
							switch(alert(usr,"[src] invites you to join squad [squadnumb]. Do you accept? Make sure you read the techniques guide on squads before picking one, each squad has different perks and passive abilities, so make sure you look them over before you make your choice.","Squad [squadnumb]","Yes","No")) if("Yes")
								usr.squadnum="[squadnumb]"
								usr<<"You join squad [squadnumb]."
								usr.chosensquad=1
								spawn() usr.LevelUp()
						else usr<<"You didn't input a valid squad number, 1-13."
					else usr<<"How dare you ask for a position in the Gotei 13, Ryoka."
			Hell_Butterfly()
				set src in oview(1)
				if(usr.ISshinigami&&!usr.representative)
					if(usr.Position!="Shinigami Trainee")
						if(usr.hasclothes["hellbutterfly"]<2)
							usr<<"[src] gives you a Hell Butterfly."
							usr.hasclothes["hellbutterfly"]=2
						else usr<<"You have one."
					else usr<<"You are but a mere student, you require a full Shinigami status to venture out with a Hell Butterfly."
	Aizen
		name = "|Event| Aizen, Sousuke"
		NPC=1
		stam=1000000
		Mstam=1000000
		icon='aizen.dmi'
	AizenSou
		name = "|Figure NPC| Aizen, Sousuke"
		NPC=1
		icon='aizen.dmi'
		verb
			Talk()
				if(usr.IShollow&&!usr.isarrancar) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Aizen, Sousuke says: <font color=#b0c4de>I'm guessing you're here to join my battalion of arrancar, you don't look like a complete waste of time so let me get down to it, be warned, becoming Arrancar will end your ability to rank from Gillian to Ajuuca and from Ajuuca to Vasterode.", "OutputPane.battleoutput")
				else if(usr.isarrancar) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Aizen, Sousuke says: <font color=#b0c4de>It's always a pleasure to see one of my products, entering without being summoned, a truely bravado display. I'll advise you don't do it again.", "OutputPane.battleoutput")
			Become_Arrancar()
				set src in oview(1)
				set category=null
				if(usr&&hougyoku=="HuecoMundo")
					switch(alert(usr,"Are you sure you wish to use the Hougyoku to make you Arrancar? You won't be able to rank up from your current hollow rank as Arrancar.",,"Yes","No")) if("Yes")
						if(hou)
							usr<<"The Hougyoku has been used currently."
							return
						if(usr.IShollow&&!usr.isarrancar&&!hou&&usr.certify1&&usr.level>=300)
							usr.overlays=list()
							usr.pixel_y=0
							switch(rand(1,17))
								if(1)
									usr.overlays+=/obj/Ulquiorra
									usr.hasclothes["onarrmask1"]=1
									usr.wearingclothes["arrmask1"]=1
								if(2)
									usr.overlays+=/obj/Arrancar2
									usr.hasclothes["onarrmask1"]=2
									usr.wearingclothes["arrmask2"]=1
								if(3)
									usr.overlays+=/obj/Arrancar3
									usr.hasclothes["onarrmask1"]=3
									usr.wearingclothes["arrmask3"]=1
								if(4)
									usr.overlays+=/obj/Arrancar4
									usr.hasclothes["onarrmask1"]=4
									usr.wearingclothes["arrmask4"]=1
								if(5)
									usr.overlays+=/obj/Arrancar5
									usr.hasclothes["onarrmask1"]=5
									usr.wearingclothes["arrmask5"]=1
								if(6)
									usr.overlays+=/obj/Arrancar6
									usr.hasclothes["onarrmask1"]=6
									usr.wearingclothes["arrmask6"]=1
								if(7)
									usr.overlays+=/obj/Arrancar7
									usr.hasclothes["onarrmask1"]=7
									usr.wearingclothes["arrmask7"]=1
								if(8)
									usr.overlays+=/obj/Arrancar8
									usr.hasclothes["onarrmask1"]=8
									usr.wearingclothes["arrmask8"]=1
								if(9)
									usr.overlays+=/obj/Arrancar9
									usr.hasclothes["onarrmask1"]=9
									usr.wearingclothes["arrmask9"]=1
								if(10)
									usr.overlays+=/obj/Arrancar10
									usr.hasclothes["onarrmask1"]=10
									usr.wearingclothes["arrmask10"]=1
								if(11)
									usr.overlays+=/obj/Arrancar11
									usr.hasclothes["onarrmask1"]=11
									usr.wearingclothes["arrmask11"]=1
								if(12)
									usr.overlays+=/obj/Arrancar12
									usr.hasclothes["onarrmask1"]=12
									usr.wearingclothes["arrmask12"]=1
								if(13)
									usr.overlays+=/obj/Arrancar13
									usr.hasclothes["onarrmask1"]=13
									usr.wearingclothes["arrmask13"]=1
								if(14)
									usr.overlays+=/obj/Arrancar14
									usr.hasclothes["onarrmask1"]=14
									usr.wearingclothes["arrmask14"]=1
								if(15)
									usr.overlays+=/obj/Arrancar15
									usr.hasclothes["onarrmask1"]=15
									usr.wearingclothes["arrmask15"]=1
								if(16)
									usr.overlays+=/obj/Arrancar16
									usr.hasclothes["onarrmask1"]=16
									usr.wearingclothes["arrmask16"]=1
								if(17)
									usr.overlays+=/obj/Arrancar17
									usr.hasclothes["onarrmask1"]=17
									usr.wearingclothes["arrmask17"]=1
								if(18)
									usr.overlays+=/obj/Arrancar18
									usr.hasclothes["onarrmask1"]=18
									usr.wearingclothes["arrmask18"]=1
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
									usr.overlays+=I
									del(I)
							if(usr.hollowrank=="Gillian") usr.layer=MOB_LAYER+1
							hou=1
							usr.bat=0
							usr.fishbone=0
							usr.octo=0
							usr.spider=0
							usr.Lweb=0
							usr.Lconstrict=0
							usr.Lreishower=0
							usr.verbs-=/mob/hollow/verb/Web_Shot
							usr.verbs-=/mob/hollow/verb/Constrict
							usr.overlays+='Floor Effect.dmi'
							usr.isarrancar=1
							usr.captainof="Espada"
							usr.Position="Arrancar"
							usr.ismenos=0
							if(usr.playerbase=="White") usr.icon='Shinigami Base.dmi'
							if(usr.playerbase=="Tan") usr.icon='Shinigami Base Tan.dmi'
							if(usr.playerbase=="Black") usr.icon='Shinigami Base Black.dmi'
							usr.hasclothes["shirt"]=1
							usr.hasclothes["pants"]=1
							usr.hasclothes["shoes"]=1
							usr.hasclothes["zanpakutou"]=1
							spawn(100) if(usr) usr.overlays-='Floor Effect.dmi'
						else view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Aizen, Sousuke says: <font color=#b0c4de>You don't seem to qualify.", "OutputPane.battleoutput")
				else view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Aizen, Sousuke says: <font color=#b0c4de>I don't currently possess the Hougyoku to make this happen, this is inexcusable, retrieve it and bring it to its sanctuary so I may recreate you..", "OutputPane.battleoutput")
	Quincy
		name = "|Figure NPC| Quincy Grandfather"
		NPC=1
		icon='shopkeeper.dmi'
		verb
			Training()
				set src in oview(1)
				if(usr.ISquincy&&usr.Lseeleschneider&&usr.seeleschneider<10)
					usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Quincy Grandfather says: <font color=#b0c4de>Always welcome to be a helping hand to fellow Quincy, you now have 10 Seele Schneider arrows, use them wisely.", "OutputPane.battleoutput")
					usr.seeleschneider=10
				if(!usr.popup&&!usr.died&&!usr.ISweaponist&&!usr.ISquincy&&!usr.ISshinigami&&!usr.IShollow&&!usr.ISsado&&!usr.ISinoue&&usr.level>=150&&usr.talkedtoquincy!=3)
					switch(alert(usr,"Wish to become Quincy?",,"Yes","No")) if("Yes")
						usr.ISquincy=1
						usr.talkedtoquincy=3
						view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Quincy Grandfather says: <font color=#b0c4de>Really now.", "OutputPane.battleoutput")
						sleep(20)
						view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Quincy Grandfather says: <font color=#b0c4de>I see, [usr].", "OutputPane.battleoutput")
						sleep(20)
						view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Quincy Grandfather says: <font color=#b0c4de>I will prepare you for your training.", "OutputPane.battleoutput")
						sleep(20)
						view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Quincy Grandfather says: <font color=#b0c4de>The Quincy are known for absorbing spirit particles around them as their source of power. Use this technique, Master it, you will become great.", "OutputPane.battleoutput")
						usr.Larrow=1
						usr.talking=0
						usr.purchasespeed=1
						usr.Position="Quincy Trainee"
						usr.race_identity="Quincy"
						switch(alert(usr,"Which arrow holding style do you wish to have?",,"Vertical(Traditional) Hold","Tilted(Diagnol) Hold","Horizontal(Flat) Hold"))
							if("Vertical(Traditional) Hold") usr.bowstyle=1
							if("Tilted(Diagnol) Hold") usr.bowstyle=2
							if("Horizontal(Flat) Hold") usr.bowstyle=3
					return
				if(!usr.hasSanrei)
					if(usr.ISquincy)
						if(!usr.hasSanrei&&usr.arrowM>=100&&usr.level>=400&&usr.shunpoM>=100&&usr.weakhollowkills>=50&&usr.medhollowkills>=30&&usr.stronghollowkills>=20&&usr.superhollowkills>=5)
							view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Quincy Grandfather says: <font color=#b0c4de>Beware, the Sanrei glove is a skill enhancing tool indeed, but if released you will be swarmed into a mode where your body cannot stop spiritual partical consumption, making you a God in essence, can deplete all you've worked for on mastering your weaponry.", "OutputPane.battleoutput")
							usr.hasSanrei=1
							////usr.ContentUpdate()
						else usr<<"You aren't ready for more training."
					else usr<<"Are you kidding me?"

	Urahara
		name = "|Figure NPC| Urahara, Kisuke"
		NPC=1
		icon_state="urahara"
		icon='figuremobs.dmi'
		verb
			Training()
				set src in oview(1)
				if(usr.popup)
					usr<<"Nice try idiot."
					return
				if(!usr.ISquincy&&!usr.ISweaponist&&!usr.ISshinigami&&!usr.ISinoue&&!usr.ISsado&&!usr.IShollow&&usr.level>=300)
					usr<<"[src] releases your soul from your body."
					if(usr.icon=='BLN Base.dmi') usr.icon='DEAD Base.dmi'
					if(usr.icon=='BLN Base Tan.dmi') usr.icon='DEAD Base Tan.dmi'
					if(usr.icon=='BLN Base Black.dmi') usr.icon='DEAD Base Black.dmi'
					usr.died=1
					usr.Frozen=1
					usr.doing=1
					usr.loc=locate(194,10,2)
					spawn(100) if(!usr.ISquincy&&!usr.ISweaponist&&!usr.ISshinigami&&!usr.ISinoue&&!usr.ISsado&&!usr.IShollow&&usr.level>=300&&!usr.popup)
						usr.ISshinigami=1
						usr.representative=1
						usr.race_identity="Representative"
						usr.died=0
						usr.isvaizard=1
						usr<<"You have become a Shinigami Representative!"
						usr.Position="Shinigami"
						if(usr.icon=='DEAD Base.dmi') usr.icon='Shinigami Base.dmi'
						if(usr.icon=='DEAD Base Tan.dmi') usr.icon='Shinigami Base Tan.dmi'
						if(usr.icon=='DEAD Base Black.dmi') usr.icon='Shinigami Base Black.dmi'
						usr.hasclothes["shinigami"]=1
						usr.hasclothes["zanpakutou"]=1
						usr.souls+=25
						usr.bankaiexpected=rand(700,900)
						BanSave()
						usr.Frozen=0
						usr.doing=0
						spawn() usr.LevelUp()

	Missionguy
		name = "|Earth NPC| Prophet ABK"
		NPC=1
		icon='shopkeeper.dmi'
		verb
			Delve_Into_The_Past()
				set src in oview(1)
				if(usr.pastdelay==1)
					usr<<"You've beaten an NPC recently, your five minute delay starts now."
					usr.pastdelay=2
					spawn(3000) if(usr) usr.pastdelay=0
					return
				if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]") return
				if(usr.pastdelay==2)
					usr<<"You're on your five minute delay."
					return
				if(!usr.popup2&&(usr.ISshinigami||usr.IShollow||usr.ISinoue||usr.ISquincy||usr.ISsado||usr.ISweaponist))
					var/list/pastnpcs=list()
					pastnpcs.Add("Kuchiki, Rukia")
					if(usr.beatrukia>=5)
						pastnpcs.Add("Hinamori, Momo")
						if(usr.beathinamori>=5)
							pastnpcs.Add("Abarai, Renji")
							if(usr.beatrenji>=5)
								pastnpcs.Add("Kira, Izuru")
								if(usr.beatkira>=5)
									pastnpcs.Add("Madarame, Ikkaku")
									if(usr.beatikkaku>=5)
										pastnpcs.Add("Hitsugaya, Toushirou")
										if(usr.beattoushirou>=5)
											pastnpcs.Add("Ichimaru, Gin")
											if(usr.beatgin>=5)
												pastnpcs.Add("Kuchiki, Byakuya")
												if(usr.beatbyakuya>=5)
													pastnpcs.Add("Ukitake, Juushirou")
													if(usr.beatukitake>=5)
														pastnpcs.Add("Zaraki, Kenpachi")
					usr.popup2=1
					switch(input(usr,"Who do you wish to battle?","Past Battles") in pastnpcs+list("Cancel"))
						if("Kuchiki, Rukia")
							if(usr.level>=450&&inrukiafight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Kuchiki, Rukia?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inrukiafight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Rukia/I in world) del(I)
											inrukiafight="[usr.name]"
											usr.loc=locate(120,140,8)
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											var/mob/enemies/PastBattle/Rukia/K=new()
											K.loc=locate(137,124,8)
										else usr<<"Either someone is already fighting Rukia or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.450 requirement, or someone is already fighting her."
								usr.popup2=0
								return
						if("Hinamori, Momo")
							if(usr.level>=550&&inhinamorifight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Hinamori, Momo?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inhinamorifight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Hinamori/I in world) del(I)
											inhinamorifight="[usr.name]"
											usr.loc=locate(157,117,8)
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											var/mob/enemies/PastBattle/Hinamori/K=new()
											K.loc=locate(171,117,8)
										else usr<<"Either someone is already fighting Hinamori or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.550 requirement, or someone is already fighting her."
								usr.popup2=0
								return
						if("Abarai, Renji")
							if(usr.level>=650&&inrenjifight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Abarai, Renji?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inrenjifight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Renji/I in world) del(I)
											inrenjifight="[usr.name]"
											usr.loc=locate(151,156,8)
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											var/mob/enemies/PastBattle/Renji/K=new()
											K.loc=locate(165,155,8)
										else usr<<"Either someone is already fighting Renji or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.650 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Kira, Izuru")
							if(usr.level>=750&&inkirafight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Kira, Izuru?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inkirafight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Kira/I in world) del(I)
											inkirafight="[usr.name]"
											usr.loc=locate(164,125,8)
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											var/mob/enemies/PastBattle/Kira/K=new()
											K.loc=locate(164,134,8)
										else usr<<"Either someone is already fighting Kira or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.750 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Madarame, Ikkaku")
							if(usr.level>=850&&inikkakufight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Madarame, Ikkaku?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inikkakufight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Ikkaku/I in world) del(I)
											inikkakufight="[usr.name]"
											usr.loc=locate(187,165,8)
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											var/mob/enemies/PastBattle/Ikkaku/K=new()
											K.loc=locate(187,197,8)
										else usr<<"Either someone is already fighting Ikkaku or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.850 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Hitsugaya, Toushirou")
							if(usr.level>=950&&intoushiroufight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Hitsugaya, Toushirou?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(intoushiroufight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Toushirou/I in world) del(I)
											intoushiroufight="[usr.name]"
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											usr.loc=locate(194,122,8)
											var/mob/enemies/PastBattle/Toushirou/K=new()
											K.loc=locate(194,137,8)
										else usr<<"Either someone is already fighting Toushirou or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.950 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Ichimaru, Gin")
							if(usr.level>=1050&&inginfight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Ichimaru, Gin?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inginfight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Gin/I in world) del(I)
											inginfight="[usr.name]"
											usr.loc=locate(147,119,8)
											var/mob/enemies/PastBattle/Gin/K=new()
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											K.loc=locate(147,138,8)
										else usr<<"Either someone is already fighting Gin or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.1050 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Kuchiki, Byakuya")
							if(usr.level>=1150&&inbyakuyafight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Kuchiki, Byakuya?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inbyakuyafight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Byakuya/I in world) del(I)
											inbyakuyafight="[usr.name]"
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											usr.loc=locate(187,142,8)
											var/mob/enemies/PastBattle/Byakuya/K=new()
											K.loc=locate(187,156,8)
										else usr<<"Either someone is already fighting Byakuya or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.1150 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Ukitake, Juushirou")
							if(usr.level>=1250&&inukitakefight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Ukitake, Juushirou?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inukitakefight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Ukitake/I in world) del(I)
											inukitakefight="[usr.name]"
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											usr.loc=locate(181,123,8)
											var/mob/enemies/PastBattle/Ukitake/K=new()
											K.loc=locate(181,134,8)
										else usr<<"Either someone is already fighting Ukitake or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.1250 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Zaraki, Kenpachi")
							if(usr.level>=1350&&inkenpachifight==""&&src in oview(usr))
								var/location=usr.loc
								switch(alert(usr,"Would you like to fight Zaraki, Kenpachi?",,"Yes","No"))
									if("Yes")
										if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]")
											usr.popup2=0
											return
										if(inkenpachifight==""&&location==usr.loc)
											for(var/mob/enemies/PastBattle/Kenpachi/I in world) del(I)
											inkenpachifight="[usr.name]"
											usr.popup2=0
											usr.beingfollowed=0
											usr.inhyren=0
											usr.loc=locate(174,183,8)
											var/mob/enemies/PastBattle/Kenpachi/K=new()
											K.loc=locate(148,183,8)
										else usr<<"Either someone is already fighting Kenpachi or you moved since you got the popup."
										usr.popup2=0
										return
									else
										usr.popup2=0
										return
							else
								usr<<"<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Prophet ABK says: <font color=#b0c4de>Lv.1350 requirement, or someone is already fighting him."
								usr.popup2=0
								return
						if("Cancel")
							usr.popup2=0
							return
	ShinigamiTeacher
		name="|Figure NPC| Shinigami Teacher"
		NPC=1
		icon='ShinigamiNPC.dmi'
	Barber
		name="|Figure NPC| Barber"
		NPC=1
		see_invisible=1
		icon='Barber.dmi'
		verb
			Remove_Overlays()
				set src in oview(1)
				if(usr.IShollow&&!usr.isarrancar)
					usr.underlays=list()
					return
				if(!usr.isarrancar)
					usr.overlays=list()
					usr.underlays=list()
				else
					usr.overlays=list()
					if(usr.hasclothes["onarrmask1"]!=0)
						switch(usr.hasclothes["onarrmask1"])
							if(1) usr.overlays += /obj/Ulquiorra
							if(2) usr.overlays += /obj/Arrancar2
							if(3) usr.overlays += /obj/Arrancar3
							if(4) usr.overlays += /obj/Arrancar4
							if(5) usr.overlays += /obj/Arrancar5
							if(6) usr.overlays += /obj/Arrancar6
							if(7) usr.overlays += /obj/Arrancar7
							if(8) usr.overlays += /obj/Arrancar8
							if(9) usr.overlays += /obj/Arrancar9
							if(10) usr.overlays += /obj/Arrancar10
							if(11) usr.overlays += /obj/Arrancar11
							if(12) usr.overlays += /obj/Arrancar12
							if(13) usr.overlays += /obj/Arrancar13
							if(14) usr.overlays += /obj/Arrancar14
							if(15) usr.overlays += /obj/Arrancar15
							if(16) usr.overlays += /obj/Arrancar16
							if(17) usr.overlays += /obj/Arrancar17
							if(18) usr.overlays += /obj/Arrancar18
					if(usr.hasclothes["onarrmask2"]!=0)
						switch(usr.hasclothes["onarrmask2"])
							if(1) usr.overlays += /obj/Ulquiorra
							if(2) usr.overlays += /obj/Arrancar2
							if(3) usr.overlays += /obj/Arrancar3
							if(4) usr.overlays += /obj/Arrancar4
							if(5) usr.overlays += /obj/Arrancar5
							if(6) usr.overlays += /obj/Arrancar6
							if(7) usr.overlays += /obj/Arrancar7
							if(8) usr.overlays += /obj/Arrancar8
							if(9) usr.overlays += /obj/Arrancar9
							if(10) usr.overlays += /obj/Arrancar10
							if(11) usr.overlays += /obj/Arrancar11
							if(12) usr.overlays += /obj/Arrancar12
							if(13) usr.overlays += /obj/Arrancar13
							if(14) usr.overlays += /obj/Arrancar14
							if(15) usr.overlays += /obj/Arrancar15
							if(16) usr.overlays += /obj/Arrancar16
							if(17) usr.overlays += /obj/Arrancar17
							if(18) usr.overlays += /obj/Arrancar18
obj/hollowtop1
	icon='hollowtop.dmi'
	pixel_y=32
	layer=MOB_LAYER+101
obj/hollowtop2
	icon='medhollowtop.dmi'
	pixel_y=32
	layer=MOB_LAYER+101
obj/hollowtop3
	icon='stronghollowtop.dmi'
	pixel_y=32
	layer=MOB_LAYER+101
obj/hollowtop4
	icon='superhollowtop.dmi'
	pixel_y=32
	layer=MOB_LAYER+101
obj/strongbath
	TopLeft
		icon='strongbatTL.dmi'
		pixel_x=-32
	BottomLeft
		icon='strongbatBL.dmi'
		pixel_x=-32
		pixel_y=-32
	TopRight
		icon='strongbatTR.dmi'
		pixel_x=32
	BottomRight
		icon='strongbatBR.dmi'
		pixel_x=32
		pixel_y=-32
	BottomMid
		icon='strongbatBM.dmi'
		pixel_y=-32
var/inouemobs=0
mob/targetdummies
	Position="Hollow"
	New()
		..()
		switch(rand(1,19))
			if(1) src.icon='spiderhollowblue.dmi'
			if(2) src.icon='spiderhollowgreen.dmi'
			if(3) src.icon='spiderhollowred.dmi'
			if(4) src.icon='spiderhollowgray.dmi'
			if(5) src.icon='spiderhollowyellow.dmi'
			if(6) src.icon='spiderholloworange.dmi'
			if(7) src.icon='bathollow1.dmi'
			if(8) src.icon='bathollow2.dmi'
			if(9) src.icon='bathollow3.dmi'
			if(10) src.icon='bathollow4.dmi'
			if(11) src.icon='bathollow5.dmi'
			if(12) src.icon='bathollow6.dmi'
			if(13) src.icon='smallhollow-gray.dmi'
			if(14) src.icon='smallhollow-red.dmi'
			if(15) src.icon='smallhollow-green.dmi'
			if(16) src.icon='smallhollow-blue.dmi'
			if(17) src.icon='octohollow1.dmi'
			if(18) src.icon='octohollow2.dmi'
			if(19) src.icon='octohollow3.dmi'
	HollowTarget1
		name="Hollow"
		race_identity="Dummy"
		stam=0
		level=250
		Frozen=0
		var/ishidatarget=1
		see_invisible=1
		Moving=0
		Position
	HollowTarget2
		name="Hollow"
		race_identity="Dummy"
		stam=0
		level=250
		var/sadotarget=1
		see_invisible=1
		Bump(mob/M)
			if(ismob(M))
				if(M.realplayer)
					sadokills+=1
					if(M.wieldingsword) flick("Sword Slash1",M)
					else flick("punch",M)
					del(src)
	HollowTarget3
		name="Hollow"
		race_identity="Dummy"
		stam=0
		level=250
		orihimetarget=1
		see_invisible=1
		New()
			..()
			inouemobs++
		Del()
			inouemobs--
			..()
		Bump(mob/M)
			if(istype(M,/mob/NPCs/Orihime2))
				src.attacking=1
				flick("punch",src)
				view(M)<<"[src] attacks [M](Life: [M.stam])."
				M.stam-=1
				spawn() if(M) M.PhysicalHit()
				if(M.stam<=0&&orihimechallenger!="")
					for(var/mob/O in players) if(O.name==orihimechallenger)
						O.loc=locate(4,87,2)
						world<<"<b><font color=#FFA500>[O] has let Orihime and Sado die."
						var/addition=round(2000)
						O<<"+[addition] experience."
						O.exp+=addition
						O.inorihimechallenge=0
						O.haschallengedorihime=1
						orihimechallenger=""
						for(var/mob/targetdummies/HollowTarget3/H in world) del(H)
						break
				switch(rand(1,5))
					if(1) M.blooddripright()
					if(2) M.blooddripleft()
					if(3) M.bloodsprayright()
					if(4) M.bloodsprayleft()
				sleep(15)
				src.attacking=0
				return
mob/var
	hitpoints=0
	insurvival=0
	orihimetarget=0
	maxhp=0

mob/enemies/survivalmobs
	see_invisible = 3
	race_identity="Survival"
	Position="Hollow"
	NPC=1
	attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
	New()
		..()
		survival_enemies.Add(src)
		spawn(rand(200,400)) if(src) del(src)

	Del()
		survival_enemies.Remove(src)
		src.flash()
		..()

	Weak_Hollow
		icon='!.dmi'
		Mreiatsu=1400
		hitpoints=1
		maxhp=1
		level=250
		New()
			..()
			switch(rand(1,13))
				if(1) src.icon='spiderhollowgray.dmi'
				if(2) src.icon='bathollow1.dmi'
				if(3) src.icon='bathollow2.dmi'
				if(4) src.icon='bathollow3.dmi'
				if(5) src.icon='bathollow4.dmi'
				if(6) src.icon='bathollow5.dmi'
				if(7) src.icon='bathollow6.dmi'
				if(8) src.icon='smallhollow-gray.dmi'
				if(9) src.icon='smallhollow-red.dmi'
				if(10) src.icon='smallhollow-green.dmi'
				if(11) src.icon='smallhollow-blue.dmi'
				if(12) src.icon='octohollow2.dmi'
				if(13) src.icon='octohollow3.dmi'

	Medium_Hollow
		icon='!.dmi'
		Mreiatsu=1400
		hitpoints=2
		maxhp=2
		level=500
		New()
			..()
			switch(rand(1,5))
				if(1) src.icon='medbat.dmi'
				if(2) src.icon='spiderhollowblue.dmi'
				if(3) src.icon='octohollow2.dmi'
				if(4) src.icon='octohollow3.dmi'
				if(5) switch(rand(1,4))
					if(1)
						src.icon='hollowbottom.dmi'
						src.overlays+=/obj/hollowtop1
					if(2)
						src.icon='medhollowbottom.dmi'
						src.overlays+=/obj/hollowtop2
					if(3)
						src.icon='stronghollowbottom.dmi'
						src.overlays+=/obj/hollowtop3
					if(4)
						src.icon='superhollowbottom.dmi'
						src.overlays+=/obj/hollowtop4

	Strong_Hollow
		icon='!.dmi'
		Mreiatsu=1400
		hitpoints=3
		maxhp=3
		level=750
		New()
			..()
			switch(rand(1,4))
				if(1)
					src.icon='strongbat.dmi'
					src.icon_state="topmid"
					src.overlays+=/obj/strongbath/TopLeft
					src.overlays+=/obj/strongbath/BottomLeft
					src.overlays+=/obj/strongbath/BottomMid
					src.overlays+=/obj/strongbath/BottomRight
					src.overlays+=/obj/strongbath/TopRight
				if(2)
					src.icon='octobig.dmi'
					src.pixel_x=-48
				if(3) src.icon='spiderhollowred.dmi'
				if(4) switch(rand(1,4))
					if(1)
						src.icon='bighollow5.dmi'
						src.pixel_x=-16
					if(2)
						src.icon='bighollow3.dmi'
						src.pixel_x=-16
					if(3)
						src.icon='bighollow4.dmi'
						src.pixel_x=-16
					if(4)
						src.icon='bighollow2.dmi'
						src.pixel_x=-16
mob/enemies
	see_invisible=3
	var/list/attackableraces=list("Empty")
	New()
		..()
		src.safe=1
		spawn() src.clotheson()
		spawn(8) if(src)
			src.ready=1
			src.safe=0
			if(src.race_identity=="Survival"&&!src.woken)
				for(var/mob/M in oview(7,src)) if((M in players&&M.realplayer)||M.insurvival)
					spawn() M.NPCActivate()
					break
		if(src.race_identity=="Survival"||src.race_identity=="Enemy"||src.race_identity=="Hollow") new /obj/gargantaeffect(src.loc)
		else spawn() src.flash()
		if(src.loc==locate(98,52,3)||src.loc==locate(92,52,3)||src.loc==locate(92,65,3)||src.loc==locate(98,65,3))
			src.name="Shinigami Gate Guard"
			src.isguard=1
		if(src.loc==locate(98,65,8)||src.loc==locate(102,65,8)||src.loc==locate(82,179,8)||src.loc==locate(84,179,8)||src.loc==locate(193,9,2)||src.loc==locate(195,9,2))
			src.hougyokuguard=1
			src.name="|Guard| [src.name]"
			src.stam=16000
			src.Mstam=16000
			src.reiatsu=1500
			src.Mreiatsu=1500
			src.strength=3510
			src.Mstrength=3510
			src.defense=50
			src.Mdefense=50
			src.reiryoku=50
			src.Mreiryoku=50
		src.startloc=list(src.x,src.y,src.z)
	proc/Combat(mob/M)
		if(ismob(M))
			ASSERT(M)
			if(M.realplayer&&!src.attacking&&!M.knockedout&&!M.askedtobetemp&&src.hasfollowing!=M&&M.level>=(src.race_identity=="Bully"?0:100))
				src.dir=get_dir(src,M)
				if(M.undershield)
					for(var/mob/orihime/trilink/T in get_step(src,src.dir)) if(T)
						M=T
						break
				if(istype(M,/mob/orihime)&&!src.attacking)
					var/powerhit=0
					if(prob(10)) powerhit=1
					var/damage=round((src.strength/(powerhit?1.65:1.75))-(M.defense/6.5))
					if(damage<=0) damage=1
					src.attacking=1
					if(src.identity!="ichigo")
						if(!src.inshikai&&!src.inbankai) spawn(11) src.attacking=0
						if(src.inshikai&&!src.inbankai) spawn(9) src.attacking=0
						if(src.inbankai) spawn(8) src.attacking=0
					else spawn(src.attackspeed) if(src) src.attacking=0
					if((src.inshikai&&src.inbankai&&src.identity=="byakuya")||(src.identity!="byakuya"&&!src.wieldingsword))
						flick("punch",src)
						if(powerhit) spawn() M.PhysicalHit()
					else
						flick("Sword Slash1",src)
						if(powerhit) spawn() M.SliceHit()
					view(M)<<"[src] attacks [M]."
					M.stam-=damage
					if(M.knockedout) M.stam=0
					if(M.stam<=0) M.Death(src)
				else
					src.attacking=1
					if(src.identity!="ichigo"&&src.identity!="spirit")
						if(!src.inshikai&&!src.inbankai) spawn(11) src.attacking=0
						if(src.inshikai&&!src.inbankai) spawn(9) src.attacking=0
						if(src.inbankai) spawn(8) src.attacking=0
					else spawn(src.race_identity=="Enemy"?14:src.attackspeed) if(src) src.attacking=0
					if(M.died&&src.race_identity!="Enemy")return
					if(src.race_identity=="Shinigami"&&M.realplayer&&M.died&&!M.IShollow&&!M.hollow&&!M.ISshinigami&&!M.ISquincy&&!M.ISinoue&&!M.ISsado&&!M.ISweaponist&&M.z==1)
						view(M)<<"[M] has been sent to soul society."
						M.loc=locate(94,41,3)
						M.soulburied=1
						M.overlays-='soulchain.dmi'
						M.overlays-='soulchain.dmi'
					else
						if(src.race_identity=="Enemy"&&M&&M.died&&!M.IShollow&&!M.hollow&&!M.ISshinigami&&!M.ISquincy&&!M.ISinoue&&!M.ISsado&&!M.ISweaponist&&!M.popup2)
							M.temphollow=0
							M.popup2=1
							if(!M.askedtobetemp)
								M.askedtobetemp=1
								switch(input(M,"Do you wish to become a temporary hollow? Becoming temporary will allow you to be sent to soul society as a normal soul if killed by a Shinigami.","Hollow") in list ("Temporary","Permanent"))
									if("Temporary")
										M.askedtobetemp=0
										M.temphollow=1
									else M.askedtobetemp=0
								M.popup2=0
							if(M.temphollow) M<<"[src] has devoured you! You have become a Temporary Hollow!<br>You must die to a Shinigami NPC to revert back into a Released Soul."
							else M<<"[src] has devoured you! You have become a Hollow!"
							M.overlays=list()
							if(!M.temphollow&&!M.popup2)
								M.popup2=1
								M.bat=0
								M.octo=0
								M.spider=0
								M.fishbone=0
								switch(input(M,"Pick a type of hollow, Bat types get a movement speed boost, Octo types can constrict, Spider types can shoot web to stun temporarily, Fishbones can initiate a powerful throw knockback technique.","Hollow") in list ("Bat","Octo","Spider","Fishbone"))
									if("Bat")
										M.bat=1
										var/A=rand(1,6)
										M.hollowcolor="[A]"
										if(A==1) M.icon='bathollow1.dmi'
										if(A==2) M.icon='bathollow2.dmi'
										if(A==3) M.icon='bathollow3.dmi'
										if(A==4) M.icon='bathollow4.dmi'
										if(A==5) M.icon='bathollow5.dmi'
										if(A==6) M.icon='bathollow6.dmi'
									if("Octo")
										M.octo=1
										var/A=rand(1,3)
										M.hollowcolor="[A]"
										if(A==1) M.icon='octohollow1.dmi'
										if(A==2) M.icon='octohollow2.dmi'
										if(A==3) M.icon='octohollow3.dmi'
									if("Spider")
										M.spider=1
										M.icon='spiderholloworange.dmi'
									if("Fishbone")
										M.fishbone=1
										var/A=pick("gray","blue","green","red")
										M.hollowcolor="[A]"
										if(A=="gray") M.icon='smallhollow-gray.dmi'
										if(A=="blue") M.icon='smallhollow-blue.dmi'
										if(A=="green") M.icon='smallhollow-green.dmi'
										if(A=="red") M.icon='smallhollow-red.dmi'
								M.popup2=0
							if(M.temphollow) M.loc=locate(8,193,8)
							else M.loc=locate(50,2,2)
							M.IShollow=1
							M.race_identity="Hollow"
							M.Position="Hollow"
							M.strength=M.Mstrength
							M.reiatsu=M.Mreiatsu
							M.stam=M.Mstam
							M.died=0
							M.Savemob()
						else
							var/powerhit=0
							if(prob(10)) powerhit=1
							if((src.inshikai&&src.inbankai&&src.identity=="byakuya")||(src.identity!="byakuya"&&!src.wieldingsword))
								flick("punch",src)
								if(powerhit) spawn() M.PhysicalHit()
							else
								flick("Sword Slash1",src)
								if(powerhit) spawn() M.SliceHit()
							var/damage=round((src.strength/(powerhit?1.65:1.75))-(M.defense/6.5))
							if(M.squadnum=="11") damage-=(round(damage/10))
							if(damage<=0) damage=1
							if(src.race_identity!="Enemy"&&prob((src.identity=="ichigo"||src.identity=="spirit")?75:10)) if(M)
								src.flash()
								src.newlocate(M)
								src.flash()
							view(M)<<"[src] attacks [M]."
							if(prob(20)) M.wound+=0.5
							M.stam-=damage
							spawn() if(M) M.barupdate(src);src.barupdate(M)
							if(damage>100&&M)
								switch(rand(1,6))
									if(1) if(!M.IShollow) M.blooddripright()
									if(2) if(!M.IShollow) M.blooddripleft()
									if(3) if(!M.IShollow) M.bloodsprayright()
									if(4) if(!M.IShollow) M.bloodsprayleft()
							if(M.knockedout) M.stam=0
							if(M.stam<=0)
								if(src.identity=="ichigo")
									src.stam+=round(M.level*rand(5,10))
									src.Mstrength+=rand(25,50)
									src.strength=src.Mstrength
									src.Mdefense+=rand(25,50)
									src.defense=src.Mdefense
									src.Mreiatsu+=rand(25,50)
									src.reiatsu=src.Mreiatsu
									src.Mreiryoku+=rand(25,50)
									src.reiryoku=src.Mreiryoku
									src.savedstam=999999
									src.killpoints+=M.level
									world<<output("<font color=red>[src] grows stronger from [M]'s death!", "eventoutput.eventoutput")
								M.Death(src)
	proc/SurvivalCombat(mob/M)
		if(ismob(M))
			if(M.undershield)
				for(var/mob/orihime/trilink/T in get_step(src,src.dir)) if(T)
					M=T
					break
			if(src.attacking) return
			src.attacking = 1
			spawn(survival_level==3?8:survival_level==2?10:survival_level==1?12:12) if(src) attacking = 0
			if(istype(M, /mob/enemies/survivalmobs)) return
			flick("punch", src)
			if(prob(10)) spawn() M.PhysicalHit()
			view(M) << "[name] attacks [M.name]."
			M.hitpoints -= 1
			spawn() if(M&&M.realplayer)
				spawn() M.barupdate(src)
				spawn() M.Stats2()
				spawn() barupdate(M)

			if(M.hitpoints<=0)
				if(survival_players.Find(M)) survival_players-=M
				if(M.realplayer)
					M<<"+[round(M.survivalkills * (survival_level==3?80:survival_level==2?60:survival_level==1?40:40))] experience."
					M<<"+[(survival_level==3?1:0)] skill points.<br>+[(survival_level==3?25:0)] yen"
					M.exp += round(M.survivalkills * (survival_level==3?75:survival_level==2?50:survival_level==1?25:25))
					M.skillpoints += (survival_level==3?1:0)
					M.yen += (survival_level==3?25:0)
					M.insurvival = 0
					M.loc = locate(8, 193, 8)
					world<<output("<font color=red><i>[M] has been devoured with [M.survivalkills] kills and has been awarded [(survival_level==3?1:0)] SP.", "eventoutput.eventoutput")
					M.survivalkills = 0
					if(!(length(survival_players)))
						for(var/mob/B in players) if(B.realplayer&&B.watching)
							B.watching=0
							B.overlays-='watching.dmi'
							B.client.eye=B
							B.client.perspective=EYE_PERSPECTIVE
					else
						var/mob/P=pick(survival_players)
						if(P)
							for(var/mob/N in players) if(N.realplayer&&N.watching&&N.client.eye==M)
								N<<"Automatically switching view from [M] to [P]."
								N.client.eye=P
								N.client.perspective=EYE_PERSPECTIVE
				else del(M)
			if(M)
				switch(rand(1,5))
					if(1) M.blooddripright()
					if(2) M.blooddripleft()
					if(3) M.bloodsprayright()
					if(4) M.bloodsprayleft()
	Wandering_Soul
		New()
			..()
			spawn(20) src.immunitytoburial=0
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		Position="Soul"
		level=25
		invisibility=1
		NPC=1
		died=1
		density=1
		immunitytoburial=1
		stam=999999
		Mstam=999999
		reiatsu=1
		Mreiatsu=1
		strength=1
		Mstrength=1
		defense=1
		Mdefense=1
		reiryoku=1
		Mreiryoku=1
		wanderingsoul=1
		Frozen=0
		Moving=0

	WHollow
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Enemy"
		Position="Hollow"
		SmallBatHollow
			icon='!.dmi'
			name="Small Bat Hollow"
			level=150
			invisibility=1
			enemynpc=1
			hollow=1
			stam=1280
			Mstam=1280
			reiatsu=160
			Mreiatsu=160
			strength=180
			Mstrength=180
			defense=180
			Mdefense=180
			reiryoku=160
			Mreiryoku=160
			Frozen=0
			Moving=0
		SmallOctoHollow
			icon='octohollow1.dmi'
			name="Small Octo Hollow"
			level=200
			invisibility=1
			enemynpc=1
			hollow=1
			stam=1360
			Mstam=1360
			reiatsu=170
			Mreiatsu=170
			strength=190
			Mstrength=190
			defense=190
			Mdefense=190
			reiryoku=170
			Mreiryoku=170
			Frozen=0
			Moving=0
		SmallSpiderHollow
			icon='spiderholloworange.dmi'
			name="Small Spider Hollow"
			level=250
			invisibility=1
			enemynpc=1
			hollow=1
			stam=1440
			Mstam=1440
			reiatsu=180
			Mreiatsu=180
			strength=200
			Mstrength=200
			defense=200
			Mdefense=200
			reiryoku=180
			Mreiryoku=180
			Frozen=0
			Moving=0
		SmallFishboneHollow
			icon='!.dmi'
			name="Small Fishbone Hollow"
			level=300
			invisibility=1
			enemynpc=1
			hollow=1
			stam=1520
			Mstam=1520
			reiatsu=190
			Mreiatsu=190
			strength=210
			Mstrength=210
			defense=210
			Mdefense=210
			reiryoku=190
			Mreiryoku=190
			Frozen=0
			Moving=0

	MEHollow
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Enemy"
		Position="Hollow"
		MediumBatHollow
			icon='medbat.dmi'
			name="Medium Bat Hollow"
			level=350
			enemynpc=1
			invisibility=1
			hollow=2
			Frozen=0
			Moving=0
			stam=4400
			Mstam=4400
			reiatsu=500
			Mreiatsu=500
			strength=510
			Mstrength=510
			defense=510
			Mdefense=510
			reiryoku=500
			Mreiryoku=500
		MediumOctoHollow
			icon='!.dmi'
			name="Medium Octo Hollow"
			level=400
			enemynpc=1
			invisibility=1
			hollow=2
			Frozen=0
			Moving=0
			stam=4480
			Mstam=4480
			reiatsu=510
			Mreiatsu=510
			strength=520
			Mstrength=520
			defense=520
			Mdefense=520
			reiryoku=510
			Mreiryoku=510
		MediumSpiderHollow
			icon='spiderhollowblue.dmi'
			name="Medium Spider Hollow"
			level=450
			enemynpc=1
			invisibility=1
			hollow=2
			Frozen=0
			Moving=0
			stam=4560
			Mstam=4560
			reiatsu=520
			Mreiatsu=520
			strength=530
			Mstrength=530
			defense=530
			Mdefense=530
			reiryoku=520
			Mreiryoku=520
		MediumFishboneHollow
			icon='!.dmi'
			name="Medium Fishbone Hollow"
			level=500
			enemynpc=1
			invisibility=1
			hollow=2
			Frozen=0
			Moving=0
			stam=4640
			Mstam=4640
			reiatsu=530
			Mreiatsu=530
			strength=540
			Mstrength=540
			defense=540
			Mdefense=540
			reiryoku=530
			Mreiryoku=530

	SHollow
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Enemy"
		Position="Hollow"
		StrongBatHollow
			icon='strongbat.dmi'
			icon_state="topmid"
			name="Strong Bat Hollow"
			level=550
			enemynpc=1
			invisibility=1
			hollow=3
			Frozen=0
			Moving=0
			New()
				..()
				overlays+=/obj/strongbath/TopLeft
				overlays+=/obj/strongbath/BottomLeft
				overlays+=/obj/strongbath/BottomMid
				overlays+=/obj/strongbath/BottomRight
				overlays+=/obj/strongbath/TopRight
			stam=6880
			Mstam=6880
			reiatsu=840
			Mreiatsu=840
			strength=850
			Mstrength=850
			defense=850
			Mdefense=850
			reiryoku=840
			Mreiryoku=840
		StrongOctoHollow
			icon='!.dmi'
			name="Strong Octo Hollow"
			level=600
			enemynpc=1
			invisibility=1
			hollow=3
			Frozen=0
			Moving=0
			stam=6960
			Mstam=6960
			reiatsu=850
			Mreiatsu=850
			strength=860
			Mstrength=860
			defense=860
			Mdefense=860
			reiryoku=850
			Mreiryoku=850
		StrongSpiderHollow
			icon='spiderhollowred.dmi'
			name="Strong Spider Hollow"
			level=650
			enemynpc=1
			invisibility=1
			hollow=3
			Frozen=0
			Moving=0
			stam=7040
			Mstam=7040
			reiatsu=860
			Mreiatsu=860
			strength=870
			Mstrength=870
			defense=870
			Mdefense=870
			reiryoku=860
			Mreiryoku=860
		StrongFishboneHollow
			icon='!.dmi'
			name="Strong Fishbone Hollow"
			level=700
			enemynpc=1
			invisibility=1
			hollow=3
			Frozen=0
			Moving=0
			stam=7120
			Mstam=7120
			reiatsu=870
			Mreiatsu=870
			strength=880
			Mstrength=880
			defense=880
			Mdefense=880
			reiryoku=870
			Mreiryoku=870

	MGHollow
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Enemy"
		Position="Hollow"
		icon='!.dmi'
		name="Menos Grande"
		level=1250
		invisibility=1
		enemynpc=1
		hollow=4
		Frozen=0
		Moving=0
		stam=15680
		Mstam=15680
		reiatsu=1850
		Mreiatsu=1850
		strength=1860
		Mstrength=1860
		defense=1860
		Mdefense=1860
		reiryoku=1850
		Mreiryoku=1850

	RogueShinigami
		attackableraces=list("Shinigami","Hollow")
		race_identity="Representative"
		Position="Vaizard"
		name="Rogue Shinigami"
		level=700
		shinigaminpc=1
		shinigami2npc=1
		invisibility=1
		rogue=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=8000
		Mstam=8000
		reiatsu=1000
		Mreiatsu=1000
		strength=1010
		Mstrength=1010
		defense=1010
		Mdefense=1010
		reiryoku=1000
		Mreiryoku=1000
		New()
			..()
			spawn(50) if(src)
				if(!src.woken&&!src.hougyokuguard) del(src)

	Shinigami
		attackableraces=list("Hollow","Sado","Inoue","Quincy","Weaponist","Representative")
		race_identity="Shinigami"
		Position="Shinigami"
		icon='!.dmi'
		name="Shinigami"
		level=600
		shinigaminpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=7200
		Mstam=7200
		reiatsu=900
		Mreiatsu=900
		strength=910
		Mstrength=910
		defense=910
		Mdefense=910
		reiryoku=900
		Mreiryoku=900

	Shinigami2
		attackableraces=list("Hollow","Sado","Inoue","Quincy","Weaponist","Representative")
		race_identity="Shinigami"
		Position="Shinigami"
		icon='!.dmi'
		name="Lieutenant"
		level=800
		shinigami2npc=1
		shinigaminpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=9600
		Mstam=9600
		reiatsu=1100
		Mreiatsu=1100
		strength=1110
		Mstrength=1110
		defense=1110
		Mdefense=1110
		reiryoku=1100
		Mreiryoku=1100

	Shinigami3
		attackableraces=list("Hollow","Sado","Inoue","Quincy","Weaponist","Representative")
		race_identity="Shinigami"
		Position="Shinigami"
		icon='!.dmi'
		name="Captain"
		level=900
		shinigaminpc=1
		captainnpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=11200
		Mstam=11200
		reiatsu=1300
		Mreiatsu=1300
		strength=1310
		Mstrength=1310
		defense=1310
		Mdefense=1310
		reiryoku=1300
		Mreiryoku=1300

	PastBattle
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Past"
		Position="Shinigami"
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		Rukia
			name="Kuchiki, Rukia"
			level=450
			identity="rukia"
			shinigaminpc=1
			shinigami2npc=1
			stam=7250
			Mstam=7250
			reiatsu=1500
			Mreiatsu=1500
			strength=1500
			Mstrength=1500
			defense=250
			Mdefense=250
			reiryoku=250
			Mreiryoku=250
		Hinamori
			name="Hinamori, Momo"
			level=550
			identity="hinamori"
			shinigaminpc=1
			shinigami2npc=1
			stam=8500
			Mstam=8500
			reiatsu=1750
			Mreiatsu=1750
			strength=1750
			Mstrength=1750
			defense=500
			Mdefense=500
			reiryoku=500
			Mreiryoku=500
		Renji
			name="Abarai, Renji"
			level=650
			identity="renji"
			shinigaminpc=1
			shinigami2npc=2
			stam=10000
			Mstam=10000
			reiatsu=2000
			Mreiatsu=2000
			strength=2000
			Mstrength=2000
			defense=750
			Mdefense=750
			reiryoku=750
			Mreiryoku=750
		Kira//doesn't have bankai
			name="Kira, Izuru"
			level=750
			identity="kira"
			shinigaminpc=1
			shinigami2npc=1
			stam=11500
			Mstam=11500
			reiatsu=2250
			Mreiatsu=2250
			strength=2250
			Mstrength=2250
			defense=1000
			Mdefense=1000
			reiryoku=1000
			Mreiryoku=1000
		Ikkaku
			name="Madarame, Ikkaku"
			level=850
			identity="ikkaku"
			shinigaminpc=1
			shinigami2npc=2
			stam=13000
			Mstam=13000
			reiatsu=2500
			Mreiatsu=2500
			strength=2500
			Mstrength=2500
			defense=1250
			Mdefense=1250
			reiryoku=1250
			Mreiryoku=1250
		Toushirou
			name="Hitsugaya, Toushirou"
			level=950
			identity="toushirou"
			shinigaminpc=1
			captainnpc=1
			stam=14500
			Mstam=14500
			reiatsu=2750
			Mreiatsu=2750
			strength=2750
			Mstrength=2750
			defense=1500
			Mdefense=1500
			reiryoku=1500
			Mreiryoku=1500
		Gin
			name="Ichimaru, Gin"
			level=1050
			identity="gin"
			shinigaminpc=1
			captainnpc=1
			stam=16000
			Mstam=16000
			reiatsu=3000
			Mreiatsu=3000
			strength=3000
			Mstrength=3000
			defense=1750
			Mdefense=1750
			reiryoku=1750
			Mreiryoku=1750
		Byakuya
			name="Kuchiki, Byakuya"
			level=1150
			identity="byakuya"
			shinigaminpc=1
			captainnpc=1
			stam=17500
			Mstam=17500
			reiatsu=3250
			Mreiatsu=3250
			strength=3250
			Mstrength=3250
			defense=2000
			Mdefense=2000
			reiryoku=2000
			Mreiryoku=2000
		Ukitake
			name="Ukitake, Juushirou"
			level=1250
			identity="ukitake"
			shinigaminpc=1
			captainnpc=1
			stam=19000
			Mstam=19000
			reiatsu=3500
			Mreiatsu=3500
			strength=3500
			Mstrength=3500
			defense=2250
			Mdefense=2250
			reiryoku=2250
			Mreiryoku=2250
		Kenpachi
			name="Zaraki, Kenpachi"
			level=1350
			identity="kenpachi"
			shinigaminpc=1
			captainnpc=1
			stam=20500
			Mstam=20500
			reiatsu=3750
			Mreiatsu=3750
			strength=3750
			Mstrength=3750
			defense=2500
			Mdefense=2500
			reiryoku=2500
			Mreiryoku=2500

	Ichigo
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		Position="Human"
		name="Kurosaki, Ichigo"
		identity="ichigo"
		level=5000
		invisibility=1
		enemynpc=1
		Frozen=0
		Moving=0
		attackspeed=7
		stam=500000
		Mstam=500000
		reiatsu=2500
		Mreiatsu=2500
		strength=2500
		Mstrength=2500
		defense=2500
		Mdefense=2500
		reiryoku=2500
		Mreiryoku=2500

	SpiritBLN
		attackableraces=list("Empty")
		race_identity="Dummy"
		Position="Spirit"
		icon='Blanks.dmi'
		name="Spirit of BLN"
		identity="spirit"
		level=9999
		invisibility=1
		enemynpc=1
		Frozen=0
		Moving=0
		attackspeed=7
		stam=1000000
		Mstam=1000000
		reiatsu=5000
		Mreiatsu=5000
		strength=5000
		Mstrength=5000
		defense=5000
		Mdefense=5000
		reiryoku=5000
		Mreiryoku=5000
		density=0

	specialmenos
		attackableraces=list("Shinigami","Sado","Inoue","Quincy","Weaponist","Representative","Human","Hollow")
		race_identity="Special Menos"
		Position="Hollow"
		icon='!.dmi'
		name="Arrancar"
		level=750
		arrancarnpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=9616
		Mstam=9616
		reiatsu=1100
		Mreiatsu=1100
		strength=1100
		Mstrength=1100
		defense=1100
		Mdefense=1100
		reiryoku=1100
		Mreiryoku=1100
		New()
			..()
			spawn(600) if(src)
				view(src)<<"[src] has faded into the darkness, off to grow even stronger.."
				del(src)

	Arranca
		attackableraces=list("Shinigami","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Hollow"
		Position="Hollow"
		icon='!.dmi'
		name="Gillian Arrancar"
		level=650
		arrancarnpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=8016
		Mstam=8016
		reiatsu=970
		Mreiatsu=970
		strength=970
		Mstrength=970
		defense=970
		Mdefense=970
		reiryoku=970
		Mreiryoku=970

	Arranca2
		attackableraces=list("Shinigami","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Hollow"
		Position="Hollow"
		icon='!.dmi'
		name="Ajuuca Arrancar"
		level=750
		arrancarnpc=1
		ajuucanpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=9616
		Mstam=9616
		reiatsu=1100
		Mreiatsu=1100
		strength=1100
		Mstrength=1100
		defense=1100
		Mdefense=1100
		reiryoku=1100
		Mreiryoku=1100

	Arranca3
		attackableraces=list("Shinigami","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Hollow"
		Position="Hollow"
		icon='!.dmi'
		name="Vasterode Arrancar"
		level=1000
		arrancarnpc=1
		vasterodenpc=1
		invisibility=1
		Frozen=0
		Moving=0
		enemynpc=1
		stam=12016
		Mstam=12016
		reiatsu=1400
		Mreiatsu=1400
		strength=1400
		Mstrength=1400
		defense=1400
		Mdefense=1400
		reiryoku=1400
		Mreiryoku=1400

	HollowSelf
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		Position="Hollow"
		name="Inner Hollow"
		level=1100
		isvaizard=1
		enemynpc=1
		Frozen=0
		Moving=0
		icon='HollowSelf.dmi'
		stam=15020
		Mstam=15020
		reiatsu=1400
		Mreiatsu=1400
		strength=1400
		Mstrength=1400
		defense=1400
		Mdefense=1400
		reiryoku=1400
		Mreiryoku=1400

	BankaiDoll
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		Position="???"
		name="Bankai Doll"
		level=1100
		isvaizard=1
		enemynpc=1
		Frozen=0
		Moving=0
		icon='HollowSelf.dmi'
		stam=15020
		Mstam=15020
		reiatsu=1400
		Mreiatsu=1400
		strength=1400
		Mstrength=1400
		defense=1400
		Mdefense=1400
		reiryoku=1400
		Mreiryoku=1400

	Copy
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		name="Copy"
		level=1100
		enemynpc=1
		clone=1
		Frozen=0
		Moving=0
		stam=15020
		Mstam=15020
		reiatsu=1400
		Mreiatsu=1400
		strength=1400
		Mstrength=1400
		defense=1400
		Mdefense=1400
		reiryoku=1400
		Mreiryoku=1400

	Bully
		attackableraces=list("Empty")
		race_identity="Bully"
		Position="Human"
		icon='!.dmi'
		name="Bully"
		level=50
		NPC=1
		invisibility=0
		enemynpc=2
		rukongai=1
		Frozen=0
		Moving=0
		stam=250
		Mstam=250
		reiatsu=50
		Mreiatsu=50
		strength=50
		Mstrength=50
		defense=25
		Mdefense=25
		reiryoku=25
		Mreiryoku=25

	Wandering_Drunk
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		Position="Rokugan"
		icon='!.dmi'
		name="Wandering Drunk"
		level=150
		invisibility=1
		enemynpc=1
		rukongai=1
		Frozen=0
		Moving=0
		stam=1281
		Mstam=1281
		reiatsu=160
		Mreiatsu=160
		strength=170
		Mstrength=170
		defense=50
		Mdefense=50
		reiryoku=50
		Mreiryoku=50

	Wandering_Fighter
		attackableraces=list("Shinigami","Hollow","Sado","Inoue","Quincy","Weaponist","Representative","Human")
		race_identity="Dummy"
		Position="Rokugan"
		icon='!.dmi'
		name="Wandering Fighter"
		level=350
		enemynpc=1
		invisibility=1
		rukongai=2
		Frozen=0
		Moving=0
		stam=4402
		Mstam=4402
		reiatsu=530
		Mreiatsu=530
		strength=540
		Mstrength=540
		defense=50
		Mdefense=50
		reiryoku=50
		Mreiryoku=50

turf/safezone
	density=1
	cantshunpo=1
	Enter(A)
		if(ismob(A))
			var/mob/M = A
			if(M.realplayer)
				M.safe=1
				var/count=0
				for(var/obj/T in get_step(M,M.dir)) count++
				if(!count) return 1
			else del(M)
		else return 1
turf/safezoneEND
	density=1
//	icon='logbarrier.dmi'
	Enter(A)
		if(ismob(A))
			var/mob/M = A
			if(M.realplayer) M.safe=1
			else del(M)
		else return 1
mob
	proc
		NPCActivate()
			set background=1
			if(!src.realplayer||src.level<150) return
			src.aicool=1
			spawn(2) if(src) aicool=0
			for(var/mob/enemies/S in oview(7,src))
				if(src&&S&&S.ready&&!(S.woken)&&!(S.deactivated)&&!(S.clone))
					if((src.race_identity in S.attackableraces))
						S.attacker=src
						spawn() if(S) S.wakeUp()
						break
atom/movable
	var/tmp/dripnum=0
mob
	Move()
		if(!src.Moving)
			if(src.Frozen&&src.client||src.stunned||src.shopping||src.knockedout||src.shocked||src.animating||src.beingraped||src.beingpunished||src.luppifrozen||src.reportafk||src.tubehit||src.digging||src.viewingtestness||src.popup2||src.targetshooting||src.stunned||src.doingfood||src.runningfrom!="") return
			if(src.realplayer)
				src.Moving=1
				if(src.hougpower&&!src.redflag&&!src.blueflag) spawn(((src.leghindered||src.slowed)?2:0)) src.Moving=0
				else
					if(src.insadochallenge) spawn(src.Move_Delay) src.Moving=0
					else
						if(src.inyoruichichallenge) spawn(1) src.Moving=0
						else
							if(src.redflag||src.blueflag) spawn(src.Move_Delay+((src.leghindered||src.slowed)?3:1)) src.Moving=0
							else
								if(src.fatigue<99&&(src.bat&&!src.octo&&!src.fishbone&&!src.spider&&src.IShollow&&!src.temphollow||src.inreleasediablo||src.bowwield&&!src.strafe||src.inshikai||src.ISweaponist&&src.wearingclothes["soccerball"]==1&&!src.inshikai||src.ISweaponist&&(usr.wearingclothes["soccerball"]==1||usr.wearingclothes["ururugun"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wearingclothes["fightinggloves"]==1)&&!src.inshikai||src.inrelease&&src.ISinoue||src.inrelease&&src.ISsado&&src.sadoarmtwo||src.speedpill||src.inbankai||src.hollowrank=="Ajuuca"||src.hollowrank=="Vasterode"||src.inreleasediablo||src.isarrancar||src.bowwield&&src.sanreiM>=100&&!src.strafe))
									if(src.inbankai||src.speedpill||src.ISweaponist&&src.inshikai||src.isarrancar&&src.inshikai&&!src.barragan||src.bowwield&&src.finalform||src.bowwield&&src.finalbow) spawn(src.Move_Delay-((src.leghindered||src.slowed)?0:2)) src.Moving=0
									else spawn(src.Move_Delay-((src.leghindered||src.slowed)?-2:1)) src.Moving=0
								else
									if(src.fatigue<99)spawn(src.Move_Delay+((src.leghindered||src.slowed)?2:0)) src.Moving=0
									else spawn(src.Move_Delay+((src.leghindered||src.slowed)?3:1)) src.Moving=0
				if(!src.safe&&src.level>150&&src.wound>=25&&!src.blddly)
					var/probamount=round(src.wound/2)
					if(prob(probamount))
						src.blddly=1
						spawn(rand(2,8)) if(src) src.blddly=0
						switch(rand(1,5))
							if(1) src.blooddripright()
							if(2) src.blooddripleft()
							if(3) src.bloodsprayright()
							if(4) src.bloodsprayleft()
							if(5) src.bloodsplat()
				if(src.ghindicater)
					src.ghindicater=0
					src.overlays-='!in.dmi'
					src.overlays+='!out.dmi'
					spawn(10) if(src) src.overlays-='!out.dmi'
				if(!(locate(/turf/safezone) in loc)&&src.safe)safe=0
				if((locate(/turf/safezone) in loc)&&!src.safe||src.insadochallenge)safe=1
				if(!(locate(/turf/inseat) in loc)&&src.inseat)inseat=0
				if(!(locate(/turf/ambushzone) in loc)&&src.canbeambushed)src.canbeambushed=0
				if(src.inbankai&&src.tousen)
					var/count=0
					var/count22=0
					for(var/mob/L in oview(1,src))
						count++
						break
					for(var/obj/tousen/TousenBankai/T in oview(7,src)) if(T.TOwner==src)
						count22++
						break
					if(!count&&count22)
						src.see_invisible=3
						src.invisibility=2
					else src.invisibility=1
				if(src.realworld) if(src.z==3||src.z==5) src.realworld=0
				if(!src.realworld) if(src.z==1||src.z==4||src.z==9) src.realworld=1
				if(!src.regenerating&&src.stam<src.Mstam) spawn() src.Regeneration()
				if(src.wound>=100&&!src.safe&&!src.allowedtogo&&!src.ohpeed)
					if(src.level>=150) src.stam-=round(src.Mstam/10)
					else src.wound=99
					if(src.stam<=0)
						for(var/mob/S in view()) if(S.realplayer&&S in players&&src.invisibility&&S.see_invisible) S<<"[src] is knocked out due to fatigue."
						src.knockedout=1
						src.lasthit="K.O."
						src.overlays-='sadocharge.dmi'
						src.overlays-='volcanicafire.dmi'
						src.Frozen=1
						if(holdinghougyoku=="[src.name]")
							var/obj/Hougyoku/H=new()
							if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
							if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
							if(hougyoku=="Earth") H.loc=locate(194,10,2)
							holdinghougyoku="None"
							world<<"<font color=white><font size=2>[src] has been knocked out, forcing the Hougyoku back into the hands of [hougyoku]."
						if(src.joinedctf)
							if(src.redflag)
								src.redflag=0
								src.overlays-='redflagtag.dmi'
								world<<output("<font color=yellow>[src] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
								for(var/obj/flag/FlagR/FR in world)
									FR.loc=src.loc
									FR.invisibility=0
							if(src.blueflag)
								src.blueflag=0
								src.overlays-='blueflagtag.dmi'
								world<<output("<font color=yellow>[src] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
								for(var/obj/flag/FlagB/FB in world)
									FB.loc=src.loc
									FB.invisibility=0
							spawn(900)if(src&&ctf&&src.knockedout&&!ctfregis)
								src.doing=0
								src.overlays-='ko.dmi'
								src.Frozen=0
								spawn() src.Regeneration()
								src.knockedout=0
								src.stam=1
								src.stam+=round(src.Mstam/4)
								src.reiryoku+=round(src.Mreiryoku/4)
								src.fatigue-=25
								if(src.reiryoku>src.Mreiryoku)src.reiryoku=src.Mreiryoku
								if(src.fatigue<0)src.fatigue=0
								var/rx=1
								var/ry=1
								switch(rand(1,2))
									if(1)
										rx=rand(59,128)
										ry=rand(176,194)
									if(2)
										rx=rand(62,131)
										ry=rand(138,157)
								src.loc=locate(rx,ry,10)
						if(tournament)
							if(src==(combatant1||combatant2||combatant3))
								for(var/mob/C in tournamentfighters) if(C&&src&&C==src)
									tournamentfighters-=C
									break
								for(var/mob/C in tournamentfighters2) if(C&&src&&C==src)
									tournamentfighters2-=C
									break
								src.intournament=0
								var/listcount1=0
								var/listcount2=0
								src.loc=locate(8,193,8)
								for(var/mob/H in tournamentfighters) listcount1++
								for(var/mob/H in tournamentfighters2) listcount2++
								if(listcount1<=0&&listcount2>=1) workingonlist=2
								if(listcount2<=0&&listcount1>=1) workingonlist=1
								src.infight=0
								for(var/mob/T in players) if(T.realplayer)
									T<<output("<font size=3>[src] has lost.", "eventoutput.eventoutput")
									if(T.watching&&T.client.eye==src)
										T<<"Automatically switching view from [src] to yourself."
										T.client.eye=T
										T.client.perspective=EYE_PERSPECTIVE
								loserdelcared=1
						src.doing=1
						src.chargingblast=0
						src.tournamentstam=0
						src.stam=0
						src.kesshundoing=0
						src.overlays+='ko.dmi'
						if(src.ISinoue&&src.bloodmistU)
							for(var/mob/orihime/trilink/K in src.fairies) if(K&&K.owner==src) del(K)
							for(var/obj/fairies/Fairy2/F2 in src.fairies) if(F2&&F2.owner==src) F2.invisibility=0
							for(var/obj/fairies/Fairy3/F3 in src.fairies) if(F3&&F3.owner==src) F3.invisibility=0
							for(var/obj/fairies/Fairy5/F5 in src.fairies) if(F5&&F5.owner==src) F5.invisibility=0
							src.bloodmistU=0
							src<<"You stop Santen Kesshun."
							src.kesshundoing=0
						if(src.insurvival)
							src.loc=locate(8,193,8)
							world<<output("<font size=2><font color=yellow><i>[src] has knocked themself out with [src.survivalkills] kills.", "eventoutput.eventoutput")
							src<<"+[round(src.survivalkills*50)] experience."
							src.exp+=round(src.survivalkills*50)
							src.survivalkills=0
							src.insurvival=0
							if(survival_players.Find(src)) survival_players.Remove(src)
						spawn(900) if(src.knockedout&&!src.joinedctf&&!src.redteam&&!src.blueteam)
							src.doing=0
							src.overlays-='ko.dmi'
							src.Frozen=0
							if(src.wound>=100) src.wound=99
							spawn() src.Regeneration()
							src.knockedout=0
						return
				if(!src.aicool&&!src.redteam&&!src.blueteam) spawn() src.NPCActivate()
			..()
			if(src.spinbladeout) for(var/obj/spinblade/S in src.shuriken) if(S) if(S.owner==src&&!S.fired) S.loc=src.loc
			if(src.inrelease) for(var/obj/fairies/S in src.fairies) if(S) if(S.owner==src&&!S.fired) S.loc=src.loc
mob/proc/wakeUp()
	set background=1
	var/mob/enemies/E=src
	if(src.orihimetarget&&!src.woken)
		src.woken=1
		spawn while(1&&!src.deactivated)
			if(src.attacker in view(src))
				if(!src.Frozen||!src.stunned||!src.Moving)
					var/mob/L=src.attacker
					if(L in view(1,src)) step_towards(src,L)
					else step_to(src,L)
			else
				var/mob/L=src.attacker
				if(L in world) src.newlocate3(L)
				else
					del(src)
					break
			sleep(9)
	else if(!src.woken)
		if(src.clone&&!src.NPC)
			src.woken=1
			spawn while(1&&!src.deactivated)
				if(src.attacker in view(src))
					if(!src.Frozen||!src.stunned||!src.Moving)
						var/mob/L=src.attacker
						if(L in view(1,src)) E.Combat(L)
						else step_to(src,L)
				else
					var/mob/L=src.attacker
					if(L in world) src.newlocate3(L)
					else
						del(src)
						break
				sleep(3)
		if(src.race_identity=="Survival")
			src.woken=1
			spawn while(1&&!src.deactivated)
				if(src.attacker in view(src))
					if(!src.Frozen||!src.stunned||!src.Moving)
						var/mob/L=src.attacker
						if(L in view(1,src)) E.SurvivalCombat(L)
						else step_to(src,L)
				else
					var/mob/L=src.attacker
					if(L) L.beingfollowed=0
					src.hasfollowing=null
					src.attacker=null
					src.dir=SOUTH
					src.woken=0
					break
				sleep(survival_level==3?3:survival_level==2?4:survival_level==1?5:5)
		if(src.wanderingsoul&&src.NPC&&!src.clone)
			src.woken=1
			spawn while(1&&!src.deactivated)
				if(src.attacker in view(src)) step_away(src,src.attacker)
				else
					var/mob/L=src.attacker
					if(L) L.beingfollowed=0
					src.icon_state=""
					src.hasfollowing=null
					src.strength=src.Mstrength
					src.inshikai=0
					src.inbankai=0
					src.attacker=null
					src.underlays=list()
					src.stam=src.Mstam
					src.dir=SOUTH
					src.woken=0
					if(src.ambushnpc) del(src)
					break
				sleep(3)
		if((!src.arrancarnpc&&!src.shinigaminpc&&!src.wanderingsoul&&!src.NPC&&!src.clone)||istype(src,/mob/enemies/Bully)||istype(src,/mob/enemies/SpiritBLN))
			src.woken=1
			if(src.identity=="spirit")
				var/mob/Q=src.attacker
				walk(0,src)
				src.density=1
				src.Frozen=0
				src.Moving=0
				src.newlocate3(Q)
			spawn while(1&&!src.deactivated)
				if(src.attacker in view(src))
					var/mob/L=src.attacker
					if(!src.Frozen&&!src.Moving)
						if(src.stam<=src.Mstam/4.5&&src.identity!="ichigo"&&src.identity!="spirit") step_away(src,src.attacker)
						else
							if(src.identity=="ichigo"&&!src.ichigoenhance&&L.level>=1400)
								src.ichigoenhance=1
								view(src)<<"<font color=red>[src] starts losing control to [L]!</font>"
								src.overlays-='ichigomask.dmi'
								src.overlays+='Vaizard mask6.dmi'
								src.overlays+='Floor Effect.dmi'
								src.Mstrength+=1000
								src.strength+=1000
								src.Mdefense+=1000
								src.defense+=1000
								src.Mreiatsu+=1000
								src.reiatsu+=1000
								src.Mreiryoku+=1000
								src.reiryoku+=1000
							if(src.identity=="ichigo"&&src.ichigoenhance&&L.level<1400)
								src.ichigoenhance=0
								view(src)<<"<font color=green>[src] relaxes towards [L].</font>"
								src.overlays+='ichigomask.dmi'
								src.overlays-='Vaizard mask6.dmi'
								src.overlays-='Floor Effect.dmi'
								src.Mstrength-=1000
								src.strength-=1000
								src.Mdefense-=1000
								src.defense-=1000
								src.Mreiatsu-=1000
								src.reiatsu-=1000
								src.Mreiryoku-=1000
								src.reiryoku-=1000
							if(L in view(1,src)) E.Combat(L)
							else
								if(src.identity!="ichigo"&&src.identity!="spirit") step_to(src,L)
								else
									if(prob(max(10,round((src.stam*100/src.Mstam)/2)))) src.newlocate3(L)
									else step_to(src,L)
							if(src.identity=="ichigo"&&!src.cerodelay&&(src.dir==NORTH||src.dir==SOUTH||src.dir==WEST||src.dir==EAST))
								src.cerodelay=1
								var/timer=((src.ichigoenhance?5:20)+round(src.stam*100/src.Mstam))
								spawn(timer) if(src) src.cerodelay=0
								src.Frozen=1
								var/obj/shikai/ichigo6/I = new()
								var/obj/shikai/ichigo6/J = new()
								var/obj/shikai/ichigo6/K = new()
								I.icon_state="1"
								J.icon_state="2"
								K.icon_state="3"
								I.dir=src.dir
								J.dir=src.dir
								K.dir=src.dir
								I.loc=src.loc
								J.loc=src.loc
								K.loc=src.loc
								I.owner=src
								J.owner=src
								K.owner=src
								walk(I,src.dir,1)
								walk(J,src.dir,1)
								walk(K,src.dir,1)
								if(src.dir==NORTH)
									J.x-=1
									I.x+=1
								if(src.dir==SOUTH)
									J.x-=1
									I.x+=1
								if(src.dir==WEST)
									J.y-=1
									I.y+=1
								if(src.dir==EAST)
									J.y-=1
									I.y+=1
								spawn(2) if(src) src.Frozen=0
							if(src.identity=="ichigo"||src.identity=="spirit")
								var/formula=round(src.stam*100/src.Mstam)
								if(formula<=100&&formula>=80) src.attackspeed=6
								if(formula<=79&&formula>=60) src.attackspeed=5
								if(formula<=59&&formula>=40) src.attackspeed=4
								if(formula<=39&&formula>=20) src.attackspeed=3
								if(formula<=19) src.attackspeed=2
							if(istype(src,/mob/enemies/MGHollow/)&&!src.cerodelay)
								src.cerodelay=1
								spawn(rand(70,150)) if(src)
									src.cerodelay=0
									if(src.dir==NORTH||src.dir==SOUTH||src.dir==WEST||src.dir==EAST)
										src.Frozen=1
										spawn(2) if(src) src.Frozen=0
										var/obj/kidou/ACeros/A=new()
										A.owner=src
										if(src.dir==NORTH||src.dir==SOUTH) A.pixel_x-=16
										if(src.dir==WEST||src.dir==EAST) A.pixel_y-=16
										if(src.dir==NORTH) A.pixel_y-=16
										if(src.dir==EAST) A.pixel_x-=16
										A.canlaytrail=1
										A.dir=src.dir
										A.loc=src.loc
										walk(A,src.dir)
				else
					var/mob/L=src.attacker
					if(L) L.beingfollowed=0
					if(src.identity=="spirit") src.density=0
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					if(src.name=="Madarame, Ikkaku")
						src.overlays-='hoozookimaru.dmi'
						src.overlays-='hoozookimaru.dmi'
						src.overlays-='Ikkaku Bankai3.dmi'
						src.overlays-='Ikkaku Bankai3.dmi'
					if(src.name=="Abarai, Renji")
						src.overlays-=/obj/Z_Zabimaru
						src.overlays-=/obj/Z_Zabimaru
						src.overlays-='renjicloth.dmi'
						src.overlays-='renjicloth.dmi'
						src.overlays-='HihiouZabimaru.dmi'
						src.overlays-='HihiouZabimaru.dmi'
					if(src.name=="Kuchiki, Byakuya")
						src.overlays-='senkeiover.dmi'
						src.overlays-='senkeiover.dmi'
					if(src.name=="Kuchiki, Rukia")
						src.overlays-='Z_Rukia.dmi'
						src.overlays-='Z_Rukia.dmi'
						src.overlays-='rukiarelease.dmi'
						src.overlays-='rukiarelease.dmi'
					if(src.name=="Ichimaru, Gin")
						src.overlays-='Z_Shinsou.dmi'
						src.overlays-='Z_Shinsou.dmi'
					if(src.name=="Hinamori, Momo")
						src.overlays-='Z_Tobiume.dmi'
						src.overlays-='Z_Tobiume.dmi'
					if(src.name=="Kira, Izuru")
						src.overlays-='Z_Wabasuke.dmi'
						src.overlays-='Z_Wabasuke.dmi'
					if(src.name=="Hitsugaya, Toushirou")
						var/obj/Bankai/DaigurenMidDown/D=new()
						src.underlays-=D
						src.overlays-=/obj/Bankai/Toushiback
						del(D)
					if(src.name=="Ukitake, Juushirou")
						src.overlays-='UkitakeShikaiFinal.dmi'
						src.overlays-='UkitakeShikaiFinal.dmi'
					src.icon_state=""
					src.hasfollowing=null
					src.strength=src.Mstrength
					src.inshikai=0
					src.inbankai=0
					src.attacker=null
					src.underlays=list()
					src.overlays-=/obj/fullRR
					src.wound=0
					if(src.race_identity!="Dummy") src.stam=src.Mstam
					if(src.race_identity!="Past"&&src.race_identity!="Dummy") src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
					src.dir=SOUTH
					src.woken=0
					if(src.identity=="spirit") spawn() src.spiritwarp()
					if(src.ambushnpc) del(src)
					if(src.race_identity=="Special Menos") del(src)
					break
				sleep((src.identity=="ichigo"||src.identity=="spirit")?2:4)
		else if(!src.wanderingsoul&&!src.NPC&&!src.clone)
			var/mob/T=src.attacker
			if(src.shinigaminpc&&T&&(T.beingfollowed==0||T.beingfollowed==2))
				src.woken=1
				if(T.beingfollowed!=2) T.beingfollowed=1
				src.overlays+='Zanpaktou.dmi'
				src.icon_state="Sword Stance"
				src.wieldingsword=1
				spawn while(1&&!src.deactivated)
					if(src.attacker in view(src))
						if(!src.Frozen&&!src.Moving)
							var/mob/L=src.attacker
							if(L in view(1,src)) E.Combat(L)
							else step_to(src,L)
							var/formula=round(src.stam*100/src.Mstam)
							if(formula<=50&&!src.inshikai&&!src.inbankai&&(src.shinigami2npc||src.captainnpc)) spawn() src.NPCShikai()
							if(formula<=25&&src.inshikai&&!src.inbankai&&(src.shinigami2npc==2||src.captainnpc)) spawn() src.NPCBankai()
					else
						var/mob/L=src.attacker
						if(L) L.beingfollowed=0
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						if(src.name=="Madarame, Ikkaku")
							src.overlays-='hoozookimaru.dmi'
							src.overlays-='hoozookimaru.dmi'
							src.overlays-='Ikkaku Bankai3.dmi'
							src.overlays-='Ikkaku Bankai3.dmi'
						if(src.name=="Abarai, Renji")
							src.overlays-=/obj/Z_Zabimaru
							src.overlays-=/obj/Z_Zabimaru
							src.overlays-='renjicloth.dmi'
							src.overlays-='renjicloth.dmi'
							src.overlays-='HihiouZabimaru.dmi'
							src.overlays-='HihiouZabimaru.dmi'
						if(src.name=="Kuchiki, Byakuya")
							src.overlays-='senkeiover.dmi'
							src.overlays-='senkeiover.dmi'
						if(src.name=="Kuchiki, Rukia")
							src.overlays-='Z_Rukia.dmi'
							src.overlays-='Z_Rukia.dmi'
							src.overlays-='rukiarelease.dmi'
							src.overlays-='rukiarelease.dmi'
						if(src.name=="Ichimaru, Gin")
							src.overlays-='Z_Shinsou.dmi'
							src.overlays-='Z_Shinsou.dmi'
						if(src.name=="Hinamori, Momo")
							src.overlays-='Z_Tobiume.dmi'
							src.overlays-='Z_Tobiume.dmi'
						if(src.name=="Kira, Izuru")
							src.overlays-='Z_Wabasuke.dmi'
							src.overlays-='Z_Wabasuke.dmi'
						if(src.name=="Hitsugaya, Toushirou")
							var/obj/Bankai/DaigurenMidDown/D=new()
							src.underlays-=D
							src.overlays-=/obj/Bankai/Toushiback
							del(D)
						if(src.name=="Ukitake, Juushirou")
							src.overlays-='UkitakeShikaiFinal.dmi'
							src.overlays-='UkitakeShikaiFinal.dmi'
						src.icon_state=""
						src.hasfollowing=null
						src.strength=src.Mstrength
						src.inshikai=0
						src.inbankai=0
						src.attacker=null
						src.underlays=list()
						src.overlays-=/obj/fullRR
						src.stam=src.Mstam
						if(src.race_identity!="Past"&&src.race_identity!="Dummy") src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
						src.dir=SOUTH
						src.woken=0
						if(src.ambushnpc) del(src)
						if(src.race_identity=="Special Menos") del(src)
						break
					sleep(3)
			if(src.arrancarnpc&&T&&(T.beingfollowed==0||T.beingfollowed==2)&&!src.clone)
				src.woken=1
				if(T.beingfollowed!=2) T.beingfollowed=1
				src.overlays+='Zanpaktou.dmi'
				src.icon_state="Sword Stance"
				src.wieldingsword=1
				spawn while(1&&!src.deactivated)
					if(src.attacker in view(src))
						if(!src.Frozen&&!src.Moving)
							var/mob/L=src.attacker
							if(L in view(1,src)) E.Combat(L)
							else step_to(src,L)
							var/stampercent=src.stam*100/src.Mstam
							if(src.arrancarnpc&&stampercent<=35&&!src.inshikai) spawn() src.NPCAShikai()
					else
						var/mob/L=src.attacker
						if(L) L.beingfollowed=0
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.overlays-=/obj/fullRR
						src.overlays-=/obj/fullRR
						src.icon_state=""
						src.hasfollowing=null
						src.strength=src.Mstrength
						src.inshikai=0
						src.inbankai=0
						src.attacker=null
						src.underlays=list()
						src.stam=src.Mstam
						src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
						src.dir=SOUTH
						src.woken=0
						if(src.ambushnpc) del(src)
						break
					sleep(3)
mob/proc/NPCShikai()
	src.inshikai=1
	src.stam+=round(src.Mstam/3)
	src.strength=src.Mstrength*1.3
	if(src.name=="Ukitake, Juushirou")
		src.Frozen=1
		src.goingshikai=1
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: All waves, rise now and become my shield.", "OutputPane.battleoutput")
		sleep(2)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Lightning, strike now and become my blade.", "OutputPane.battleoutput")
		sleep(2)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Sougyo no Kotowari!", "OutputPane.battleoutput")
		src.Frozen=0
		src.goingshikai=0
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='UkitakeShikaiFinal.dmi'
	if(src.name=="Hitsugaya, Toushirou")
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Sit upon the frozen heavens, Hyourinmaru!", "OutputPane.battleoutput")
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='Z_Toushirou.dmi'
	if(src.name=="Hinamori, Momo")
		src.dir=SOUTH
		src.Frozen=1
		src.goingshikai=1
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Snap, Tobiume!", "OutputPane.battleoutput")
		flick("Snap",src)
		sleep(6)
		src.Frozen=0
		src.goingshikai=0
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='Z_Tobiume.dmi'
	if(src.name=="Kira, Izuru")
		src.dir=SOUTH
		src.Frozen=1
		src.goingshikai=1
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Raise your head, Wabisuke.", "OutputPane.battleoutput")
		flick("RYH",src)
		sleep(11)
		src.Frozen=0
		src.goingshikai=0
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='Z_Wabasuke.dmi'
	if(src.name=="Kuchiki, Rukia")
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Dance, Sode no Shirayuki!", "OutputPane.battleoutput")
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='Z_Rukia.dmi'
	if(src.name=="Ichimaru, Gin")
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Shoot to kill, Ikorose.", "OutputPane.battleoutput")
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='Z_Shinsou.dmi'
	if(src.name=="Madarame, Ikkaku")
		src.dir=SOUTH
		src.Frozen=1
		src.goingshikai=1
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Grow, Hozukimaru!", "OutputPane.battleoutput")
		flick("Howl2",src)
		sleep(6)
		src.Frozen=0
		src.goingshikai=0
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+='hoozookimaru.dmi'
	if(src.name=="Abarai, Renji")
		src.dir=SOUTH
		src.Frozen=1
		src.goingshikai=1
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Howl, Zabimaru!", "OutputPane.battleoutput")
		flick("Howl",src)
		sleep(6)
		src.Frozen=0
		src.goingshikai=0
		src.overlays-='Zanpaktou.dmi'
		if(src.woken)src.overlays+=/obj/Z_Zabimaru
	if(src.name=="Zaraki, Kenpachi")
		src.strength=src.Mstrength*1.4
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] has released their reiatsu!", "OutputPane.battleoutput")
		src.underlays+='kenpachiaura.dmi'
	if(src.name=="Kuchiki, Byakuya")
		src.dir=SOUTH
		src.Frozen=1
		src.goingshikai=1
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Scatter, Senbonzakura.", "OutputPane.battleoutput")
		flick("Scatter",src)
		sleep(21)
		src.Frozen=0
		src.goingshikai=0
		src.overlays-='Zanpaktou.dmi'
		src.icon_state=""
	else if(src.race_identity!="Past")
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] has unleashed Shikai!", "OutputPane.battleoutput")
		src.underlays+='kenpachiaura.dmi'
mob/proc/NPCBankai()
	src.inbankai=1
	src.stam+=round(src.Mstam/2.3)
	src.strength=src.Mstrength*1.6
	src.underlays-='kenpachiaura.dmi'
	src.underlays-='kenpachiaura.dmi'
	src.underlays-='kenpachiaura.dmi'
	if(src.name!="Zaraki, Kenpachi") view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Ban..kai.", "OutputPane.battleoutput")
	if(src.name=="Ukitake, Juushirou")
		src.dir=SOUTH
		src.Frozen=1
		src.goingbankai=1
		sleep(10)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] mumbles some mysterious words.", "OutputPane.battleoutput")
		if(src.woken)
			src.icon_state="Sword Stance"
		src.Frozen=0
		src.goingbankai=0
	if(src.name=="Hitsugaya, Toushirou")
		src.dir=SOUTH
		src.Frozen=1
		src.goingbankai=1
		flick("bankai",src)
		sleep(33)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Daiguren, Hyourinmaru!", "OutputPane.battleoutput")
		if(src.woken)
			var/obj/Bankai/DaigurenMidDown/D=new()
			src.underlays+=D
			src.overlays+=/obj/Bankai/Toushiback
			del(D)
		src.Frozen=0
		src.goingbankai=0
	if(src.name=="Ichimaru, Gin")
		src.dir=SOUTH
		src.Frozen=1
		src.goingbankai=1
		flick("bankai",src)
		sleep(33)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] mumbles some mysterious words.", "OutputPane.battleoutput")
		src.Frozen=0
		src.goingbankai=0
	if(src.name=="Madarame, Ikkaku")
		src.dir=SOUTH
		src.Frozen=1
		src.goingbankai=1
		flick("bankai",src)
		sleep(34)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Ryuumon, Houzukimaru!", "OutputPane.battleoutput")
		src.overlays-='hoozookimaru.dmi'
		if(src.woken)
			src.overlays+='Ikkaku Bankai3.dmi'
			src.underlays+='ikkakubankai1.dmi'
		src.Frozen=0
		src.goingbankai=0
	if(src.name=="Abarai, Renji")
		src.dir=SOUTH
		src.Frozen=1
		src.goingbankai=1
		flick("bankai",src)
		sleep(34)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Hihio, Zabimaru!", "OutputPane.battleoutput")
		src.overlays-=/obj/Z_Zabimaru
		src.overlays-=/obj/Z_Zabimaru
		if(src.woken)
			src.overlays+='renjicloth.dmi'
			src.overlays+='HihiouZabimaru.dmi'
		src.Frozen=0
		src.goingbankai=0
	if(src.name=="Zaraki, Kenpachi")
		src.strength=src.Mstrength*1.7
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] has released their massive reiatsu reserves!", "OutputPane.battleoutput")
		src.overlays-='eyepatch.dmi'
		var/obj/kenpachi/AuraBottomMiddle/K = new()
		src.underlays+=K
		del(K)
	if(src.name=="Kuchiki, Byakuya")
		src.dir=SOUTH
		src.Frozen=1
		src.goingbankai=1
		src.overlays+='Zanpaktou.dmi'
		sleep(10)
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] says: Senbonzakura, Senkei.", "OutputPane.battleoutput")
		if(src.woken)
			src.overlays+='senkeiover.dmi'
			src.icon_state="Sword Stance"
		src.Frozen=0
		src.goingbankai=0
	else if(src.race_identity!="Past")
		view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] has unleashed Bankai!", "OutputPane.battleoutput")
		src.overlays+=/obj/fullRR
mob/proc/spiritattack(mob/M)
	M.Frozen=1
	src.Frozen=1
	flick("spiritattack",src)
	spawn(6)
		if(src) src.Frozen=0
		if(M) M.Frozen=0
	var/list/dirlist=list(NORTH,WEST,EAST,SOUTH)
	if(dirlist.Find(src.dir)) dirlist-=src.dir
	while(length(dirlist))
		if(!(length(dirlist)))break
		var
			obj/fakespirit/A=new()
			B=pick(dirlist)
		dirlist-=B
		A.dir=B
		A.loc=locate(M.x+(B==WEST?1:B==EAST?-1:0),M.y+(B==NORTH?-1:B==SOUTH?1:0),M.z)
		flick("spiritattack",A)
		sleep(0)
mob/proc/spiritwarp()
	walk(0,src)
	src.attacker=null
	var/msg=pick("Death","Fear","Anger","Pain")
	view(src)<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>.. [msg]..","OutputPane.battleoutput")
	switch(rand(1,3))
		if(1) src.loc=locate(rand(30,173),rand(24,188),1)
		if(2) src.loc=locate(rand(2,156),rand(75,187),2)
		if(3) src.loc=locate(rand(43,155),rand(3,198),3)
	walk_rand(src,10)
mob/proc/NPCAShikai()
	if(src.race_identity=="Past")return
	src.strength=src.Mstrength*1.4
	src.stam+=round(src.Mstam/3)
	src.inshikai=1
	view(src)<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[src] has unleashed their resureccion!", "OutputPane.battleoutput")
	src.overlays+=/obj/fullRR
mob/proc/clotheson()
	if(src.identity=="ukitake")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='captainsuit.dmi'
		var/icon/I = new('hair ukitake.dmi')
		I.icon+=rgb(120,120,150)
		src.overlays+=I
		del(I)
	if(src.identity=="toushirou")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='captainsuit.dmi'
		var/icon/I = new('hair toushirou.dmi')
		I.icon+=rgb(120,120,150)
		src.overlays+=I
		del(I)
	if(src.identity=="kira")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='armband.dmi'
		var/icon/I = new('hair kira.dmi')
		I.icon+=rgb(130,130,0)
		src.overlays+=I
		del(I)
	if(src.identity=="ichigo")
		src.icon='Shinigami Base.dmi'
		var/icon/I = new('hair ichigo.dmi')
		I.icon+=rgb(150,70,0)
		src.overlays+=I
		src.overlays+='ichigobankai.dmi'
		src.overlays+='ichigomask.dmi'
		src.overlays+='tensa.dmi'
		del(I)
	if(src.identity=="hinamori")
		src.icon='ShinigamiFem Tan.dmi'
		src.overlays+='shinigamisuitfem.dmi'
		src.overlays+='armband.dmi'
		src.overlays+='hair hinamori.dmi'
	if(src.identity=="byakuya")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='captainsuit.dmi'
		src.overlays+='hair byakuya.dmi'
		var/icon/I = new('NinjaScarfBlack.dmi')
		I.icon+=rgb(120,120,120)
		src.overlays+=I
		del(I)
	if(src.identity=="kenpachi")
		src.icon='Shinigami Base.dmi'
		src.overlays+='eyepatch.dmi'
		src.overlays+='hair kenpachi.dmi'
		src.overlays+='shinigamisuit1.dmi'
		src.overlays+='captainsuit3.dmi'
	if(src.identity=="gin")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='captainsuit.dmi'
		var/icon/I = new('hair gin.dmi')
		I.icon+=rgb(160,160,160)
		src.overlays+=I
		del(I)
	if(src.identity=="ikkaku")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='armband.dmi'
	if(src.identity=="renji")
		src.icon='Shinigami Base.dmi'
		src.overlays+='shinigamisuit.dmi'
		src.overlays+='armband.dmi'
		var/icon/I = new('hair renji.dmi')
		I.icon+=rgb(120,0,0)
		src.overlays+=I
		del(I)
	if(src.identity=="rukia")
		src.icon='ShinigamiFem Tan.dmi'
		src.overlays+='shinigamisuitfem.dmi'
		src.overlays+='hair rukia.dmi'
	if(src.arrancarnpc&&!src.wanderingsoul)
		switch(rand(1,6))
			if(1) src.icon='Shinigami Base.dmi'
			if(2) src.icon='Shinigami Base Tan.dmi'
			if(3) src.icon='Shinigami Base Black.dmi'
			if(4) src.icon='ShinigamiFem Base.dmi'
			if(5) src.icon='ShinigamiFem Tan.dmi'
			if(6) src.icon='ShinigamiFem Black.dmi'
		if(src.icon=='Shinigami Base.dmi'||src.icon=='Shinigami Base Tan.dmi'||src.icon=='Shinigami Base Black.dmi')
			switch(rand(1,45))
				if(1) src.overlays+='npcattire/afro1.dmi'
				if(2) src.overlays+='npcattire/afro2.dmi'
				if(3) src.overlays+='npcattire/afro3.dmi'
				if(4) src.overlays+='npcattire/afro4.dmi'
				if(5) src.overlays+='npcattire/afro5.dmi'
				if(6) src.overlays+='npcattire/gin1.dmi'
				if(7) src.overlays+='npcattire/gin2.dmi'
				if(8) src.overlays+='npcattire/gin3.dmi'
				if(9) src.overlays+='npcattire/gin4.dmi'
				if(10) src.overlays+='npcattire/gin5.dmi'
				if(11) src.overlays+='npcattire/ichigo1.dmi'
				if(12) src.overlays+='npcattire/ichigo2.dmi'
				if(13) src.overlays+='npcattire/ichigo3.dmi'
				if(14) src.overlays+='npcattire/ichigo4.dmi'
				if(15) src.overlays+='npcattire/ichigo5.dmi'
				if(16) src.overlays+='npcattire/kenpachi1.dmi'
				if(17) src.overlays+='npcattire/kenpachi2.dmi'
				if(18) src.overlays+='npcattire/kenpachi3.dmi'
				if(19) src.overlays+='npcattire/kenpachi4.dmi'
				if(20) src.overlays+='npcattire/kenpachi5.dmi'
				if(21) src.overlays+='npcattire/kira1.dmi'
				if(22) src.overlays+='npcattire/kira2.dmi'
				if(23) src.overlays+='npcattire/kira3.dmi'
				if(24) src.overlays+='npcattire/kira4.dmi'
				if(25) src.overlays+='npcattire/kira5.dmi'
				if(26) src.overlays+='npcattire/renji1.dmi'
				if(27) src.overlays+='npcattire/renji2.dmi'
				if(28) src.overlays+='npcattire/renji3.dmi'
				if(29) src.overlays+='npcattire/renji4.dmi'
				if(30) src.overlays+='npcattire/renji5.dmi'
				if(31) src.overlays+='npcattire/sado1.dmi'
				if(32) src.overlays+='npcattire/sado2.dmi'
				if(33) src.overlays+='npcattire/sado3.dmi'
				if(34) src.overlays+='npcattire/sado4.dmi'
				if(35) src.overlays+='npcattire/sado5.dmi'
				if(36) src.overlays+='npcattire/toushirou1.dmi'
				if(37) src.overlays+='npcattire/toushirou2.dmi'
				if(38) src.overlays+='npcattire/toushirou3.dmi'
				if(39) src.overlays+='npcattire/toushirou4.dmi'
				if(40) src.overlays+='npcattire/toushirou5.dmi'
				if(41) src.overlays+='npcattire/ukitake1.dmi'
				if(42) src.overlays+='npcattire/ukitake2.dmi'
				if(43) src.overlays+='npcattire/ukitake3.dmi'
				if(44) src.overlays+='npcattire/ukitake4.dmi'
				if(45) src.overlays+='npcattire/ukitake5.dmi'
			switch(rand(1,2))
				if(1) src.overlays+='espadasuit.dmi'
				if(2) src.overlays+='espadasuit2.dmi'
		if(src.icon=='ShinigamiFem Base.dmi'||src.icon=='ShinigamiFem Tan.dmi'||src.icon=='ShinigamiFem Black.dmi')
			switch(rand(1,35))
				if(1) src.overlays+='npcattire/gin1.dmi'
				if(2) src.overlays+='npcattire/gin2.dmi'
				if(3) src.overlays+='npcattire/gin3.dmi'
				if(4) src.overlays+='npcattire/gin4.dmi'
				if(5) src.overlays+='npcattire/gin5.dmi'
				if(6) src.overlays+='npcattire/kira1.dmi'
				if(7) src.overlays+='npcattire/kira2.dmi'
				if(8) src.overlays+='npcattire/kira3.dmi'
				if(9) src.overlays+='npcattire/kira4.dmi'
				if(10) src.overlays+='npcattire/kira5.dmi'
				if(11) src.overlays+='npcattire/ukitake1.dmi'
				if(12) src.overlays+='npcattire/ukitake2.dmi'
				if(13) src.overlays+='npcattire/ukitake3.dmi'
				if(14) src.overlays+='npcattire/ukitake4.dmi'
				if(15) src.overlays+='npcattire/ukitake5.dmi'
				if(16) src.overlays+='npcattire/hair1.dmi'
				if(17) src.overlays+='npcattire/hair2.dmi'
				if(18) src.overlays+='npcattire/hair3.dmi'
				if(19) src.overlays+='npcattire/hair4.dmi'
				if(20) src.overlays+='npcattire/hair5.dmi'
				if(21) src.overlays+='npcattire/rukia1.dmi'
				if(22) src.overlays+='npcattire/rukia2.dmi'
				if(23) src.overlays+='npcattire/rukia3.dmi'
				if(24) src.overlays+='npcattire/rukia4.dmi'
				if(25) src.overlays+='npcattire/rukia5.dmi'
				if(26) src.overlays+='npcattire/hinamori1.dmi'
				if(27) src.overlays+='npcattire/hinamori2.dmi'
				if(28) src.overlays+='npcattire/hinamori3.dmi'
				if(29) src.overlays+='npcattire/hinamori4.dmi'
				if(30) src.overlays+='npcattire/hinamori5.dmi'
				if(31) src.overlays+='npcattire/lisa1.dmi'
				if(32) src.overlays+='npcattire/lisa2.dmi'
				if(33) src.overlays+='npcattire/lisa3.dmi'
				if(34) src.overlays+='npcattire/lisa4.dmi'
				if(35) src.overlays+='npcattire/lisa5.dmi'
			src.overlays+='espadafem1.dmi'
		switch(rand(1,7)) if(1) src.overlays+='Shades.dmi'
		switch(rand(1,17))
			if(1)
				var/obj/Ulquiorra/U=new()
				src.overlays+=U
				src.maskarran=1
				del(U)
			if(2)
				var/obj/Arrancar2/U=new()
				src.overlays+=U
				src.maskarran=2
				del(U)
			if(3)
				var/obj/Arrancar3/U=new()
				src.overlays+=U
				src.maskarran=3
				del(U)
			if(4)
				var/obj/Arrancar4/U=new()
				src.overlays+=U
				src.maskarran=4
				del(U)
			if(5)
				var/obj/Arrancar5/U=new()
				src.overlays+=U
				src.maskarran=5
				del(U)
			if(6)
				var/obj/Arrancar6/U=new()
				src.overlays+=U
				src.maskarran=6
				del(U)
			if(7)
				var/obj/Arrancar7/U=new()
				src.overlays+=U
				src.maskarran=7
				del(U)
			if(8)
				var/obj/Arrancar8/U=new()
				src.overlays+=U
				src.maskarran=8
				del(U)
			if(9)
				var/obj/Arrancar9/U=new()
				src.overlays+=U
				src.maskarran=9
				del(U)
			if(10)
				var/obj/Arrancar10/U=new()
				src.overlays+=U
				src.maskarran=10
				del(U)
			if(11)
				var/obj/Arrancar11/U=new()
				src.overlays+=U
				src.maskarran=11
				del(U)
			if(12)
				var/obj/Arrancar12/U=new()
				src.overlays+=U
				src.maskarran=12
				del(U)
			if(13)
				var/obj/Arrancar13/U=new()
				src.overlays+=U
				src.maskarran=13
				del(U)
			if(14)
				var/obj/Arrancar14/U=new()
				src.overlays+=U
				src.maskarran=14
				del(U)
			if(15)
				var/obj/Arrancar15/U=new()
				src.overlays+=U
				src.maskarran=15
				del(U)
			if(16)
				var/obj/Arrancar16/U=new()
				src.overlays+=U
				src.maskarran=16
				del(U)
			if(17)
				var/obj/Arrancar17/U=new()
				src.overlays+=U
				src.maskarran=17
				del(U)
			if(18)
				var/obj/Arrancar18/U=new()
				src.overlays+=U
				src.maskarran=18
				del(U)
	if(src.wanderingsoul)
		switch(rand(1,2))
			if(1) src.icon='soulbasemale.dmi'
			if(2) src.icon='soulbasefemale.dmi'
		switch(rand(1,12))
			if(1) src.overlays+='npcattire/soulafro.dmi'
			if(2) src.overlays+='npcattire/soulgin.dmi'
			if(3) src.overlays+='npcattire/soulhinamori.dmi'
			if(4) src.overlays+='npcattire/soulichigo.dmi'
			if(5) src.overlays+='npcattire/soulzaraki.dmi'
			if(6) src.overlays+='npcattire/soulkira.dmi'
			if(7) src.overlays+='npcattire/soullisa.dmi'
			if(8) src.overlays+='npcattire/soulrenji.dmi'
			if(9) src.overlays+='npcattire/soulrukia.dmi'
			if(10) src.overlays+='npcattire/soulsado.dmi'
			if(11) src.overlays+='npcattire/soulhitsu.dmi'
			if(12) src.overlays+='npcattire/soulukitake.dmi'
		if(prob(75)) src.overlays+='npcattire/soulshirt.dmi'
		if(prob(75)) src.overlays+='npcattire/soulshoes.dmi'
		if(prob(75)) src.overlays+='npcattire/soulpants.dmi'
		src.overlays+='soulchain.dmi'
	if(src.rukongai&&!src.wanderingsoul)
		switch(rand(1,10))
			if(1) src.overlays+='npcattire/mshirt1.dmi'
			if(2) src.overlays+='npcattire/mshirt2.dmi'
			if(3) src.overlays+='npcattire/mshirt3.dmi'
			if(4) src.overlays+='npcattire/mshirt4.dmi'
			if(5) src.overlays+='npcattire/mshirt5.dmi'
			if(6) src.overlays+='npcattire/mshirt6.dmi'
			if(7) src.overlays+='npcattire/mshirt7.dmi'
			if(8) src.overlays+='npcattire/mshirt8.dmi'
			if(9) src.overlays+='npcattire/mshirt9.dmi'
			if(10) src.overlays+='npcattire/mshirt10.dmi'
		switch(rand(1,10))
			if(1) src.overlays+='npcattire/pants1.dmi'
			if(2) src.overlays+='npcattire/pants2.dmi'
			if(3) src.overlays+='npcattire/pants3.dmi'
			if(4) src.overlays+='npcattire/pants4.dmi'
			if(5) src.overlays+='npcattire/pants5.dmi'
			if(6) src.overlays+='npcattire/pants6.dmi'
			if(7) src.overlays+='npcattire/pants7.dmi'
			if(8) src.overlays+='npcattire/pants8.dmi'
			if(9) src.overlays+='npcattire/pants9.dmi'
			if(10) src.overlays+='npcattire/pants10.dmi'
		switch(rand(1,10))
			if(1) src.overlays+='npcattire/shoes1.dmi'
			if(2) src.overlays+='npcattire/shoes2.dmi'
			if(3) src.overlays+='npcattire/shoes3.dmi'
			if(4) src.overlays+='npcattire/shoes4.dmi'
			if(5) src.overlays+='npcattire/shoes5.dmi'
			if(6) src.overlays+='npcattire/shoes6.dmi'
			if(7) src.overlays+='npcattire/shoes7.dmi'
			if(8) src.overlays+='npcattire/shoes8.dmi'
			if(9) src.overlays+='npcattire/shoes9.dmi'
			if(10) src.overlays+='npcattire/shoes10.dmi'
		switch(rand(1,45))
			if(1) src.overlays+='npcattire/afro1.dmi'
			if(2) src.overlays+='npcattire/afro2.dmi'
			if(3) src.overlays+='npcattire/afro3.dmi'
			if(4) src.overlays+='npcattire/afro4.dmi'
			if(5) src.overlays+='npcattire/afro5.dmi'
			if(6) src.overlays+='npcattire/gin1.dmi'
			if(7) src.overlays+='npcattire/gin2.dmi'
			if(8) src.overlays+='npcattire/gin3.dmi'
			if(9) src.overlays+='npcattire/gin4.dmi'
			if(10) src.overlays+='npcattire/gin5.dmi'
			if(11) src.overlays+='npcattire/ichigo1.dmi'
			if(12) src.overlays+='npcattire/ichigo2.dmi'
			if(13) src.overlays+='npcattire/ichigo3.dmi'
			if(14) src.overlays+='npcattire/ichigo4.dmi'
			if(15) src.overlays+='npcattire/ichigo5.dmi'
			if(16) src.overlays+='npcattire/kenpachi1.dmi'
			if(17) src.overlays+='npcattire/kenpachi2.dmi'
			if(18) src.overlays+='npcattire/kenpachi3.dmi'
			if(19) src.overlays+='npcattire/kenpachi4.dmi'
			if(20) src.overlays+='npcattire/kenpachi5.dmi'
			if(21) src.overlays+='npcattire/kira1.dmi'
			if(22) src.overlays+='npcattire/kira2.dmi'
			if(23) src.overlays+='npcattire/kira3.dmi'
			if(24) src.overlays+='npcattire/kira4.dmi'
			if(25) src.overlays+='npcattire/kira5.dmi'
			if(26) src.overlays+='npcattire/renji1.dmi'
			if(27) src.overlays+='npcattire/renji2.dmi'
			if(28) src.overlays+='npcattire/renji3.dmi'
			if(29) src.overlays+='npcattire/renji4.dmi'
			if(30) src.overlays+='npcattire/renji5.dmi'
			if(31) src.overlays+='npcattire/sado1.dmi'
			if(32) src.overlays+='npcattire/sado2.dmi'
			if(33) src.overlays+='npcattire/sado3.dmi'
			if(34) src.overlays+='npcattire/sado4.dmi'
			if(35) src.overlays+='npcattire/sado5.dmi'
			if(36) src.overlays+='npcattire/toushirou1.dmi'
			if(37) src.overlays+='npcattire/toushirou2.dmi'
			if(38) src.overlays+='npcattire/toushirou3.dmi'
			if(39) src.overlays+='npcattire/toushirou4.dmi'
			if(40) src.overlays+='npcattire/toushirou5.dmi'
			if(41) src.overlays+='npcattire/ukitake1.dmi'
			if(42) src.overlays+='npcattire/ukitake2.dmi'
			if(43) src.overlays+='npcattire/ukitake3.dmi'
			if(44) src.overlays+='npcattire/ukitake4.dmi'
			if(45) src.overlays+='npcattire/ukitake5.dmi'
		switch(rand(1,3))
			if(1) src.icon='Shinigami Base.dmi'
			if(2) src.icon='Shinigami Base Tan.dmi'
			if(3) src.icon='Shinigami Base Black.dmi'
	if(src.shinigaminpc&&src.race_identity!="Past"&&!src.wanderingsoul)
		switch(rand(1,6))
			if(1) src.icon='Shinigami Base.dmi'
			if(2) src.icon='Shinigami Base Tan.dmi'
			if(3) src.icon='Shinigami Base Black.dmi'
			if(4) src.icon='ShinigamiFem Base.dmi'
			if(5) src.icon='ShinigamiFem Tan.dmi'
			if(6) src.icon='ShinigamiFem Black.dmi'
		if(src.icon=='Shinigami Base.dmi'||src.icon=='Shinigami Base Tan.dmi'||src.icon=='Shinigami Base Black.dmi') switch(rand(1,3))
			if(1) src.overlays+='shinigamisuit.dmi'
			if(2) src.overlays+='shinigamisuit.dmi'
			if(3) src.overlays+='shinigamisuit1.dmi'
		if(src.icon=='ShinigamiFem Base.dmi'||src.icon=='ShinigamiFem Tan.dmi'||src.icon=='ShinigamiFem Black.dmi')
			switch(rand(1,35))
				if(1) src.overlays+='npcattire/gin1.dmi'
				if(2) src.overlays+='npcattire/gin2.dmi'
				if(3) src.overlays+='npcattire/gin3.dmi'
				if(4) src.overlays+='npcattire/gin4.dmi'
				if(5) src.overlays+='npcattire/gin5.dmi'
				if(6) src.overlays+='npcattire/kira1.dmi'
				if(7) src.overlays+='npcattire/kira2.dmi'
				if(8) src.overlays+='npcattire/kira3.dmi'
				if(9) src.overlays+='npcattire/kira4.dmi'
				if(10) src.overlays+='npcattire/kira5.dmi'
				if(11) src.overlays+='npcattire/ukitake1.dmi'
				if(12) src.overlays+='npcattire/ukitake2.dmi'
				if(13) src.overlays+='npcattire/ukitake3.dmi'
				if(14) src.overlays+='npcattire/ukitake4.dmi'
				if(15) src.overlays+='npcattire/ukitake5.dmi'
				if(16) src.overlays+='npcattire/hair1.dmi'
				if(17) src.overlays+='npcattire/hair2.dmi'
				if(18) src.overlays+='npcattire/hair3.dmi'
				if(19) src.overlays+='npcattire/hair4.dmi'
				if(20) src.overlays+='npcattire/hair5.dmi'
				if(21) src.overlays+='npcattire/rukia1.dmi'
				if(22) src.overlays+='npcattire/rukia2.dmi'
				if(23) src.overlays+='npcattire/rukia3.dmi'
				if(24) src.overlays+='npcattire/rukia4.dmi'
				if(25) src.overlays+='npcattire/rukia5.dmi'
				if(26) src.overlays+='npcattire/hinamori1.dmi'
				if(27) src.overlays+='npcattire/hinamori2.dmi'
				if(28) src.overlays+='npcattire/hinamori3.dmi'
				if(29) src.overlays+='npcattire/hinamori4.dmi'
				if(30) src.overlays+='npcattire/hinamori5.dmi'
				if(31) src.overlays+='npcattire/lisa1.dmi'
				if(32) src.overlays+='npcattire/lisa2.dmi'
				if(33) src.overlays+='npcattire/lisa3.dmi'
				if(34) src.overlays+='npcattire/lisa4.dmi'
				if(35) src.overlays+='npcattire/lisa5.dmi'
			switch(rand(1,2))
				if(1) src.overlays+='shinigamisuitfem.dmi'
				if(2) src.overlays+='shinigamisuitfem2.dmi'
		if(src.icon=='Shinigami Base.dmi'||src.icon=='Shinigami Base Tan.dmi'||src.icon=='Shinigami Base Black.dmi')
			switch(rand(1,45))
				if(1) src.overlays+='npcattire/afro1.dmi'
				if(2) src.overlays+='npcattire/afro2.dmi'
				if(3) src.overlays+='npcattire/afro3.dmi'
				if(4) src.overlays+='npcattire/afro4.dmi'
				if(5) src.overlays+='npcattire/afro5.dmi'
				if(6) src.overlays+='npcattire/gin1.dmi'
				if(7) src.overlays+='npcattire/gin2.dmi'
				if(8) src.overlays+='npcattire/gin3.dmi'
				if(9) src.overlays+='npcattire/gin4.dmi'
				if(10) src.overlays+='npcattire/gin5.dmi'
				if(11) src.overlays+='npcattire/ichigo1.dmi'
				if(12) src.overlays+='npcattire/ichigo2.dmi'
				if(13) src.overlays+='npcattire/ichigo3.dmi'
				if(14) src.overlays+='npcattire/ichigo4.dmi'
				if(15) src.overlays+='npcattire/ichigo5.dmi'
				if(16) src.overlays+='npcattire/kenpachi1.dmi'
				if(17) src.overlays+='npcattire/kenpachi2.dmi'
				if(18) src.overlays+='npcattire/kenpachi3.dmi'
				if(19) src.overlays+='npcattire/kenpachi4.dmi'
				if(20) src.overlays+='npcattire/kenpachi5.dmi'
				if(21) src.overlays+='npcattire/kira1.dmi'
				if(22) src.overlays+='npcattire/kira2.dmi'
				if(23) src.overlays+='npcattire/kira3.dmi'
				if(24) src.overlays+='npcattire/kira4.dmi'
				if(25) src.overlays+='npcattire/kira5.dmi'
				if(26) src.overlays+='npcattire/renji1.dmi'
				if(27) src.overlays+='npcattire/renji2.dmi'
				if(28) src.overlays+='npcattire/renji3.dmi'
				if(29) src.overlays+='npcattire/renji4.dmi'
				if(30) src.overlays+='npcattire/renji5.dmi'
				if(31) src.overlays+='npcattire/sado1.dmi'
				if(32) src.overlays+='npcattire/sado2.dmi'
				if(33) src.overlays+='npcattire/sado3.dmi'
				if(34) src.overlays+='npcattire/sado4.dmi'
				if(35) src.overlays+='npcattire/sado5.dmi'
				if(36) src.overlays+='npcattire/toushirou1.dmi'
				if(37) src.overlays+='npcattire/toushirou2.dmi'
				if(38) src.overlays+='npcattire/toushirou3.dmi'
				if(39) src.overlays+='npcattire/toushirou4.dmi'
				if(40) src.overlays+='npcattire/toushirou5.dmi'
				if(41) src.overlays+='npcattire/ukitake1.dmi'
				if(42) src.overlays+='npcattire/ukitake2.dmi'
				if(43) src.overlays+='npcattire/ukitake3.dmi'
				if(44) src.overlays+='npcattire/ukitake4.dmi'
				if(45) src.overlays+='npcattire/ukitake5.dmi'
		if(src.hougyokuguard&&(src.shinigami2npc||src.captainnpc))
			if(src.shinigami2npc) src.overlays+='armband.dmi'
			switch(rand(1,3))
				if(1) src.overlays+='Shades.dmi'
		if(src.captainnpc)
			switch(rand(1,4))
				if(1) src.overlays+='CaptainSuit Sleeved.dmi'
				if(2) src.overlays+='captainsuit.dmi'
				if(3) src.overlays+='captainsuit2.dmi'
				if(4) src.overlays+='captainsuit3.dmi'
		if(src.name=="Rogue Shinigami"||src.name=="|Guard| Rogue Shinigami") src.overlays+='Cape.dmi'
	if(src.hollow==1)
		if(istype(src,/mob/enemies/WHollow/SmallBatHollow/)) switch(rand(1,6))
			if(1) src.icon='bathollow1.dmi'
			if(2) src.icon='bathollow2.dmi'
			if(3) src.icon='bathollow3.dmi'
			if(4) src.icon='bathollow4.dmi'
			if(5) src.icon='bathollow5.dmi'
			if(6) src.icon='bathollow6.dmi'
		if(istype(src,/mob/enemies/WHollow/SmallFishboneHollow/)) switch(rand(1,4))
			if(1) src.icon='smallhollow-gray.dmi'
			if(2) src.icon='smallhollow-blue.dmi'
			if(3) src.icon='smallhollow-green.dmi'
			if(4) src.icon='smallhollow-red.dmi'
	if(src.hollow==2)
		if(istype(src,/mob/enemies/MEHollow/MediumOctoHollow/)) switch(rand(1,2))
			if(1) icon='octohollow2.dmi'
			if(2) icon='octohollow3.dmi'
		if(istype(src,/mob/enemies/MEHollow/MediumFishboneHollow/)) switch(rand(1,4))
			if(1)
				icon='hollowbottom.dmi'
				src.overlays+=/obj/hollowtop1
			if(2)
				icon='medhollowbottom.dmi'
				src.overlays+=/obj/hollowtop2
			if(3)
				icon='stronghollowbottom.dmi'
				src.overlays+=/obj/hollowtop3
			if(4)
				icon='superhollowbottom.dmi'
				src.overlays+=/obj/hollowtop4
	if(src.hollow==3)
		if(istype(src,/mob/enemies/SHollow/StrongFishboneHollow/)) switch(rand(1,4))
			if(1)
				src.icon='bighollow5.dmi'
				src.pixel_x=-16
			if(2)
				src.icon='bighollow3.dmi'
				src.pixel_x=-16
			if(3)
				src.icon='bighollow4.dmi'
				src.pixel_x=-16
			if(4)
				src.icon='bighollow2.dmi'
				src.pixel_x=-16
		if(istype(src,/mob/enemies/SHollow/StrongOctoHollow/))
			src.icon='octobig.dmi'
			src.pixel_x=-48
	if(src.hollow==4)
		src.icon='fullmenos.dmi'
		src.layer=MOB_LAYER-1
		src.pixel_x=-80
		src.pixel_y=-192
client
	North()
		if(src.mob.knockedout) return 0
		if(src.mob.bloodmistU&&src.mob.ISsado) return 0
		if(src.mob.insadochallenge) return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,NORTH)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.bankaiout)
			for(var/obj/Bankai/RenjiHEAD/S in range(7,src))
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==SOUTH) return 0
						S.allowed=1
						var/obj/Bankai/RenjiTrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==WEST) T.icon_state="southwest"
						if(S.dir==EAST) T.icon_state="southeast"
						T.dir = S.dir
						step(S,NORTH)
						for(var/obj/Bankai/RenjiTrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(3)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/L in world) if(L.owner==src.mob) del(L)
						src.mob.bankaiout=0
						src.mob.doingrenjib=1
						src.mob.client.eye=src.mob
						src.mob.momentum=0
						spawn(200) src.mob.doingrenjib=0
			return 0
		if(src.mob.yoout)
			for(var/obj/Bankai/yoyo/S in world)
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==SOUTH) return 0
						S.allowed=1
						var/obj/Bankai/yotrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==WEST) T.icon_state="southwest"
						if(S.dir==EAST) T.icon_state="southeast"
						T.dir = S.dir
						step(S,NORTH)
						for(var/obj/Bankai/yotrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(2)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/yoyo/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/yotrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.yoout=0
						src.mob.client.eye=src.mob
						src.mob.doingyoyo=1
						src.mob.momentum=0
						spawn(200) src.mob.doingyoyo=0
			return 0
		if(src.mob.bloodmistU&&!src.mob.ISinoue)
			src.mob.dir=NORTH
			for(var/obj/shikai/urahara/K in src.mob.loc) K.dir=src.mob.dir
			return 0
		if(src.mob.bloodmistU&&src.mob.ISinoue&&src.mob.kesshunM>=100)src.mob.dir=NORTH
		if(src.mob.hyouOUT==2)
			for(var/obj/shikai/HyourinmaruHead/S in world)
				if(S.owner==src.mob&&!S.allowed)
					var/obj/shikai/HyourinmaruTrail2/T = new()
					var/mob/O = S.owner
					T.owner=O
					if(S.dir==WEST)
						T.loc=S.loc
						T.icon_state="southwest"
					if(S.dir==EAST)
						T.loc=S.loc
						T.icon_state="southeast"
					var/Delay=src.mob.Move_Delay
					walk(S,NORTH,Delay)
					for(var/obj/shikai/HyourinmaruTrail/T1 in S.loc) del(T1)
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,NORTH)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,NORTH),src.mob.dir)
		else ..()
	South()
		if(src.mob.knockedout) return 0
		if(src.mob.bloodmistU&&src.mob.ISsado) return 0
		if(src.mob.insadochallenge) return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,SOUTH)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.yoout)
			for(var/obj/Bankai/yoyo/S in world)
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==NORTH) return 0
						S.allowed=1
						var/obj/Bankai/yotrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==WEST) T.icon_state="northwest"
						if(S.dir==EAST) T.icon_state="northeast"
						T.dir = S.dir
						step(S,SOUTH)
						for(var/obj/Bankai/yotrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(2)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/yoyo/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/yotrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.yoout=0
						src.mob.client.eye=src.mob
						src.mob.doingyoyo=1
						src.mob.momentum=0
						spawn(200) src.mob.doingyoyo=0
			return 0
		if(src.mob.bankaiout)
			for(var/obj/Bankai/RenjiHEAD/S in range(7,src))
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==NORTH) return 0
						S.allowed=1
						var/obj/Bankai/RenjiTrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==WEST) T.icon_state="northwest"
						if(S.dir==EAST) T.icon_state="northeast"
						T.dir = S.dir
						step(S,SOUTH)
						for(var/obj/Bankai/RenjiTrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(3)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/RenjiHEAD/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/RenjiTrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.bankaiout=0
						src.mob.doingrenjib=1
						src.mob.client.eye=src.mob
						src.mob.momentum=0
						spawn(200) src.mob.doingrenjib=0
			return 0
		if(src.mob.bloodmistU&&!src.mob.ISinoue)
			src.mob.dir=SOUTH
			for(var/obj/shikai/urahara/K in src.mob.loc) K.dir=src.mob.dir
			return 0
		if(src.mob.bloodmistU&&src.mob.ISinoue&&src.mob.kesshunM>=100) src.mob.dir=SOUTH
		if(src.mob.hyouOUT==2)
			for(var/obj/shikai/HyourinmaruHead/S in world)
				if(S.owner==src.mob&&!S.allowed)
					var/obj/shikai/HyourinmaruTrail2/T = new()
					var/mob/O = S.owner
					T.owner=O
					if(S.dir==WEST)
						T.loc=S.loc
						T.icon_state="northwest"
					if(S.dir==EAST)
						T.loc=S.loc
						T.icon_state="northeast"
					var/Delay=src.mob.Move_Delay
					walk(S,SOUTH,Delay)
					for(var/obj/shikai/HyourinmaruTrail/T1 in S.loc) del(T1)
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,SOUTH)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,SOUTH),src.mob.dir)
		else ..()
	West()
		if(src.mob.knockedout) return 0
		if(src.mob.bloodmistU&&src.mob.ISsado) return 0
		if(src.mob.insadochallenge)
			src.mob.Move(get_step(src.mob,WEST),src.mob.dir)
			src.mob.dir=NORTH
			return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,WEST)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.yoout)
			for(var/obj/Bankai/yoyo/S in world)
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==EAST) return 0
						S.allowed=1
						var/obj/Bankai/yotrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==NORTH) T.icon_state="northeast"
						if(S.dir==SOUTH) T.icon_state="southeast"
						T.dir = S.dir
						step(S,WEST)
						for(var/obj/Bankai/yotrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(2)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/yoyo/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/yotrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.yoout=0
						src.mob.client.eye=src.mob
						src.mob.doingyoyo=1
						src.mob.momentum=0
						spawn(200) src.mob.doingyoyo=0
			return 0
		if(src.mob.bankaiout)
			for(var/obj/Bankai/RenjiHEAD/S in range(7,src))
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==EAST) return 0
						S.allowed=1
						var/obj/Bankai/RenjiTrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==NORTH) T.icon_state="northeast"
						if(S.dir==SOUTH) T.icon_state="southeast"
						T.dir = S.dir
						step(S,WEST)
						for(var/obj/Bankai/RenjiTrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(3)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/RenjiHEAD/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/RenjiTrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.bankaiout=0
						src.mob.doingrenjib=1
						src.mob.client.eye=src.mob
						src.mob.momentum=0
						spawn(200) src.mob.doingrenjib=0
			return 0
		if(src.mob.bloodmistU&&!src.mob.ISinoue)
			src.mob.dir=WEST
			for(var/obj/shikai/urahara/K in src.mob.loc) K.dir=src.mob.dir
			return 0
		if(src.mob.bloodmistU&&src.mob.ISinoue&&src.mob.kesshunM>=100)
			src.mob.dir=WEST
		if(src.mob.hyouOUT==2)
			for(var/obj/shikai/HyourinmaruHead/S in world)
				if(S.owner==src.mob&&!S.allowed)
					var/obj/shikai/HyourinmaruTrail2/T = new()
					var/mob/O = S.owner
					T.owner=O
					if(S.dir==NORTH)
						T.loc=S.loc
						T.icon_state="northeast"
					if(S.dir==SOUTH)
						T.loc=S.loc
						T.icon_state="southeast"
					var/Delay=src.mob.Move_Delay
					walk(S,WEST,Delay)
					for(var/obj/shikai/HyourinmaruTrail/T1 in S.loc) del(T1)
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,WEST)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,WEST),src.mob.dir)
		else ..()
	East()
		if(src.mob.knockedout) return 0
		if(src.mob.bloodmistU&&src.mob.ISsado) return 0
		if(src.mob.insadochallenge)
			src.mob.Move(get_step(src.mob,EAST),src.mob.dir)
			src.mob.dir=NORTH
			return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,EAST)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.yoout)
			for(var/obj/Bankai/yoyo/S in world)
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==WEST) return 0
						S.allowed=1
						var/obj/Bankai/yotrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==NORTH) T.icon_state="northwest"
						if(S.dir==SOUTH) T.icon_state="southwest"
						T.dir = S.dir
						step(S,EAST)
						for(var/obj/Bankai/yotrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(2)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/yoyo/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/yotrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.yoout=0
						src.mob.client.eye=src.mob
						src.mob.doingyoyo=1
						src.mob.momentum=0
						spawn(200) src.mob.doingyoyo=0
			return 0
		if(src.mob.bankaiout)
			for(var/obj/Bankai/RenjiHEAD/S in range(7,src))
				if(S.owner==src.mob&&!S.allowed)
					if(src.mob in range(S,7))
						if(S.dir==WEST) return 0
						S.allowed=1
						var/obj/Bankai/RenjiTrail/T = new(S.loc)
						var/mob/O = S.owner
						T.owner=O
						if(S.dir==NORTH) T.icon_state="northwest"
						if(S.dir==SOUTH) T.icon_state="southwest"
						T.dir = S.dir
						step(S,EAST)
						for(var/obj/Bankai/RenjiTrail/L in S.loc) if(L&&L.owner==S.owner) del(L)
						sleep(3)
						if(S) S.allowed=0
					else
						for(var/obj/Bankai/RenjiHEAD/RH in world)if(RH.owner==src.mob)del(RH)
						for(var/obj/Bankai/RenjiTrail/L in world) if(L.owner==src.mob) del(L)
						src.mob.bankaiout=0
						src.mob.doingrenjib=1
						src.mob.client.eye=src.mob
						src.mob.momentum=0
						spawn(200) src.mob.doingrenjib=0
			return 0
		if(src.mob.bloodmistU&&!src.mob.ISinoue)
			src.mob.dir=EAST
			for(var/obj/shikai/urahara/K in src.mob.loc) K.dir=src.mob.dir
			return 0
		if(src.mob.bloodmistU&&src.mob.ISinoue&&src.mob.kesshunM>=100)src.mob.dir=EAST
		if(src.mob.hyouOUT==2)
			for(var/obj/shikai/HyourinmaruHead/S in world)
				if(S.owner==src.mob&&!S.allowed)
					var/obj/shikai/HyourinmaruTrail2/T = new()
					var/mob/O = S.owner
					T.owner=O
					if(S.dir==NORTH)
						T.loc=S.loc
						T.icon_state="northwest"
					if(S.dir==SOUTH)
						T.loc=S.loc
						T.icon_state="southwest"
					var/Delay=src.mob.Move_Delay
					walk(S,EAST,Delay)
					for(var/obj/shikai/HyourinmaruTrail/T1 in S.loc) del(T1)
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,EAST)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,EAST),src.mob.dir)
		else ..()
	Southwest()
		if(src.mob.knockedout) return 0
		if(src.mob.insadochallenge) return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,SOUTHWEST)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.reiatsutraining) return 0
		if(src.mob.bloodmistU) return 0
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,SOUTHWEST)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,SOUTHWEST),src.mob.dir)
		else ..()
	Southeast()
		if(src.mob.knockedout) return 0
		if(src.mob.insadochallenge) return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,SOUTHEAST)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.reiatsutraining) return 0
		if(src.mob.bloodmistU) return 0
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,SOUTHEAST)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,SOUTHEAST),src.mob.dir)
		else ..()
	Northeast()
		if(src.mob.knockedout) return 0
		if(src.mob.insadochallenge) return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,NORTHEAST)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.reiatsutraining) return 0
		if(src.mob.bloodmistU) return 0
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,NORTHEAST)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,NORTHEAST),src.mob.dir)
		else ..()
	Northwest()
		if(src.mob.knockedout) return 0
		if(src.mob.insadochallenge) return 0
		if(src.mob.viewingearth) for(var/obj/worldviewer/O in world) if(O.owner==src.mob)
			step(O,NORTHWEST)
			return 0
		if(src.mob.canbeambushed&&!src.mob.hasbeenambushed) src.mob.Ambush()
		if(src.mob.reiatsutraining) return 0
		if(src.mob.bloodmistU) return 0
		if(src.mob.stark&&src.mob.inshikai&&src.mob.firingwolf) for(var/obj/Shikai/Wolf/W in world) if(W.owner==src.mob) walk(W,NORTHWEST)
		if(src.mob.inluminosity)
			src.mob.luminossteps-=1
			if(src.mob.shikaiM<100) switch(rand(1,22)) if(1) src.mob.shikaiM+=1
			if(src.mob.luminossteps<=0&&src.mob.invisibility>1)
				src.mob.invisibility=1
				spawn(300)
					src.mob.inluminosity=0
					src.mob.doingshit=0
		if(src.mob.strafe) src.mob.Move(get_step(src.mob,NORTHWEST),src.mob.dir)
		else ..()
/*turf/MouseEntered(turf/T)
	if(!(T)||usr.petalsd||!usr.byakuya)return
	for(var/obj/shikai/byakuya/O in usr.petals) if(O.owner==usr)
		walk_towards(O,T)
	usr.petalsd=1
	spawn(2) if(usr) usr.petalsd=0*/