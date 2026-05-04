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
