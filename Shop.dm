mob/proc/Shop_Food()
	src.shopping=1
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Food Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/ramen.png">: Ramen</P></td>
	  <td><center>Price: 30</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyramen>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vegetable.png">: Salad</P></td>
	  <td><center>Price: 30</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buysalad>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/rice.png">: Rice Balls</P></td>
	  <td><center>Price: 20</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyrice>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterfood;titlebar=0;can_close=0;can_minimize=0;size=400x300")
mob/proc/Shop_Bank()
	src.shopping=1
	var/gdyen=0
	if(src.inguild)
		for(var/guild/x in guilds) if(x.name==src.guildname)
			gdyen=x.bank
			break
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Bank-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr><td><center>(Total: 加(src.bankedyen+src.yen)]|Current: 加src.yen]|Bank: 加src.bankedyen][src.inguild?"|Guild: 加gdyen]":""])</P></td></tr>
	<tr><td><center><a href=byond://?src=\ref[src];action=withdraw>Withdraw</a>/<a href=byond://?src=\ref[src];action=deposit>Deposit</a></center></td></tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterbank;titlebar=0;can_close=0;can_minimize=0;size=400x300")
mob/proc/Shop_Bar()
	src.shopping=1
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Bar-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/sake.png">: Sake</P></td>
	  <td><center>Price: 50</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buysake>Buy</a>/<a href=byond://?src=\ref[src];action=infobar>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shovel[src.hasclothes["shovel"]==2?"metal":"wooden"].png">: [src.hasclothes["shovel"]==2?"Metal":"Wooden"] Shovel</P></td>
	  [src.hasclothes["shovel"]==2?"<td><center>Upgrade: 5000</center></td>":"<td><center>Price: 2500</center></td>"]
	  <td><center>[src.hasclothes["shovel"]==2?"<a href=byond://?src=\ref[src];action=buyshovelmetal>Upgrade</a>":"<a href=byond://?src=\ref[src];action=buyshovelwooden>Buy</a>"]/<a href=byond://?src=\ref[src];action=infobar>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/fireworks.png">: Fireworks</P></td>
	  <td><center>Price: 100</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyfireworks>Buy</a>/<a href=byond://?src=\ref[src];action=infobar>Info</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterbar;titlebar=0;can_close=0;can_minimize=0;size=400x300")
mob/proc/Shop_Special()
	src.shopping=1
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Special Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/respecorb.png">: Respec Orb</P></td>
	  <td><center>Price: 10000</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyrespecorb>Buy</a>/<a href=byond://?src=\ref[src];action=infospecial>Info</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterfood;titlebar=0;can_close=0;can_minimize=0;size=400x300")
mob/proc/Shop_Vaizard()
	src.shopping=1
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Vaizard Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask1.png">: Yadoumaru, Lisa</P></td>
	  <td><center>Price: 1750</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask1>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask2.png">: Kurosaki, Ichigo</P></td>
	  <td><center>Price: 2000</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask2>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask3.png">: Unkown</P></td>
	  <td><center>Price: 750</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask3>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask4.png">: Hirako, Shinji</P></td>
	  <td><center>Price: 1500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask4>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask5.png">: Sarugaki, Hiyori</P></td>
	  <td><center>Price: 1500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask5>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask8.png">: Kuna, Mashiro</P></td>
	  <td><center>Price: 1000</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask8>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask6.png">: Unkown</P></td>
	  <td><center>Price: 750</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask6>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vaimask7.png">: Hollowfied Ichigo</P></td>
	  <td><center>Price: 2500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymask7>Buy</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=entervai;titlebar=0;can_close=0;can_minimize=0;size=400x300")
mob/proc/Shop_Clothes()
	src.shopping=1
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Clothing Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/komamurahelmet.png">: Helmet: Komamura, Sajin</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buykomamurahelmet>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shunsuihat.png">: Hat: Kyouraku, Shunsui</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyshunsuihat>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/mayurihat.png">: Hat: Kurotsuchi, Mayuri</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buymayurihat>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/renjiheadband.png">: Headband: Abarai, Renji</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyrenjiheadband>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/tousengoggles.png">: Goggles: Kaname, Tousen</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buytousengoggles>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/ibashades.png">: Shades: Tetsuzaemon, Iba</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyibashades>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/byakuyascarf.png">: Scarf: Kuchiki, Byakuya</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buybyakuyascarf>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shunsuicape.png">: Cape: Kyouraku, Shunsui</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyshunsuicape>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/kenseigloves.png">: Gloves: Muguruma, Kensei</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyshunsuicape>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shinjisuit.png">: Suit: Hirako, Shinji</P></td>
	  <td><center>Price: 500</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyshinjisuit>Buy</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterclothes;titlebar=0;can_close=0;can_minimize=0;size=400x400")
