event_inherited();

enemy_state = ENEMY_STATE.WANDER;

//sprite
sprite_move = spr_spirit;
sprite_attack = spr_spirit;
sprite_die = spr_spirit_die;
sprite_hurt = spr_spirit_hurt;

//script
enemy_script[ENEMY_STATE.WANDER] = SpiritWander;
enemy_script[ENEMY_STATE.CHASE] = SpiritChase;
enemy_script[ENEMY_STATE.ATTACK] = -1
enemy_script[ENEMY_STATE.HURT] = MaskHurt;
enemy_script[ENEMY_STATE.DIE] = MaskDie;

//
entity_drop_list = choose
(
	[obj_coin],
	[obj_coin,obj_coin],
	[obj_arrow_drop,obj_arrow_drop,obj_arrow_drop],
	[obj_arrow_drop],
	[obj_arrow_drop,obj_arrow_drop],
	[-1]
);