
RANGO_MATRIZ_COL:
        PUSH(r1)
        PUSH(r31)
        or r31, r30, r0

        or r10, r0, r0; r10 Contador (será variable local)

        loop1_RANGO_MATRIZ_COL:
                ld r14, r31, 16 ;r14 numero columnas (los cargamos cada bucle xq puede haber sido sobreescrito)
                cmp r11, r10, r14; Hemos hechos todas las iteraciones? (r10==r14?)
                bb1 eq, r11, done_loop1_RANGO_MATRIZ_COL ;Si sí, salimos
                ;Si no:

                PUSH(r10) ;Guardamos Variable Local
                subu r30, r30, 4; Reservamos el espacio para la primera devolución
        

                ld r15, r31, 20; r15 numero filas (los cargamos cada bucle xq puede haber sido sobreescrito)

                ld r13, r31, 12; r13 puntero primera fila matriz (se carga cada vez, arg)

                or r11, r0, r0; r11 contador de filas miradas (no importa pasado este bucle, no necesita variable local)
                
                mulu r20, r10, 4; r20 Offset en cada fila

                loop2_RANGO_MATRIZ_COL: ;Crear columna en stack
                        
                        cmp r25, r11, r15; Hemos hecho todas las iteraciones? (r11 == r15?)
                        bb1 eq, r25, done_loop2_RANGO_MATRIZ_COL ;Si sí, hemos terminado de poblar el stack
                        ;Si no:

                        ld r18, r13, r20; r18 Valor 32 bits de la columna 

                        PUSH(r18); Poblamos el stack con los valores

                        ld r13, r13, 4;Avanzamos puntero
                        addu r11, r11, 1; Avanzamos contador filas
                        br loop2_RANGO_MATRIZ_COL

                done_loop2_RANGO_MATRIZ_COL:
                
                PUSH(r14); Pasamos arg n

                mulu r20, r14, 4; Offset desde r30 (cabeza stack) que tenemos la columna cargada
                addu r20, r30, r20; Posición donde tenemos cargada la columna
                PUSH(r20); Pasamos arg columna
                
                bsr obtener_min_vector
                
                st r29, r31, -4; Escribimos en la variable local 2 el retorno de obtener_min_vector

                bsr obtener_max_vector

                ld r10, r31, -4; Restauramos numero de iteraciones y no se van a perder hasta qe vuelvan a ser guardados

                mulu r20, r10, 8; Offset respecto a rangocol
                ld r11, r31, 0; r11 = rangocol
                addu r11, r11, r20; r11 = fila que tenemos que escribir

                ld r12, r31, -8; Cargamos segunda variable local (el mínimo de esta columna)
                st r12, r11, 0; Escribimos el mínimo (primer valor de esa fila)

                st r29, r11, 4; Escribimos el máximo (segundo valor de esta fila)

                or r30, r31, r0; obviamos variables locales (no se necesitan entre iteraciones) y argumentos (no se necesitan entre iteraciones)

                br loop1_RANGO_MATRIZ_COL
        
        done_loop1_RANGO_MATRIZ_COL:
        
        ; No hace falta destruir el marco de pila local, dado que ya lo hacemos al final de cada iteración
        POP(r31)
        POP(r1)
        jmp(r1)
