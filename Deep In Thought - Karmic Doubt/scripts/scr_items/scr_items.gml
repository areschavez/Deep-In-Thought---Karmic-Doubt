//drop items
function DropItems(_x,_y,_items)
{

	var _total_items_array = array_length(_items);
	var _total_items = _total_items_array;
	
	
	for (var i = 0; i < _total_items_array; i++)
	{
		if (_items[i] == -1)
		{
			_total_items--;
		}
	}
	
	if (_total_items > 1)
	{
			
		var _angle_per_item = 360/_total_items;
		var _angle = random(360);
		
		for (var i = 0; i < _total_items; i++)
		{
			if(_items[i] != -1)
			{
				with (instance_create_layer(_x,_y,"Instances",_items[i]))
				{
					direction = _angle;
					fragment_speed = 0.75 + (_total_items * 0.1) + random(0.1);
				}
			}
			_angle += _angle_per_item;
		}
	}
	else
	{
		if(_items[0] != -1)
		{	
			instance_create_layer(_x,_y,"Instances",_items[0]);	
		}
	}
}

function SetDrops(_max_items = 0,_item_list)
{	
	for (var i = 0 ; i < _max_items; i++)
	{
		entity_drop_list[i] = DropList(_item_list);
	}
}

function DropList(_list_type)
{
	switch (_list_type)
	{
		default:
		return -1;
		
		case "temple_gold_stash":
		return choose(obj_coin,-1,-1,-1);
		
		case "temple_statue":
		return choose(obj_coin,obj_arrow_drop,obj_arrow_drop);
		
		case "temple_statue_delilah":
		return choose(obj_coin,obj_coin,obj_arrow_drop,obj_arrow_drop,obj_bomb_drop);
		
		case "dragon_eye":
		return choose(obj_arrow_drop,-1);
		
		case "demon":
		return choose(obj_coin,obj_coin,obj_life_jar_drop,-1);
	}
}

//collect
function CollectCoins(_amount)
{
	global.belle_coins += _amount;
}

function CollectAmmo(_array)
{
	//_array = [type,amount]
	global.player_ammo[_array[0]] = min(global.player_ammo_max[_array[0]],global.player_ammo[_array[0]]+1);
	
	if (!global.does_player_have_items)
	{
		global.does_player_have_items = true;
	}
	
	if (!global.player_item_unlocked[_array[0]])
	{
		global.player_item_unlocked[_array[0]] = true;
	}
}

//use items
function UseItemBomb()
{
	if (global.player_ammo[ITEM.BOMB] > 0) && (global.instance_lifted == noone)
	{
		global.player_ammo[ITEM.BOMB]--;
		var _bomb = instance_create_layer(x,y,"Instances",obj_bomb);
		ActivateLiftable(_bomb);
	}
}

function UseItemBow()
{
	if (global.player_ammo[ITEM.BOW] > 0) && (global.instance_lifted == noone)
	{
		global.player_ammo[ITEM.BOW]--;
		ActOutAnimation(spr_belle_bow,PlayerFireArrow);
	}
}

function UseItemHook()
{
	player_state = PlayerStateHook;
	local_frame = 0;
}

function UseItemLifeJar()
{
	if (global.player_ammo[ITEM.LIFE_JAR] > 0) && (global.instance_lifted == noone) 
	{
		if (global.belle_health != global.belle_max_health)
		{
			global.player_ammo[ITEM.LIFE_JAR]--;
			global.belle_health += min(1,global.belle_max_health-global.belle_health);
			//ActOutAnimation(spr_belle_life_jar,PlayerDrinkLifeJar);
		}
		else
		{
			MakeTextBox("(I'm good)",1);
		}
	}
}

//chests
function OpenChest(_flag)
{
	switch(_flag)
	{
		case FLAGS.CHEST_ARROWS:
			if (global.flags[_flag] == false)
			{
				interact.image_index = 1;
				MakeTextBox("You got a bow!",2)
				MakeTextBox("Cycle through items with\n'A' and 'S'.",2)
				MakeTextBox("Fire arrows with 'C'.",2)
				global.does_player_have_items = true;
				global.player_item_unlocked[ITEM.BOW] = true;
				global.player_equiped = ITEM.BOW;
				global.player_ammo[ITEM.BOW] = 5;
				global.flags[_flag] = true;
			}
			else
			{
				MakeTextBox("(Empty...)",1);
			}
		break;
		
		case FLAGS.CHEST_HEART_PIECE_1:
			if (global.flags[_flag] == false)
			{
				interact.image_index = 1;
				MakeTextBox("You found a Life Container!",2);
				global.belle_max_health += 1;
				global.belle_health += 1;
				global.flags[_flag] = true;
			}
			else
			{
				MakeTextBox("(Empty...)",1);
			}
		break;
		
		case FLAGS.CHEST_DRAGON_SCALE_1:
			if (global.flags[_flag] == false)
			{
				interact.image_index = 1;
				MakeTextBox("You found a Dragon Scale!",2);
				MakeTextBox("Your damage is increased.",2);
				global.belle_attack += 3;
				global.flags[_flag] = true;
			}
			else
			{
				MakeTextBox("(Empty...)",1);
			}
		break;
	}
}

//
function PurchaseItem(_item,_amount,_cost)
{
	//
	if (global.belle_coins >= _cost)
	{
		global.does_player_have_items = true;
		global.player_item_unlocked[_item] = true;
		global.player_ammo[_item] += _amount;
		global.belle_coins -= _cost;
		global.player_equiped = _item;
		instance_destroy(interact);
		
		var _description = "";
		
		switch(_item)
		{
			case ITEM.BOMB:
				_description = "Got Bombs!\nPress C to use";
			break;
			case ITEM.BOW:
				_description = "Got a Bow!\nPress C to use";
			break;
			case ITEM.HOOK:
				_description = "Got a Hook!\nPress C to use";
			break;
			default:
				_description = "Got Nothing?\nPress _ to ";
			break;
		}
		
		MakeTextBox(_description,2);
	}
	else
	{
		MakeTextBox("Not enough.",2);
	}
}