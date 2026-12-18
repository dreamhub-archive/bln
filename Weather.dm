var/tmp/first = 0
var
	Bhour=0
	Bminute=1
	Bsecond=1
	Bday=1
	ampm = "AM"
	Night = 0
	Day = 1
	savedtime
	turntonight=0
	chance = 2800
	snowseason = 0
	turntoday=0
	purity=3
	timedelay=0
mob/standard/verb
	Checktime()
		set hidden=1
		var/nightday=""
		if(text2num(time2text(world.timeofday,"hh")) <= 12) nightday = "AM"
		else nightday = "PM"
		var/truehour=text2num(time2text(world.timeofday,"hh"))
		if(truehour>12) truehour=truehour-12
		if(truehour==0) truehour=12
		usr <<"<font color = green>It is [truehour]:[time2text(world.timeofday,"mm")] [nightday]."
area
	permadusk2
		name=""
		layer = 111
		New()
			..()
			overlays += 'dusk.dmi'
	permadusk
		name=""
		layer = 111
		var
			obj/weather/Weather
		New()
			..()
			overlays += 'dusk.dmi'
		proc
			WeatherChance()
				if(first)
					overlays += 'dusk.dmi'
					first = 1
				if(!Weather&&!snowseason)
					if(rand(1,chance) == 1)
						rain()
						sleep(rand(minute*5,hour))
						clear()
				if(!Weather&&snowseason)
					if(rand(1,chance) == 1)
						snow()
						sleep(rand(minute*10,hour))
						clear()
				spawn(500)WeatherChance()
			Weather(WeatherType)
				if(Weather)
					if(istype(Weather,WeatherType)) return
					overlays -= Weather
					del(Weather)
				if(WeatherType)
					Weather = new WeatherType()
	outside
		layer = 111
		name=""
		var
			obj/weather/Weather
		proc
			daycycle()
				if(!timedelay)
					if(text2num(time2text(world.timeofday,"hh")) >= 7&&text2num(time2text(world.timeofday,"hh")) <= 18) ampm = "AM"
					else ampm="PM"
					if(text2num(time2text(world.timeofday,"MM")) == 11) snowseason=1
					if(text2num(time2text(world.timeofday,"MM")) == 12||text2num(time2text(world.timeofday,"MM")) == 02||text2num(time2text(world.timeofday,"MM")) == 01) snowseason=2
					timedelay=1
					spawn(18000) timedelay=0
				spawn(1200) daycycle()
				if(ampm == "AM"&&!Day)
					Night = 0
					Day = 1
					turntoday = 0
					if(purity)
						overlays -= 'timeOfDay.dmi'
						overlays += 'dusk.dmi'
					else icon_state="unpuredusk"
					spawn(500)
						overlays -= 'dusk.dmi'
						if(!purity) icon_state="unpure"
				if(ampm == "PM"&&!Night)
					Day = 0
					turntonight=0
					Night = 1
					if(purity) overlays += 'dusk.dmi'
					else icon_state="unpuredusk"
					spawn(500)
						overlays -= 'dusk.dmi'
						overlays -= 'timeOfDay.dmi'
						overlays += 'timeOfDay.dmi'
						if(!purity) icon_state="unpuredark"
				if(shinigamikilling>quincykilling)
					if(!purity&&ampm == "AM")
						overlays -= 'timeOfDay.dmi'
						icon_state=""
					if(!purity&&ampm == "PM") icon_state=""
					if(!purity)world<<"<font face=courier new><font color=blue><font size=4>The human world is now purified due to the efforts of Soul Society, allowing shinigami a world advantage there."
					purity=1
				else if(shinigamikilling<quincykilling)
					if(purity&&ampm == "AM")
						overlays -= 'dusk.dmi'
						overlays -= 'timeOfDay.dmi'
						overlays += 'timeOfDay.dmi'
						icon_state="unpure"
						if(purity&&ampm == "PM") icon_state="unpuredark"
					if(purity)world<<"<font face=courier new><font color=purple><font size=4>The human world is now unpure due to the very humans that inhabit it, allowing hollows a world advantage there."
					purity=0
				spawn(100)WeatherChance()
			WeatherChance()
				if(!Weather&&!snowseason)
					if(rand(1,chance) == 1)
						rain()
						sleep(rand(minute*5,hour))
						clear()
				if(!Weather&&snowseason)
					if(rand(1,chance) == 1)
						snow()
						sleep(rand(minute*10,hour))
						clear()
			Weather(WeatherType)
				if(Weather)
					if(istype(Weather,WeatherType)) return
					overlays -= Weather
					del(Weather)
				if(WeatherType)
					Weather = new WeatherType()
					overlays += Weather

	outsidelight
		layer = 111
		name=""
		var
			obj/weather/Weather
		proc
			Weather(WeatherType)
				if(Weather)
					if(istype(Weather,WeatherType)) return
					overlays -= Weather
					del(Weather)
				if(WeatherType)
					Weather = new WeatherType()
					overlays += Weather
proc
	rain()
		switch(rand(1,2))
			if(1)
				var/area/outside/O
				var/area/outsidelight/Q
				for(O in world)
					break
				if(!O) return
				O.Weather(/obj/weather/rain)
				for(Q in world)
					break
				if(!Q) return
				Q.Weather(/obj/weather/rain)
			if(2)
				var/area/outside/O
				var/area/outsidelight/Q
				for(O in world)
					break
				if(!O) return
				O.Weather(/obj/weather/storm)
				for(Q in world)
					break
				if(!Q) return
				Q.Weather(/obj/weather/storm)
	snow()
		if(snowseason==1)
			var/area/outside/O
			var/area/outsidelight/Q
			for(O in world)
				break
			if(!O) return
			O.Weather(/obj/weather/snow)
			for(Q in world)
				break
			if(!Q) return
			Q.Weather(/obj/weather/snow)
		if(snowseason==2)
			var/area/outside/O
			var/area/outsidelight/Q
			for(O in world)
				break
			if(!O) return
			O.Weather(/obj/weather/hardsnow)
			for(Q in world)
				break
			if(!Q) return
			Q.Weather(/obj/weather/hardsnow)
	clear()
		var/area/outside/O
		var/area/outsidelight/Q
		for(O in world)
			break
		if(!O) return
		O.Weather()
		for(Q in world)
			break
		if(!Q) return
		Q.Weather()
obj/weather
	name=""
	layer = 111

	rain
		name=""
		icon = 'rain.dmi'
	storm
		name=""
		icon = 'rain.dmi'
		icon_state="storm"
	snow
		name=""
		icon = 'Snow.dmi'
	hardsnow
		name=""
		icon = 'Snow.dmi'