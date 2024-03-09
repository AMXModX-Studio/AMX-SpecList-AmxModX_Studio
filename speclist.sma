#include <amxmodx>
#include <fakemeta>

#pragma semicolon 1

#define RED 64
#define GREEN 64
#define BLUE 64
#define UPDATEINTERVAL 1.0

new const PLUGIN[] = "SpecList";
new const VERSION[] = "1.1";
new const AUTHOR[] = "jbengine";

new gMaxPlayers;

public plugin_init()
{
	register_plugin(PLUGIN, VERSION, AUTHOR);
	
	gMaxPlayers = get_maxplayers();
	
	set_task(UPDATEINTERVAL, "tskShowSpec", 123094, "", 0, "b", 0);
}

public tskShowSpec()
{
	static szHud[1102];
	static szName[34];
	static bool:send;
	
	for( new alive = 1; alive <= gMaxPlayers; alive++ )
	{
		//new bool:sendTo[33];
		send = false;
		
		if( !is_user_alive(alive) )
		{
			continue;
		}
		
		//sendTo[alive] = false;
		
		get_user_name(alive, szName, 32);
		format(szHud, charsmax(szHud), "Наблюдающие за %s:^n", szName);
		
		for( new dead = 1; dead <= gMaxPlayers; dead++ )
		{
			if( is_user_connected(dead) )
			{
				if( is_user_alive(dead)
				|| is_user_bot(dead) )
				{
					continue;
				}
				
				if( pev(dead, pev_iuser2) == alive )
				{
					get_user_name(dead, szName, 32);
					add(szName, 33, "^n", 0);
					add(szHud, 1101, szName, 0);
					send = true;
					//sendTo[dead] = true;
					
				}
			}
		}
		
		if( send == true )
		{
			for( new i = 1; i <= gMaxPlayers; i++ )
			{
				//if(sendTo[i]) {
					set_hudmessage(RED, GREEN, BLUE,
						0.75, 0.15, 0, 0.0, UPDATEINTERVAL + 0.1, 0.0, 0.0, -1);
				
					show_hudmessage(i, szHud);
				//}
			}
		}
	}
	
	return PLUGIN_CONTINUE;
}