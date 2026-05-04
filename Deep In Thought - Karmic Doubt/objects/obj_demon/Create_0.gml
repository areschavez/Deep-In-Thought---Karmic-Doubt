event_inherited();

enemy_state = ENEMY_STATE.WANDER;

//sprite
sprite_move = spr_demon;
sprite_attack = spr_demon_attack;
sprite_die = spr_demon_die;
sprite_hurt = spr_demon_hurt;

//script
enemy_script[ENEMY_STATE.WANDER] = DemonWander;
enemy_script[ENEMY_STATE.CHASE] = DemonChase;
enemy_script[ENEMY_STATE.ATTACK] = DemonAttack;
enemy_script[ENEMY_STATE.HURT] = DemonHurt;
enemy_script[ENEMY_STATE.DIE] = EnemyDie;