mob/proc/Shop_Hair()
	src.shopping=1
	src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Hair Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairbald.png">: Madarame, Ikkaku</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairbald>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairafro.png">: Kurumadani, Zennosuke</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairafro>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairaizen.png">: Sousuke, Aizen</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairaizen>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairamelie.png">: Custom, Amelie</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairamelie>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairasano.png">: Asano, Keigo</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairasano>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairbyakuya.png">: Kuchiki, Byakuya</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairbyakuya>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairemo.png">: <strike>Custom, Emo.. ?</strike></P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairemo><strike>Buy</strike></a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairgin.png">: Ichimaru, Gin</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairgin>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairharribel.png">: Harribel, Tia</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairharribel>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairhinamori.png">: Hinamori, Momo</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairmomo>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairhitsu.png">: Hitsugaya, Toushirou</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairhitsu>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairichigo.png">: Kurosaki, Ichigo</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairichigo>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairishida.png">: Ishida, Uryuu</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairishida>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairisshen.png">: Kurosaki, Isshen</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairisshen>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairjidanbou.png">: Ikkanzaka, Jiroubou</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairjirou>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairkira.png">: Kira, Izuru</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairkira>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairkukaku.png">: Shiba, Kukaku</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairkukaku>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairlisa.png">: Yadoumaru, Lisa</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairlisa>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairmatsumoto.png">: Matsumoto, Rangiku</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairmatsumoto>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairpigtails.png">: Custom, Pigtails</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairpigtails>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairrenji.png">: Abarai, Renji</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairrenji>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairrukia.png">: Kuchiki, Rukia</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairrukia>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairsado.png">: Yasutora, Sado</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairsado>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairsenna.png">: Senna</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairsenna>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairshinji.png">: Hirako, Shinji</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairshinji>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairtetsuzaemon.png">: Iba, Tetsuzaemon</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairiba>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairtousen.png">: Kaname, Tousen</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairtousen>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairukitake.png">: Ukitake, Juushirou</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairukitake>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairururu.png">: Tsumugiya, Ururu</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairururu>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairyoruichi.png">: Shihouin, Yoruichi</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairyoruichi>Buy</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/blnhairzaraki.png">: Zaraki, Kenpachi</P></td>
	  <td><center>Price: 25</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyhairzaraki>Buy</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterhair;titlebar=0;can_close=0;can_minimize=0;size=400x400")
//-Misc-------------------------------------------------------------------------
proc/Unbrowse2(mob/M)
	M << browse(null ,"window=enterfood")
	M << browse(null ,"window=infofood")
	M << browse(null ,"window=enterbar")
	M << browse(null ,"window=infobar")
	M << browse(null ,"window=enterbank")
	M << browse(null ,"window=infobank")
	M << browse(null ,"window=enterspecial")
	M << browse(null ,"window=infospecial")
	M << browse(null ,"window=entervai")
	M << browse(null ,"window=enterclothes")
	M << browse(null ,"window=enterhair")
	M << browse(null ,"window=viewmedal")
