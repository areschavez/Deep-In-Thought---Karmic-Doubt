//initialize
randomise();
global.game_save_slot = 0;

//global variables
//unpause
global.is_game_paused = false;

//text
global.text_speed = 0.75;

//camera
global.instance_camera = instance_create_layer(0,0,layer,obj_camera);
global.target_room = -1;
global.target_x = -1;
global.target_y = -1;
global.target_direction = 0;

//lifting
global.instance_lifted = noone;

//stats
global.belle_max_health = 3;
global.belle_health = global.belle_max_health;
global.belle_attack = 5;
global.belle_knockback = 10;
global.belle_coins = 0;

//create ui
global.instance_ui = instance_create_layer(0,0,layer,obj_ui);



//initialize items
global.does_player_have_items = false;
global.player_equiped = ITEM.BOMB;
global.player_ammo = array_create(ITEM.TYPE_COUNT,-1);
global.player_ammo_max = array_create(ITEM.TYPE_COUNT,-1);
global.player_item_unlocked = array_create(ITEM.TYPE_COUNT, false);

//ammo
global.player_ammo[ITEM.BOMB] = 0;
global.player_ammo[ITEM.BOW] = 0;
global.player_ammo[ITEM.LIFE_JAR] = 0;

//ammo cap
global.player_ammo_max[ITEM.BOMB] = 2;
global.player_ammo_max[ITEM.BOW] = 15;
global.player_ammo_max[ITEM.LIFE_JAR] = 1;

//quests //kinda useless
global.quest_status = ds_map_create();
global.quest_status[? "QuestHat"] = 0;
global.quest_status[? "QuestHeart"] = 0;

//flags
global.flags = array_create(FLAGS.FLAG_COUNT,false);

//set surface
surface_resize(application_surface,RESOLUTION_WIDTH,RESOLUTION_HEIGHT);

//send to start screen
room_goto(ROOM_START);