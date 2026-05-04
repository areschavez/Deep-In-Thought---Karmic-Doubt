//set up text
function SetUpText(_font = fnt_karm,_halign = fa_left,_valign = fa_top,_color= COLOR_PURPLE_DARK,_alpha = 1)
{
	draw_set_font(_font);
	draw_set_halign(_halign);
	draw_set_valign(_valign);
	draw_set_colour(_color);
	draw_set_alpha(_alpha);
}

//make textboxes
function MakeTextBox(_text_message,_background=0,_responses = [-1])
{
	var _object;
	if (instance_exists(obj_text))
	{
		_object = obj_text_queue;
	}
	else
	{
		_object = obj_text;
	}
	
	with (instance_create_layer(0,0,"Instances",_object))
	{
		text_message = _text_message;
		background = _background;
		
		if (instance_exists(other))
		{
			origin_instance = other.id;
		}
		else
		{
			origin_instance = noone;
		}
		
		
		//responses
		if (_responses[0] != -1)
		{
			responses = [];
			array_copy(responses,0,_responses,0,array_length(_responses));
			
			for (var i = 0;i < array_length(responses);i++)
			{
				var _marker_position = string_pos(":",responses[i]);
				response_script[i] = string_copy(responses[i],1,_marker_position-1);
				response_script[i] = string(response_script[i]);
				responses[i] = string_delete(responses[i],1,_marker_position);
				breakpoint = 10;
			}
		}
		else
		{
			responses = [-1];
			response_script = [-1];
		}
	}
	
	with(obj_belle)
	{
		if (player_state != PlayerStateLocked)
		{
			last_state = player_state;
			player_state = PlayerStateLocked;
		}
	}
}