mob/Topic(href,href_list[])
	..()
	switch(href_list["action"])
		if("watchfight1")
			if(tournament&&!src.infight)
				var/mob/M=combatant1
				if(!M) return
				if(!src.watching)
					src.client.eye=M
					src.watching=1
					src.overlays+='watching.dmi'
				else src.client.eye=M
				src.client.perspective=EYE_PERSPECTIVE
				src<<"Notice: Using the 'Watch' verb will allow you back to your own view."
		if("watchfight2")
			if(tournament&&!src.infight)
				var/mob/M=combatant2
				if(!M) return
				if(!src.watching)
					src.client.eye=M
					src.watching=1
					src.overlays+='watching.dmi'
				else src.client.eye=M
				src.client.perspective=EYE_PERSPECTIVE
				src<<"Notice: Using the 'Watch' verb will allow you back to your own view."
		if("exitshop")
			src.shopping=0
			Unbrowse2(src)
		if("enterbar")
			Unbrowse2(src)
			src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Food Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/sake.png">: Sake</P></td>
	  <td><center>Price: 50</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buysake>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shovel[src.hasclothes["shovel"]==2?"metal":"wooden"].png">: [src.hasclothes["shovel"]==2?"Metal":"Wooden"] Shovel</P></td>
	  [src.hasclothes["shovel"]==2?"<td><center>Upgrade: 5000</center></td>":"<td><center>Price: 2500</center></td>"]
	  <td><center>[src.hasclothes["shovel"]==2?"<a href=byond://?src=\ref[src];action=buyshovelmetal>Upgrade</a>":"<a href=byond://?src=\ref[src];action=buyshovelwooden>Buy</a>"]/<a href=byond://?src=\ref[src];action=infobar>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/fireworks.png">: Fireworks</P></td>
	  <td><center>Price: 100</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyfireworks>Buy</a>/<a href=byond://?src=\ref[src];action=infobar>Info</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterbar;titlebar=0;can_close=0;can_minimize=0;size=400x300")
		if("enterfood")
			Unbrowse2(src)
			src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Food Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/ramen.png">: Ramen</P></td>
	  <td><center>Price: 30</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyramen>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vegetable.png">: Salad</P></td>
	  <td><center>Price: 30</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buysalad>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/rice.png">: Rice Balls</P></td>
	  <td><center>Price: 20</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyrice>Buy</a>/<a href=byond://?src=\ref[src];action=infofood>Info</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterfood;titlebar=0;can_close=0;can_minimize=0;size=400x300")
		if("enterspecial")
			Unbrowse2(src)
			src << browse({"
	<HTML>
	<STYLE>BODY {background: black;  color: white}</STYLE></body>
	<h1><center>-Special Shop-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/respecorb.png">: Respec Orb</P></td>
	  <td><center>Price: 10000</center></td>
	  <td><center><a href=byond://?src=\ref[src];action=buyrespecorb>Buy</a>/<a href=byond://?src=\ref[src];action=infospecial>Info</a></center></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>
	"},"window=enterfood;titlebar=0;can_close=0;can_minimize=0;size=400x300")
		if("infobar")
			Unbrowse2(src)
			src << browse({"
<HTML>
<STYLE>BODY {background: black;  color: white}</STYLE></body>
<h1><center>-Bar Information-</center></h1>
<br><br><br><br>
<table border="1" cellspacing="3" width="100%">
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/sake.png">: Sake</P></td>
  <td><center>This bottle of sake is used for restoring stamina equal to your max stam/10 and five wounds, this takes ten seconds to drink.</center></td>
</tr>
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shovelwooden.png">: Wooden Shovel</P></td>
  <td><center>This item lets you dig into the ground to uncover items, its a basic digging tool.</center></td>
</tr>
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/shovelmetal.png">: Metal Shovel</P></td>
  <td><center>This item lets you dig into the ground to uncover items, its an upgraded digging tool.</center></td>
</tr>
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/fireworks.png">: Fireworks</P></td>
  <td><center>This festive item will entertain an entire crowd, great for distractions!</center></td>
</tr>
</table>
<table width="100%" border="2" cellspacing="1" bordercolor="white"><td width = 0%>
<center><a href=byond://?src=\ref[src];action=enterbar>-Back-</a> || <a href=byond://?src=\ref[src];action=exitshop>-Close-</a></td></tr></table></center>
"},"window=infobar;titlebar=0;can_close=0;can_minimize=0;size=500x400")
		if("infofood")
			Unbrowse2(src)
			src << browse({"
<HTML>
<STYLE>BODY {background: black;  color: white}</STYLE></body>
<h1><center>-Food Information-</center></h1>
<br><br><br><br>
<table border="1" cellspacing="3" width="100%">
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/ramen.png">: Ramen</P></td>
  <td><center>This bowl of ramen is used for restoring stamina equal to your max stam/10, this takes six seconds to eat.</center></td>
</tr>
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/vegetable.png">: Salad</P></td>
  <td><center>This bowl of salad is used for restoring four wounds, this takes six seconds to eat.</center></td>
 </tr>
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/rice.png">: Rice Balls</P></td>
  <td><center>These rice balls are used for restoring stamina equal to your max stam/30, this takes three seconds to eat.</center></td>
</tr>
</table>
<table width="100%" border="2" cellspacing="1" bordercolor="white"><td width = 0%>
<center><a href=byond://?src=\ref[src];action=enterfood>-Back-</a> || <a href=byond://?src=\ref[src];action=exitshop>-Close-</a></td></tr></table></center>
"},"window=infofood;titlebar=0;can_close=0;can_minimize=0;size=500x400")
		if("infospecial")
			Unbrowse2(src)
			src << browse({"
<HTML>
<STYLE>BODY {background: black;  color: white}</STYLE></body>
<h1><center>-Food Information-</center></h1>
<br><br><br><br>
<table border="1" cellspacing="3" width="100%">
<tr>
  <td><P ALIGN=LEFT><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/respecorb.png">: Respec Orb</P></td>
  <td><center>This item will refund allocated stats back into EP to rebuild your character.</center></td>
</tr>
</table>
<table width="100%" border="2" cellspacing="1" bordercolor="white"><td width = 0%>
<center><a href=byond://?src=\ref[src];action=enterspecial>-Back-</a> || <a href=byond://?src=\ref[src];action=exitshop>-Close-</a></td></tr></table></center>
"},"window=infofood;titlebar=0;can_close=0;can_minimize=0;size=500x400")
		if("buyrespecorb")
			if(!src.cansave)return
			if(src.hasclothes["respecorb"]==1)
				src<<"You have the Respec Orb already."
				return
			if(src.yen>=10000)
				src.yen-=10000
				src.hasclothes["respecorb"]=1
				src<<"You've purchased the Respec Orb."
			else
				src<<"You're unable to afford this."
		if("buyshovelwooden")
			if(!src.cansave)return
			if(src.hasclothes["shovel"]==1)
				src<<"You have a shovel already."
				return
			if(src.yen>=2500)
				src.yen-=2500
				src.hasclothes["shovel"]=1
				src.verbs+=/mob/intermediate/verb/Dig
				src<<"You've purchased the shovel!"
			else
				src<<"You're unable to afford this."
		if("buyshovelmetal")
			if(!src.cansave)return
			if(src.hasclothes["shovel"]==0)
				src<<"You need the wooden shovel first."
				return
			if(src.hasclothes["shovel"]==2)
				src<<"You have upgraded your shovel already."
				return
			if(src.yen>=5000)
				src.yen-=5000
				src.hasclothes["shovel"]=2
				src<<"You've upgraded your shovel"
			else
				src<<"You're unable to afford this."
		if("buyramen")
			if(!src.cansave)return
			if(src.hasclothes["ramen"]>=5)
				src<<"Can only hold up to five."
				return
			if(src.yen>=30)
				src.yen-=30
				src.hasclothes["ramen"]+=1
				src<<"You've purchased a bowl of Ramen. You currently hold [src.hasclothes["ramen"]]."
			else
				src<<"You're unable to afford this."
		if("buysalad")
			if(!src.cansave)return
			if(src.hasclothes["salad"]>=5)
				src<<"Can only hold up to five."
				return
			if(src.yen>=30)
				src.yen-=30
				src.hasclothes["salad"]+=1
				src<<"You've purchased a bowl of Salad. You currently hold [src.hasclothes["salad"]]."
			else
				src<<"You're unable to afford this."
		if("buyrice")
			if(!src.cansave)return
			if(src.hasclothes["riceball"]>=5)
				src<<"Can only hold up to five."
				return
			if(src.yen>=20)
				src.yen-=20
				src.hasclothes["riceball"]+=1
				src<<"You've purchased Rice Balls. You currently hold [src.hasclothes["riceball"]]."
			else
				src<<"You're unable to afford this."
		if("buysake")
			if(!src.cansave)return
			if(src.hasclothes["sake"]>=5)
				src<<"Can only hold up to five."
				return
			if(src.yen>=50)
				src.yen-=50
				src.hasclothes["sake"]+=1
				src<<"You've purchased a bottle of Sake. You currently hold [src.hasclothes["sake"]]."
			else
				src<<"You're unable to afford this."
		if("withdraw")
			if(!src.cansave)return
			var/withdrawing = input("How much do you wish to withdraw? You have [src.bankedyen] in your account.") as num
			withdrawing=round(withdrawing)
			if(withdrawing>src.bankedyen)
				src<<"Cannot withdraw more than your banked amount."
				return
			if(withdrawing<=0)
				src<<"Cannot withdraw less than or equal to 0 funds."
				return
			src.yen+=withdrawing
			src.bankedyen-=withdrawing
			src<<"Transaction complete."
		if("deposit")
			if(!src.cansave)return
			var/depositing = input("How much do you wish to deposit? You have [src.yen] on you.") as num
			depositing=round(depositing)
			if(depositing>src.yen)
				usr<<"Cannot deposit more than your held amount."
				return
			if(depositing<=0)
				usr<<"Cannot deposit less than or equal to 0 funds."
				return
			usr.yen-=depositing
			usr.bankedyen+=depositing
			usr<<"Transaction complete."
		if("buymask1")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=1750)
				src.yen-=1750
				src.maskicon=1
				src<<"You've purchased the vaizard mask: Yadoumaru, Lisa"
			else src<<"You're unable to afford this."
		if("buymask2")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=2000)
				src.yen-=2000
				src.maskicon=2
				src<<"You've purchased the vaizard mask: Kurosaki, Ichigo"
			else src<<"You're unable to afford this."
		if("buymask3")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=750)
				src.yen-=750
				src.maskicon=3
				src<<"You've purchased the vaizard mask: Unknown"
			else src<<"You're unable to afford this."
		if("buymask4")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=1500)
				src.yen-=1500
				src.maskicon=4
				src<<"You've purchased the vaizard mask: Hirako, Shinji"
			else src<<"You're unable to afford this."
		if("buymask5")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=1500)
				src.yen-=1500
				src.maskicon=5
				src<<"You've purchased the vaizard mask: Sarugaki, Hiyori"
			else src<<"You're unable to afford this."
		if("buymask6")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=750)
				src.yen-=750
				src.maskicon=6
				src<<"You've purchased the vaizard mask: Unknown"
			else src<<"You're unable to afford this."
		if("buymask7")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=2500)
				src.yen-=2500
				src.maskicon=7
				src<<"You've purchased the vaizard mask: Hollowfied Ichigo"
			else src<<"You're unable to afford this."
		if("buymask8")
			if(!src.cansave)return
			if(src.invaizard)
				src<<"Remove your current mask first."
				return
			if(src.yen>=1000)
				src.yen-=1000
				src.maskicon=8
				src<<"You've purchased the vaizard mask: Kuna, Mashiro"
			else src<<"You're unable to afford this."
		if("buyfireworks")
			if(!src.cansave)return
			if(src.hasclothes["fireworklauncher"]==1)
				src<<"You already have fireworks!"
				return
			if(src.yen>=100)
				src.yen-=100
				src.hasclothes["fireworklauncher"]=1
				src<<"You've purchased some fireworks!"
			else src<<"You're unable to afford this."
		if("buykomamurahelmet")
			if(!src.cansave)return
			if(src.hasclothes["komamura"]==1)
				src<<"You already have Helmet: Komamura, Sajin!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["komamura"]=1
				src<<"You've purchased Helmet: Komamura, Sajin!"
			else src<<"You're unable to afford this."
		if("buyshunsuihat")
			if(!src.cansave)return
			if(src.hasclothes["shunsuihat"]==1)
				src<<"You already have Hat: Kyouraku, Shunsui!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["shunsuihat"]=1
				src<<"You've purchased Hat: Kyouraku, Shunsui!"
			else src<<"You're unable to afford this."
		if("buymayurihat")
			if(!src.cansave)return
			if(src.hasclothes["mayurihat"]==1)
				src<<"You already have Hat: Kurotsuchi, Mayuri!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["mayurihat"]=1
				src<<"You've purchased Hat: Kurotsuchi, Mayuri!"
			else src<<"You're unable to afford this."
		if("buyrenjiheadband")
			if(!src.cansave)return
			if(src.hasclothes["headband"]==1)
				src<<"You already have Headband: Abarai, Renji!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["headband"]=1
				src<<"You've purchased Headband: Abarai, Renji!"
			else src<<"You're unable to afford this."
		if("buytousengoggles")
			if(!src.cansave)return
			if(src.hasclothes["goggles"]==1)
				src<<"You already have Goggles: Kaname, Tousen!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["goggles"]=1
				src<<"You've purchased Goggles: Kaname, Tousen!"
			else src<<"You're unable to afford this."
		if("buyibashades")
			if(!src.cansave)return
			if(src.hasclothes["shades"]==1)
				src<<"You already have Shades: Tetsuzaemon, Iba!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["shades"]=1
				src<<"You've purchased Shades: Tetsuzaemon, Iba!"
			else src<<"You're unable to afford this."
		if("buybyakuyascarf")
			if(!src.cansave)return
			if(src.hasclothes["scarf"]==1)
				src<<"You already have Scarf: Kuchiki, Byakuya!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["scarf"]=1
				src<<"You've purchased Scarf: Kuchiki, Byakuya!"
			else src<<"You're unable to afford this."
		if("buyshunsuicape")
			if(!src.cansave)return
			if(src.hasclothes["shunsuicape"]==1)
				src<<"You already have Cape: Kyouraku, Shunsui!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["shunsuicape"]=1
				src<<"You've purchased Cape: Kyouraku, Shunsui!"
			else src<<"You're unable to afford this."
		if("buykenseigloves")
			if(!src.cansave)return
			if(src.hasclothes["gloves"]==1)
				src<<"You already have Gloves: Muguruma, Kensei!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["gloves"]=1
				src<<"You've purchased Gloves: Muguruma, Kensei!"
			else src<<"You're unable to afford this."
		if("buyshinjisuit")
			if(!src.cansave)return
			if(src.hasclothes["suit"]==1)
				src<<"You already have Suit: Hirako, Shinji!"
				return
			if(src.yen>=500)
				src.yen-=500
				src.hasclothes["suit"]=1
				src<<"You've purchased Suit: Hirako, Shinji!"
			else src<<"You're unable to afford this."
		if("buyhairbald")
			if(!src.cansave)return
			if(src.Hair=="Bald")
				src<<"You already have the hair: Custom, Bald."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.Hair="Bald"
				src<<"You've purchased the hair: Custom, Bald."
			else src<<"You're unable to afford this."
		if("buyhairemo")
			if(!src.cansave)return
			if(src.Hair=="Emo")
				src<<"You already have the hair: Custom, Emo."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Emo"
				src.hairwork(2)
				src<<"You've purchased the hair: Custom, Emo."
			else src<<"You're unable to afford this."
		if("buyhairlisa")
			if(!src.cansave)return
			if(src.Hair=="Lisa")
				src<<"You already have the hair: Yadoumaru, Lisa."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Lisa"
				src.hairwork(2)
				src<<"You've purchased the hair: Yadoumaru, Lisa."
			else src<<"You're unable to afford this."
		if("buyhairaizen")
			if(!src.cansave)return
			if(src.Hair=="Aizen")
				src<<"You already have the hair: Sousuke, Aizen."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Aizen"
				src.hairwork(2)
				src<<"You've purchased the hair: Sousuke, Aizen."
			else src<<"You're unable to afford this."
		if("buyhairasano")
			if(!src.cansave)return
			if(src.Hair=="Asano")
				src<<"You already have the hair: Asano, Keigo."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Asano"
				src.hairwork(2)
				src<<"You've purchased the hair: Asano, Keigo."
			else src<<"You're unable to afford this."
		if("buyhairisshen")
			if(!src.cansave)return
			if(src.Hair=="Isshen")
				src<<"You already have the hair: Kurosaki, Isshen."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Isshen"
				src.hairwork(2)
				src<<"You've purchased the hair: Kurosaki, Isshen."
			else src<<"You're unable to afford this."
		if("buyhairgin")
			if(!src.cansave)return
			if(src.Hair=="Gin")
				src<<"You already have the hair: Ichimaru, Gin."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Gin"
				src.hairwork(2)
				src<<"You've purchased the hair: Ichimaru, Gin."
			else src<<"You're unable to afford this."
		if("buyhairjirou")
			if(!src.cansave)return
			if(src.Hair=="Jidanbou")
				src<<"You already have the hair: Ikkanzaka, Jiroubou."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Jidanbou"
				src.hairwork(2)
				src<<"You've purchased the hair: Ikkanzaka, Jiroubou."
			else src<<"You're unable to afford this."
		if("buyhairmatsumoto")
			if(!src.cansave)return
			if(src.Hair=="Matsumoto")
				src<<"You already have the hair: Matsumoto, Rangiku."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Matsumoto"
				src.hairwork(2)
				src<<"You've purchased the hair: Matsumoto, Rangiku."
			else src<<"You're unable to afford this."
		if("buyhairsenna")
			if(!src.cansave)return
			if(src.Hair=="Sanna")
				src<<"You already have the hair: Senna."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Sanna"
				src.hairwork(2)
				src<<"You've purchased the hair: Senna."
			else src<<"You're unable to afford this."
		if("buyhairiba")
			if(!src.cansave)return
			if(src.Hair=="Tetsuzaemon")
				src<<"You already have the hair: Iba, Tetsuzaemon."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Tetsuzaemon"
				src.hairwork(2)
				src<<"You've purchased the hair: Iba, Tetsuzaemon."
			else src<<"You're unable to afford this."
		if("buyhairururu")
			if(!src.cansave)return
			if(src.Hair=="Ururu")
				src<<"You already have the hair: Tsumugiya, Ururu."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Ururu"
				src.hairwork(2)
				src<<"You've purchased the hair: Tsumugiya, Ururu."
			else src<<"You're unable to afford this."
		if("buyhairyoruichi")
			if(!src.cansave)return
			if(src.Hair=="")
				src<<"You already have the hair: Shihouin, Yoruichi."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Yoruichi"
				src.hairwork(2)
				src<<"You've purchased the hair: Shihouin, Yoruichi."
			else src<<"You're unable to afford this."
		if("buyhairpigtails")
			if(!src.cansave)return
			if(src.Hair=="Pigtails")
				src<<"You already have the hair: Custom, Pigtails."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Pigtails"
				src.hairwork(2)
				src<<"You've purchased the hair: Custom, Pigtails."
			else src<<"You're unable to afford this."
		if("buyhairrukia")
			if(!src.cansave)return
			if(src.Hair=="Rukia")
				src<<"You already have the hair: Kuchiki, Rukia."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Rukia"
				src.hairwork(2)
				src<<"You've purchased the hair: Kuchiki, Rukia."
			else src<<"You're unable to afford this."
		if("buyhairichigo")
			if(!src.cansave)return
			if(src.Hair=="Ichigo")
				src<<"You already have the hair: Kurosaki, Ichigo."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Ichigo"
				src.hairwork(2)
				src<<"You've purchased the hair: Kurosaki, Ichigo."
			else src<<"You're unable to afford this."
		if("buyhairmomo")
			if(!src.cansave)return
			if(src.Hair=="Hinamori")
				src<<"You already have the hair: Hinamori, Momo."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Hinamori"
				src.hairwork(2)
				src<<"You've purchased the hair: Hinamori, Momo."
			else src<<"You're unable to afford this."
		if("buyhairamelie")
			if(!src.cansave)return
			if(src.Hair=="New One")
				src<<"You already have the hair: Custom, Amelie."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="New One"
				src.hairwork(2)
				src<<"You've purchased the hair: Custom, Amelie."
			else src<<"You're unable to afford this."
		if("buyhairhitsu")
			if(!src.cansave)return
			if(src.Hair=="Toushirou")
				src<<"You already have the hair: Hitsugaya, Toushirou."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Toushirou"
				src.hairwork(2)
				src<<"You've purchased the hair: Hitsugaya, Toushirou."
			else src<<"You're unable to afford this."
		if("buyhairrenji")
			if(!src.cansave)return
			if(src.Hair=="Renji")
				src<<"You already have the hair: Abarai, Renji."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Renji"
				src.hairwork(2)
				src<<"You've purchased the hair: Abarai, Renji."
			else src<<"You're unable to afford this."
		if("buyhairukitake")
			if(!src.cansave)return
			if(src.Hair=="Ukitake")
				src<<"You already have the hair: Ukitake, Juushirou."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Ukitake"
				src.hairwork(2)
				src<<"You've purchased the hair: Ukitake, Juushirou."
			else src<<"You're unable to afford this."
		if("buyhairzaraki")
			if(!src.cansave)return
			if(src.Hair=="Kenpachi")
				src<<"You already have the hair: Zaraki, Kenpachi."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Kenpachi"
				src.hairwork(2)
				src<<"You've purchased the hair: Zaraki, Kenpachi."
			else src<<"You're unable to afford this."
		if("buyhairishida")
			if(!src.cansave)return
			if(src.Hair=="Ishida")
				src<<"You already have the hair: Ishida, Uryuu."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Ishida"
				src.hairwork(2)
				src<<"You've purchased the hair: Ishida, Uryuu."
			else src<<"You're unable to afford this."
		if("buyhairsado")
			if(!src.cansave)return
			if(src.Hair=="Sado")
				src<<"You already have the hair: Yasutora, Sado."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Sado"
				src.hairwork(2)
				src<<"You've purchased the hair: Yasutora, Sado."
			else src<<"You're unable to afford this."
		if("buyhairkira")
			if(!src.cansave)return
			if(src.Hair=="Kira")
				src<<"You already have the hair: Kira, Izuru."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Kira"
				src.hairwork(2)
				src<<"You've purchased the hair: Kira, Izuru."
			else src<<"You're unable to afford this."
		if("buyhairafro")
			if(!src.cansave)return
			if(src.Hair=="Afro")
				src<<"You already have the hair: Kurumadani, Zennosuke."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Afro"
				src.hairwork(2)
				src<<"You've purchased the hair: Kurumadani, Zennosuke."
			else src<<"You're unable to afford this."
		if("buyhairtousen")
			if(!src.cansave)return
			if(src.Hair=="Tousen")
				src<<"You already have the hair: Kaname, Tousen."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Tousen"
				src.hairwork(2)
				src<<"You've purchased the hair: Kaname, Tousen."
			else src<<"You're unable to afford this."
		if("buyhairharribel")
			if(!src.cansave)return
			if(src.Hair=="Harribel")
				src<<"You already have the hair: Harribel, Tia."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Harribel"
				src.hairwork(2)
				src<<"You've purchased the hair: Harribel, Tia."
			else src<<"You're unable to afford this."
		if("buyhairkukaku")
			if(!src.cansave)return
			if(src.Hair=="Kukaku")
				src<<"You already have the hair: Shiba, Kukaku."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Kukaku"
				src.hairwork(2)
				src<<"You've purchased the hair: Shiba, Kukaku."
			else src<<"You're unable to afford this."
		if("buyhairbyakuya")
			if(!src.cansave)return
			if(src.Hair=="Byakuya")
				src<<"You already have the hair: Kuchiki, Byakuya."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Byakuya"
				src.hairwork(2)
				src<<"You've purchased the hair: Kuchiki, Byakuya."
			else src<<"You're unable to afford this."
		if("buyhairshinji")
			if(!src.cansave)return
			if(src.Hair=="Shinji")
				src<<"You already have the hair: Hirako, Shinji."
				return
			if(src.yen>=25)
				src.yen-=25
				src.hairwork(1)
				src.color_hair=input(usr,"","Barber Shop",usr.color_hair) as color
				ASSERT(src)
				src.Hair="Shinji"
				src.hairwork(2)
				src<<"You've purchased the hair: Hirako, Shinji."
			else src<<"You're unable to afford this."
mob/proc/hairwork(var/a as num)
	if(src.Hair!="Bald")
		var/icon/I
		switch(src.Hair)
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
			I.icon+="[src.color_hair]"
			if(a==1) src.overlays-=I
			if(a==2) src.overlays+=I
			del(I)
//-NPC-------------------------------------------------------------------------
mob/NPCs
	ShopKeep
		name="|Figure NPC| Clothing Distributor"
		NPC=1
		icon='shopkeeper.dmi'
		verb/Purchase()
			set src in oview(3)
			if(usr.shopping)return
			usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Welcome to Karakura Mall!.. As you can see, we're still under construction.", "OutputPane.battleoutput")
			usr.Shop_Clothes()
	Barber
		name="|Figure NPC| Barber"
		NPC=1
		see_invisible=1
		icon='Barber.dmi'
		verb/Purchase()
			set src in oview(1)
			if(usr.shopping)return
			usr.loc=locate(src.x,(src.y-1),src.z)
			usr.dir=SOUTH
			usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>Welcome to my shop, what can I do for ya?", "OutputPane.battleoutput")
			usr.Shop_Hair()
//------------------------------