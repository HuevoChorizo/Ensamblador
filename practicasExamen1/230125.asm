
PUSH:	MACRO(reg)
        subu r30, r30, 4
        st reg, r30, r0	
ENDMACRO



; Saca el contenido de la cima de la pila y lo mete en un registro
POP:	MACRO(reg)
        ld reg, r30, r0
        addu r30, r30, 4
ENDMACRO

LEA:    MACRO  (reg, ETIQ)
        or     reg, r0,  low(ETIQ)
        or.u   reg, reg, high(ETIQ)
ENDMACRO

org 500
p: data 20, 1, 0, 15, 0, 2, 40, 2, 1, 14, 1, 1, 7, -1, -1

TEST:
        or r1,r0,1000
        st r1,r1,0
        ld r1,r1,0
        stop

INIT:

        or r30, r0, 8000
        or r5, r0, 1000
        PUSH(r5)
        or r5, r0, 1200
        PUSH(r5)
        or r5, r0, 5
        PUSH(r5)
        LEA(r5,p)
        PUSH(r5)
        bsr diagonales

        stop
        
org 2000
diagonales:

	PUSH(r1)
	PUSH(r31)
	or r31, r30, r0

	ld r10, r31, 12; r10 = n

	addu r11, r10, r10; r11 = 2n

	mulu r12, r11, 4; r12 bits a resevar = 2n * 4

	;subu r30, r30, r12; reservamos 2n espacios de memoria local LO HACE PUSH POR NOSOTROS

	;INICIALIZANDO VARIABLES LOCALES A 0
	or r13, r0, r0
	limpieza:
                ; Si hemos hecho 2n pushes
	        cmp r14, r13, r11
	        bb1 eq, r14, doneLimpieza ;terminamos
                ; Si no
                PUSH(r0)
                addu r13, r13, 1
	        br limpieza
	doneLimpieza:
        
        subu r20, r10, 1; r20 = n-1, para comprobaciones
        ld r13, r31, 8 ; r13 = p
        bucleRecibirValores:

                ld r15, r13, 4 ; r15 = p[i].fila
                cmp r17, r15, -1
                bb1 eq, r17, doneBucleRecibirvalores ; Si fila -1, salimos
                ;Si no
                ld r14, r13, 0 ; r14 = p[i].elemento
                ld r16, r13, 8 ; r16 = p[i].columna

                ;COMPROBACIONPRIMERA
                ;Está en primera diagonal?
                cmp r17, r15, r16
                bb1 ne, r17, comprobacionSegunda ;Si no, salimos
                ;Si sí
                mulu r17, r15, 4 ; Desplazamiento de r30

                st r14, r30, r17 ; Almacenado en DiagPrincipal


                comprobacionSegunda:

                addu r18, r15, r16
                cmp r17, r18, r20
                bb1 ne, r17, postIteracionRecibirValores ;Si no, salimos
                ;Si sí
                addu r17, r15, r10 ; Numero de elementos
                mulu r17, r17, 4 ; Desplazamiento de r30

                st r14, r30, r17

                postIteracionRecibirValores:

                addu r13, r13, 12
                br bucleRecibirValores

        
        doneBucleRecibirvalores:

        addu r13, r11, r11; r13 = 4n 

        ld r25, r31, 16
        or r20, r0, r0

        rellenarPpal:

                cmp r17, r20, r13
                bb1 eq, r17, terminadoRellenarPpal
                
                POP(r15) ; ELEMENTO CABEZA

                st r15, r25, r20
                addu r20, r20, 4
                br rellenarPpal

        terminadoRellenarPpal:


        ld r25, r31, 20
        or r20, r0, r0
        rellenarSec:

                cmp r17, r20, r13
                bb1 eq, r17, terminadoSec
                
                POP(r15) ; ELEMENTO CABEZA

                st r15, r25, r20
                addu r20, r20, 4
                br rellenarSec

        terminadoSec:

        or r30, r31, r0
        POP(r31)
        POP(r1)
        jmp(r1)

