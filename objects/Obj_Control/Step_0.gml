spawn_timer++;


if (spawn_timer>=spawn_delay) {
	spawn_timer=0;
	
	var note_type = irandom_range(1,3);
	
	var note_x = 0; 
	
	if (note_type==1) {
		note_x=200;
	}
	if (note_type==2) {
	note_x=300;
	}
	if (note_type==3){
		note_x=400;
	}
	
	var note= instance_create_layer(note_x,0,"Instances",Obj_note);
	
	if (note_type==1) note.sprite_index=A;
	if (note_type==2) note.sprite_index=S;
	if (note_type==3) note.sprite_index=D;
	
	note.note_type=note_type;
}