//game dialogue
function DisplayDialogue(_dialogue_id)
{
	switch(_dialogue_id)
	{
		case "0":
			//do nothing
		break;
		
		//first cutscene
		case "story_1":
			MakeTextBox("Very long ago, there was\na dragon...",2);
			MakeTextBox("A being so full of\npower, greed and cowardice...",2);
			MakeTextBox("The world resonated with\nher twisted heart...",2);
			MakeTextBox("The neighbour feared the\nother more than that which...",2);
			MakeTextBox("Harmed them....",2);
			MakeTextBox("However",2);
			MakeTextBox("She grew tired, and fell\nasleep",2);
			MakeTextBox("And slept.",2);
			MakeTextBox("For so, so long.",2);
			MakeTextBox("She dreamt us over the\nold world.",2);
			MakeTextBox("We don't know what will\nhappen if she were...",2);
			MakeTextBox("To ever wake up.",2);
			is_story_over = true;
		break;
		
		
		//test dialogue
		case "test_npc_1":
			MakeTextBox("Hi! this textbox will show\ndialogue from an npc",0);
			MakeTextBox("(This is an internal\nmonologue)",1);
			MakeTextBox("This is a message from\nthe game!",2);
			
			interact.entity_interact_arguments = ["test_npc_2"];
		break;
		
		case "test_npc_2":
			MakeTextBox("Very well, this box should\nappear after talking once",0);
			MakeTextBox("Now we'll test how options\nwork!",0);
			MakeTextBox("Green or Blue?",0,
			[
				_dialogue_id+"_1:Green",
				_dialogue_id+"_2:Blue"
			]);
		break;
		
			case "test_npc_2_1":
				MakeTextBox("So it snew?.",0);
				interact.entity_interact_arguments = [_dialogue_id];
			break;
			
			case "test_npc_2_2":
				MakeTextBox("So it didn't snow?.",0);
				interact.entity_interact_arguments = ["test_npc_2_3"];
			break;
			
			case "test_npc_2_3":
				MakeTextBox("(He's struggling to stand.)",1);
				interact.entity_interact_arguments = [_dialogue_id];
			break;
			
			
		//temple village
		//old man
		case "temple_village_old_man_1":
			MakeTextBox("Oh!\nBelle...");
			MakeTextBox("You finally came out!...");
			MakeTextBox("Your hair has gotten so\nlong...");
			interact.entity_interact_arguments = ["temple_village_old_man_2"];
		break;
		
		case "temple_village_old_man_2":
			MakeTextBox("It's good to see you\ndear...");
			MakeTextBox("Would you like to stay\nover for some tea?",0,
			[
				_dialogue_id+"_1:Sure",
				"0:I can't right now."
			]);
		break;
		
			case "temple_village_old_man_2_1":
				MakeTextBox("(Just barely....)",1);
				MakeTextBox("(You feel some calm)",1);
				global.belle_health = global.belle_max_health;
			break;
		
		//priestess
		case "temple_village_priestess_1":
			MakeTextBox("...!");
			MakeTextBox("I can't believe it...");
			MakeTextBox("It really is you belle...");
			MakeTextBox("Welcome back.");
			MakeTextBox("(Her lips couldn't decide\nwhether to smile...)",1);
			MakeTextBox("(...or to purse)",1);
		break;
		
		case "temple_village_priestess_2":
			MakeTextBox("I know it's just too\nsoon...");
			MakeTextBox("But there is something I\nlost just after your-");
			MakeTextBox("(She's fidgeting...)",1);
			MakeTextBox("(Her house smells bad...)",1);
			MakeTextBox("(Those photos...)",1);
			
			interact.entity_interact_script = DisplayDialogue;
			MakeTextBox("-do you think you could\nhelp me?",0,
			[
				"quest_heart_1:Alright",
				"temple_village_priestess_3:I'm busy."
			]);
			
		break;
		
		case "temple_village_priestess_3":
			interact.entity_interact_script = ActivateQuestPriestess;
			interact.entity_interact_arguments = [-1];
			global.quest_status[? "QuestHeart"] = 1.1;
			MakeTextBox("It's all good dear...");
		break;
		
		case "temple_village_priestess_4":
			MakeTextBox("Belle dear...");
			MakeTextBox("I still must ask.");
			interact.entity_interact_script = DisplayDialogue;
			MakeTextBox("Do you think you could\nhelp me?",0,
			[
				"quest_heart_1:Alright",
				"temple_village_priestess_3:Still busy."
			]);
		break;
		
		case "quest_heart_1":
			interact.entity_interact_script = ActivateQuestPriestess;
			interact.entity_interact_arguments = [-1];
			global.quest_status[? "QuestHeart"] = 2;
			MakeTextBox("Thank you so much belle...");
		break;
		
		case "quest_heart_2":
			MakeTextBox("As far as I can\nremember...");
			MakeTextBox("It doesn't grow that\nfar into the temple.");
		break;
		
		case "quest_heart_3":
			MakeTextBox("Oh!");
			MakeTextBox("You have the sprout!");
			MakeTextBox("Thank you so much belle...");
			MakeTextBox("With this sprout, in time...");
			MakeTextBox("I'll be able to\ngather it's sap.");
			MakeTextBox("..?");
			MakeTextBox("You want one of my\nsap bottles?");
			MakeTextBox("Hmm...");
			MakeTextBox("Very well!");
			MakeTextBox("A bottle for a sprout.");
			global.quest_status[? "QuestHeart"] = 3;
		break;
		
		case "quest_heart_4":
			MakeTextBox("If you find any other\nsprouts...");
			MakeTextBox("Bring them to me!");
		break;
		
		case "quest_heart_5":
			MakeTextBox("Here you go!");
		break;
		
		//save point flavor text
		case "save":
			SaveGame();
			MakeTextBox("Then it was saved.",2);
		break;
		
		case "savepoint_temple_home":
			MakeTextBox("(This place....)",1);
			MakeTextBox("(Will I miss this place?)",1);
			MakeTextBox("Save progress?",2,["save:Save","0:Go Back"]);
		break;
		
		case "savepoint_temple_maze_1":
			MakeTextBox("(The stark echoes of the\ngold coins falling...)",1);
			MakeTextBox("(What will it be like\nwithout it?)",1);
			MakeTextBox("Save progress?",2,["save:Save","0:Go Back"]);
		break;
		
		case "savepoint_temple_maze_5":
			MakeTextBox("(Loathsome things...)",1);
			MakeTextBox("(How far can she see?)",1);
			MakeTextBox("Save progress?",2,["save:Save","0:Go Back"]);
		break;
	}
}