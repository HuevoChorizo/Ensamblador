n_ocurrencia: ; n_ocurrencias(str,patron)
	PUSH(r1)
	PUSH(r31)
	or r31, r30, r0
	
	PUSH(r0); Variable local contador
	ld r10, r31, 8
	PUSH(r10); Argumento para strstr: str
	ld r10, r31, 12
	PUSH(r10); Argumento para strstr: patron

	loop_n_ocurrencia:
		
		bsr strstr

		cmp r7, r29, -1; No encontramos más?
		bb1 eq, r7, done_loop_n_ocurrencia; Si no, salimos
		;Si sí

		ld r10, r31, -4; r10 = Variable local contador
		addu r10, r10, 1; contador++
		st r10, r31, -4; Guardamos variable local
		
		ld r10, r31, -8; r10 = Puntero str
		addu r10, r10, r29; Desplazo el puntero de la string por el desplazamiento relativo devuelto
		st r10, r31, -8; Guardamos argumento para siguiente iteración str desplazada

		br loop_n_ocurrencia
	
	done_loop_n_ocurrencia:

	addu r30, r30, 8; Olvidamos argumentos del stack

	POP(r29)
	POP(r31)
	POP(r1)
	jmp(r1)


ocurrencias: ;ocurrencias(Tabla,Patron)
	PUSH(r1)
	PUSH(r31)
	or r31, r30, r0

	PUSH(r0); Variable local: Contador

	loop_ocurrencias:
		
		ld r10, r31, -4; r10 = Contador

		mulu r11, r10, 8; r11 = Offset de fila[i]
		addu r12, r11, 4; r12 = Offset de str de fila[i]

		ld r15, r31, 8; r15 = Puntero del inicio de la tabla

		ld r14, r15, r12; r14 = str* de fila[i]

		cmp r7, r14, 0; Estamos al finla de la tabla?
		bb1 eq, r7, done_loop_ocurrencias; Si sí, salimos
		;Si no:

		ld r20, r31, 12; r20 = patron
		PUSH(r20); Pushear argumento 1
		PUSH(r14); Pushear argumento 2

		bsr n_ocurrencia

		addu r30, r30, 8; Olvidar argumentos
		
		ld r10, r31, -4; r10 = Contador

		mulu r11, r10, 8; r11 = Offset de fila[i]

		ld r15, r31, 8; r15 = Puntero del inicio de la tabla

		st r29, r15, r11; Escribo el retorno de n_ocurrencias en su fila

		addu r10, r10, 1; Aumento el contador de filas

		st, r10, r31, -4; Lo guardo

		br loop_ocurrencias
	
	done_loop_ocurrencias:
	
	or r30, r31, r0; Destruir pila local

	POP(r31)
	POP(r1)
	jmp(r1)

