///oCamera Create Event
/*This object represents the camera.*/
//This event is responsible for setting the camera shake variables.

//Horizontal shake
xShake = 0;//Current x offset applied to the camera.
xShakeDir = 0;//Angle of the shake wobble.
xShakeDirSpd = 45;//How fast the wobble angle turns each step (degrees).
xShakeAmount = 0;//Current shake strength in pixels. Set by screen_shake().
xShakeAmountSpd = 1/4;//How much the shake strength shrinks each step.

//Vertical shake
yShake = 0;
yShakeDir = 0;
yShakeDirSpd = 60;
yShakeAmount = 0;
yShakeAmountSpd = 1/4;