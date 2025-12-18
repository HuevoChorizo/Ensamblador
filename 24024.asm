leer_notas:
	PUSH(r1)
	PUSH(r31)
	or r31, r30, r0

	ld r10, r31, 8; r10 Puntero Eslabón

	or r20, r0, r0; r20 Media
	or r15, r0, r0; r15 Contador

loop_leer_notas:

	ld   r11, r10, 0; r11 IdProf
	cmp  r17, r11, -1; Es IDprof == -1?
	bb1  eq, r17, done_loop_leer_notas; Si sí, salimos
	;Si  no:
	ld   r12, r10, 4; r12 nota
	addu r20, r20, r12; Media += nota
	addu r15, r15, 1; Contador++
	ld   r10, r10, 8; Puntero Eslabón = Siguiente Puntero Eslabón
	br   loop_leer_notas

done_loop_leer_notas:

	cmp  r17, r15, 0; Hemos tenido 0 notas?
	bb1  eq, r17, done_div_leer_notas; Si sí, saltamos división
	;Si  no:
	divu r20, r20, r15; Media = Media/Contador

done_div_leer_notas:

	or r29, r20, r0; Guardamos valor de retorno

	or r30, r31, r0; Destruimos pila local

	POP(r31)
	POP(r1)
	jmp(r1)



