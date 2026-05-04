switch (type)
{
	case TRANSITION_TYPE.SLIDE:
		draw_set_colour(COLOR_PURPLE_DARK);
		draw_rectangle(0,0,width,percent*center_height,false);
		draw_rectangle(0,height,width,height-(percent*center_height),false);
	break;
	case TRANSITION_TYPE.FADE:
		draw_set_colour(COLOR_PURPLE_DARK);
		draw_set_alpha(percent);
		draw_rectangle(0,0,width,height,false);
	break;
	case TRANSITION_TYPE.PUSH:
		
	break;
	case TRANSITION_TYPE.STAR:
		
	break;
	case TRANSITION_TYPE.WIPE:
		
	break;
}