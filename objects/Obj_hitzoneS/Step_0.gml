if (keyboard_check_pressed(ord(key))) {//verificar se a tecla foi apertada
    var note = instance_place(x, y-20, Obj_note);//verificar onde as notas tao saindo
    
    if (note != noone) { //verifica se tem uma nota
        
        var ex_type = 2;//tipo da tecla
        if (note.note_type == ex_type) {//verifica se é o mesmo tipo
            with (note) instance_destroy();//se clicar no tempo ele some e ganha 10 pontos
            global.points += 10;

            var alvo = noone;//variavel vazia
            with (Obj_saco) {//se ele tiver com o saco vai tira o vazio e passa o id
                if (alvo == noone) alvo = id;
            }
            if (alvo != noone) {//se ele nao ta vazio ele ta com o id
                with (alvo) instance_destroy();//com o id ele destroy o ultimo q nasceu
            }

            if (Obj_Control) score += 10;
        }
    }
} //comando para verificar se é a nota certa( MT DIFÍCIL)
