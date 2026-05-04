/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

image_index = 7;

entity_collision = true;
visible=false;

if (global.quest_status[? "QuestHeart"] >= 2) && (!global.flags[destroy_flag])
{
	entity_collision = false;
	visible=true;
}