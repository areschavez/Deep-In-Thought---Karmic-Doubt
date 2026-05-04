//lifting
function ActivateLiftable (_id)
{
	if (global.instance_lifted == noone)
	{
		ActOutAnimation(spr_belle_lift);
		
		sprite_idle = spr_belle_carry;
		sprite_run = spr_belle_carry_run;
		
		global.instance_lifted = _id;
		with(global.instance_lifted)
		{
			is_lifted = true;
			persistent = true;
		}
	}
}

//on hit
function OnHitDestroy()
{
	instance_destroy();
}

function OnHitSolid()
{
	flash = 0.5;
	
}

function OnHitHookMiss()
{
}