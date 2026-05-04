//QuestHat
function ActivateQuestHat()
{
	var _has_hat = (global.instance_lifted != noone) && (global.instance_lifted.object_index == obj_hat);
	
	switch(global.quest_status[? "QuestHat"])
	{
		case 0: //starting quest
			
			if (_has_hat)
			{
				MakeTextBox("Oh!");
				MakeTextBox("Belle would you be a dear\nand hand me over my hat?")
				global.quest_status[? "QuestHat"] = 2;
				with(obj_freak_quest)
				{
					sprite_index = spr_freak_hat;
				}
				
				with(obj_hat)
				{
					instance_destroy();
				}
				
				global.instance_lifted = noone;
				
				with(obj_belle)
				{
					sprite_idle = spr_belle;
					sprite_run = spr_belle_run;
				}
			}
			else
			{
				MakeTextBox("Hey there belle!");
				MakeTextBox("It seems I lost my hat");
				MakeTextBox("Could you get it for me?",0,["5:For sure!","6:Go kick rocks old man!"])
			}
			
		break;
		
		case 1: //quest in progress
			
			if (_has_hat)
			{
				MakeTextBox("Oh!");
				MakeTextBox("Belle would you be a dear\nand hand me over my hat?")
				global.quest_status[? "QuestHat"] = 2;
				with(obj_freak_quest)
				{
					sprite_index = spr_freak_hat;
				}
				
				with(obj_hat)
				{
					instance_destroy();
				}
				
				global.instance_lifted = noone;
				
				with(obj_belle)
				{
					sprite_idle = spr_belle;
					sprite_run = spr_belle_run;
				}
			}
			else
			{
				MakeTextBox("The man mumbles to himself\npaying no attention to you",1)
				MakeTextBox("I wonder...");
				MakeTextBox("Was it in front of one of\nthe trees?");
			}
			
		break;
		
		case 2: //quest ended
			MakeTextBox("What were you expecting?");
		break;
	}
}

function ActivateQuestPriestess()
{
	var _has_sprout = (global.instance_lifted != noone) && (global.instance_lifted.object_index == obj_quest_sprout);
	
	switch (global.quest_status[? "QuestHeart"])
	{
		case 0: //first dialogue
			DisplayDialogue("temple_village_priestess_1");
			global.quest_status[? "QuestHeart"] = 1;
		break;
		
		case 1: //starting quest
			DisplayDialogue("temple_village_priestess_2");
		break;
		
			case 1.1:
				DisplayDialogue("temple_village_priestess_4");
			break;
		
		case 2://ongoing
		
		if (_has_sprout)
		{
			DisplayDialogue("quest_heart_3");
			global.does_player_have_items = true;
			global.player_item_unlocked[ITEM.LIFE_JAR] = true;
			global.player_equiped = ITEM.LIFE_JAR;
			global.player_ammo[ITEM.LIFE_JAR] = 1;
			
			with(global.instance_lifted)
			{
				global.flags[destroy_flag] = true;
				instance_destroy();
			}
				
			global.instance_lifted = noone;
		}
		else
		{
			DisplayDialogue("quest_heart_2");
		}
		break;
		
		case 3:
			if (_has_sprout)
			{
				DisplayDialogue("quest_heart_5");
				global.player_ammo_max[ITEM.LIFE_JAR] += 1;
				global.player_ammo[ITEM.LIFE_JAR] = global.player_ammo_max[ITEM.LIFE_JAR];
				with(global.instance_lifted)
				{
					global.flags[destroy_flag] = true;
					instance_destroy();
				}
				global.instance_lifted = noone;
			}
			else
			{
				DisplayDialogue("quest_heart_4");
			}
		break;
	}
}