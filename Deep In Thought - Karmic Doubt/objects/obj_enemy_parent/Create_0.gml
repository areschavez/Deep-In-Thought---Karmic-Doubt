event_inherited();

//basic
enemy_state = ENEMY_STATE.IDLE;
horizontal_speed = 0;
vertical_speed = 0;
x_to = xstart;
y_to = ystart;
enemy_direction = 0;

time_passed = 0;
wait_duration = 60;
wait = 0;

enemy_state_target = enemy_state;
enemy_state_previous = enemy_state;
enemy_state_wait = 0;
enemy_state_wait_duration = 0; 

//aggro
aggro_check = 0;
aggro_check_duration = 5;


//sprites
sprite_move = spr_mask;

//enemy scripts
enemy_script[ENEMY_STATE.IDLE] = -1;
enemy_script[ENEMY_STATE.WANDER] = -1;
enemy_script[ENEMY_STATE.CHASE] = -1;
enemy_script[ENEMY_STATE.ATTACK] = -1;
enemy_script[ENEMY_STATE.HURT] = -1;
enemy_script[ENEMY_STATE.DIE] = -1;
enemy_script[ENEMY_STATE.INVULNERABLE] = -1
enemy_script[ENEMY_STATE.WAIT] = EnemyWait;