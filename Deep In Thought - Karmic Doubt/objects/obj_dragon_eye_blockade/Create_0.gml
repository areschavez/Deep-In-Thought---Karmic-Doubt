event_inherited();

enemy_state = ENEMY_STATE.IDLE;

//sprites

sprite_idle = spr_dragon_eye;
sprite_invulnerable = spr_dragon_eye_closed;
sprite_die = spr_dragon_eye_die;

//
enemy_script[ENEMY_STATE.IDLE] = DragonEyeIdle;
enemy_script[ENEMY_STATE.INVULNERABLE] = DragonEyeInvulnerable;
enemy_script[ENEMY_STATE.DIE] = EnemyDie;
enemy_script[ENEMY_STATE.HURT] = DragonEyeHurt;


if (global.flags[destroy_flag] == true)
{
	entity_fragment_count = 0;
	entity_drop_list = -1;
	instance_destroy();
}