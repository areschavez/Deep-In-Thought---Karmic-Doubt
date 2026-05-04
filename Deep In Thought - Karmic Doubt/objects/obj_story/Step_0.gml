if(!is_story_over) && (!instance_exists(obj_transition))
{
	script_execute_ext(DisplayDialogue,["story_1"]);
}else
{
	
	if(!instance_exists(obj_text))&&(!instance_exists(obj_text_queue))
	{
		RoomTransition(TRANSITION_TYPE.FADE,rm_temple_home);
	}

}