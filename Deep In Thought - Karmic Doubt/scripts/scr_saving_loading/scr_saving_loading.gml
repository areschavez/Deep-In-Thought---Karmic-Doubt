function SaveGame()
{
	//create save map
	var _map = ds_map_create();
	
	_map[? "room"] = room;
	_map[? "belle_x"] = obj_belle.x;//change to terciaries if sumth happens lol
	_map[? "belle_y"] = obj_belle.y;
	
	_map[? "belle_max_health"] = global.belle_max_health;
	_map[? "belle_health"] = global.belle_health;
	_map[? "belle_attack"] = global.belle_attack;
	_map[? "belle_knockback"] = global.belle_knockback;
	_map[? "belle_coins"] = global.belle_coins;
	
	_map[? "does_player_have_items"] = global.does_player_have_items;
	_map[? "player_equiped"] = global.player_equiped;
	_map[? "player_ammo"] = global.player_ammo;
	_map[? "player_ammo_max"] = global.player_ammo_max;
	_map[? "player_item_unlocked"] = global.player_item_unlocked;
	
	_map[? "flags"] = global.flags;
	
	_map[? "target_x"] = global.target_x;
	_map[? "target_y"] = global.target_y;
	
	//ds maps
	var _quest_map = ds_map_create();
	ds_map_copy(_quest_map,global.quest_status);
	ds_map_add_map(_map,"quest_status",_quest_map);
	
	
	
	//save data to string
	var _string = json_encode(_map);
	
	SaveStringToFile("save" + string(global.game_save_slot)+".sav",_string);
	show_debug_message(_string);
	
	//release memory
	ds_map_destroy(_map);
	show_debug_message("gamesaved");
}

function SaveStringToFile(_filename,_string)
{
	var _buffer = buffer_create(string_byte_length(_string) + 1, buffer_fixed, 1);
	buffer_write(_buffer,buffer_string,_string);
	buffer_save(_buffer,_filename);
	buffer_delete(_buffer);
}

function LoadStringFromFile(_filename)
{
	var _buffer = buffer_load(_filename);
	var _string = buffer_read(_buffer,buffer_string);
	
	buffer_delete(_buffer);
	
	var _json = json_decode(_string);
	
	return _json;
}

function LoadGame(_slot)
{
	global.game_save_slot = _slot;
	var _file = "save" + string(global.game_save_slot)+".sav";
	
	if (file_exists(_file))
	{
		var _json = LoadStringFromFile(_file);
		
		global.belle_max_health = _json[? "belle_max_health"];
		global.belle_health = _json[? "belle_health"];
		global.belle_attack = _json[? "belle_attack"];
		global.belle_knockback = _json[? "belle_knockback"];
		global.belle_coins = _json[? "belle_coins"];
		
		global.does_player_have_items = _json[? "does_player_have_items"];
		global.player_equiped = _json[? "player_equiped"];
		
		global.target_x =  _json[? "belle_x"];
		global.target_y =  _json[? "belle_y"];
		
		//list to arrays
		for (var i = 0; i < ITEM.TYPE_COUNT; i++)
		{
			global.player_item_unlocked[i] = _json[? "player_item_unlocked"][| i];
			global.player_ammo_max[i] = _json[? "player_ammo_max"][| i];
			global.player_ammo[i] = _json[? "player_ammo"][| i];
		}
		
		for (var i = 0; i < FLAGS.FLAG_COUNT; i++)
		{
			global.flags[i] = _json[? "flags"][| i];
		}
		
		//quest data
		ds_map_copy(global.quest_status,_json[? "quest_status"]);
		
		//set room
		RoomTransition(TRANSITION_TYPE.SLIDE,_json[? "room"]);
		ds_map_destroy(_json);
		
		return true;
	}
	else
	{
		if (room != rm_title)
		{
			MakeTextBox("But there was nothing to load",2);
		}
		show_debug_message("no save in slot");
		return false;
	}
}

function RoomToAreaName(_room)
{
	switch (_room)
	{
		case rm_temple_home:
		return "Temple: Home";
		
		case rm_temple_maze_1:
		return "Temple: Border";
		
		case rm_temple_maze_5:
		return "Temple: Respite";
		
		default:
		return "???: Unknown";
	}
}