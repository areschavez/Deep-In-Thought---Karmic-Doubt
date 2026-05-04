event_inherited();

enemy_state = ENEMY_STATE.WANDER;

//sprite
sprite_move = spr_mask;
sprite_attack = spr_mask_attack;
sprite_die = spr_mask_die;
sprite_hurt = spr_mask_hurt;

//script
enemy_script[ENEMY_STATE.WANDER] = MaskWander;
enemy_script[ENEMY_STATE.CHASE] = MaskChase;
enemy_script[ENEMY_STATE.ATTACK] = MaskAttack;
enemy_script[ENEMY_STATE.HURT] = MaskHurt;
enemy_script[ENEMY_STATE.DIE] = MaskDie;

//
entity_drop_list = choose
(
	[obj_coin],
	[obj_coin,obj_coin],
	[obj_bomb_drop],
	[obj_arrow_drop],
	[obj_arrow_drop,obj_arrow_drop],
	-1,
	-1
);