//
if (ticket == 0)
{
	//you'll have to keep adding variables atp
	//instance_create_layer(0,0,"Instances",obj_text,{text_message,background,responses,origin_instance,response_script})
	//instance_destroy();
	
	
	with(instance_create_layer(0,0,"Instances",obj_text))
	{
		text_message = other.text_message;
		background = other.background;
		responses = other.responses;
		origin_instance = other.origin_instance;
		response_script = other.response_script;
	}
	
	instance_destroy();
}