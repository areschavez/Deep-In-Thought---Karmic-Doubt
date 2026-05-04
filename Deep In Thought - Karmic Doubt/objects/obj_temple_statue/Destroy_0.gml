/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

with(instance_create_depth(x,y,depth,obj_small_impact))
{
	sprite_index = other.sprite_index;
	impact_damage = global.belle_attack*1.25;
	impact_knockback = global.belle_knockback *1.25;
}