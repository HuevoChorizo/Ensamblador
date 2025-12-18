
;--------------------------------------MACROS--------------------------------------;


; Pues eso, lee
LEA:    MACRO  (reg, ETIQ)
        or     reg, r0,  low(ETIQ)
        or.u   reg, reg, high(ETIQ)
ENDMACRO


LOAD:   MACRO (reg, ETIQ)
        LEA   (reg, ETIQ)
        ld  reg, reg, r0
ENDMACRO


; Añade el contenido del registro a la cima de la pila
PUSH:	MACRO(reg)
        subu r30, r30, 4
        st reg, r30, r0	
ENDMACRO



; Saca el contenido de la cima de la pila y lo mete en un registro
POP:	MACRO(reg)
        ld reg, r30, r0
        addu r30, r30, 4
ENDMACRO



;--------------------------------------CÓDIGO--------------------------------------;

; Código principal en teoría, de momento se usa para compilar

org 1200
c0: data "\0"
c1: data "W\0"
c2: data "Wa\0"
c3: data "Waa\0"
c4: data "Waaa\0"
c5: data "Waaaa\0"
c6: data "Waaaaa\0"
c7: data "Waaaaaa\0"
c8: data "Waaaaaaa\0"
c9: data "Waaaaaaaa\0"
org 1300
w: data "w"
a: data "a"
org 1400
num: data 0x01

org 2000
INIT:
            or r30, r0, 4000
            br TESTPoneBitA1
            bsr END
TESTLongCad:
            LEA (r30, c0)     
            ;or r29, r0, 0x64      
            bsr LongCad
            or r2, r0, r0
            cmp r11, r29, 0
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c1)     
            bsr LongCad
            cmp r11, r29, 1
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c2)     
            bsr LongCad
            cmp r11, r29, 2
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c3)     
            bsr LongCad
            cmp r11, r29, 3
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c4)     
            bsr LongCad
            cmp r11, r29, 4
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c5)     
            bsr LongCad
            cmp r11, r29, 5
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c6)     
            bsr LongCad
            cmp r11, r29, 6
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c7)     
            bsr LongCad
            cmp r11, r29, 7
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c8)     
            bsr LongCad
            cmp r11, r29, 8
            bb1 ne, r11, END
            addu r2, r2, 1
            LEA (r30, c9)     
            bsr LongCad
            cmp r11, r29, 9
            bb1 ne, r11, END
            addu r2, r2, 1
            bsr END

TESTBuscaCar:
            or r10, r0, 3 ;to
            PUSH(r10)
            or r10, r0, 0 ;from
            PUSH(r10)
            LEA(r10, c2)
            PUSH(r10)
            LOAD(r10, w)
            PUSH(r10)
            bsr BuscaCar
            bsr END
TESTLeeBit:
            or r10, r0, 1
            PUSH(r10)
            LEA(r10, num)
            PUSH(r10)
            bsr LeeBit
            bsr END
TESTPoneBitA1:
            or r10, r0, 1
            PUSH(r10)
            LEA(r10, num)
            PUSH(r10)
            bsr PoneBitA1
            bsr END
END:
            stop




;------------------------------------SUBRUTINAS------------------------------------;

;Debería comentar todas las subrutinas, cuando haga un par más me dedico a ello. 
;++++++LONGITUDCADENA++++++

LongCad:
            PUSH (r1)
            
            or r10, r0, r0
            addu r10, r30, 4
            or r4, r0, r0

BUCCONT:    
            ld.b r6, r10, r4
            cmp r17, r6, 0x00
            bb1 eq, r17, FINLONG 
            addu r4, r4, 1
            br BUCCONT

FINLONG:    
            POP (r1)
            jmp (r1)



;+++++BUSQUEDACARACTER+++++

org 2500
BuscaCar:

            PUSH(r1)
            ld.bu r10, r30, 4       ; r10 = Char
            ld    r11, r30, 8      ; r11 = str*
            ld    r12, r30, 12      ; r12 = from
            ld    r13, r30, 16      ; r13 = to
            or    r9, r11, r0       ; r9  = str*

            addu r11, r11, r12      ; r11 = str[from]*
            subu r12, r13, r12      ; r12 = lenToCheck

            or r13, r0, r0          ; r13 = contador

            buscaCar_loop:

            ; if cont(r13) is ge than max(r12)(from-1) then break.
            cmp r14, r13, r12
            bb1 eq, r14, buscaCar_done

            ld.bu r15, r11, r13
            cmp r14, r15, r10
            bb1 eq, r14, buscaCar_done
            addu r13, r13, 1
            br buscaCar_loop

            buscaCar_done:

            addu r13, r13, r11

            or r29, r13, r0
            POP(r1)
            jmp (r1)



;+++COINCIDENCIACARACTER+++

CoincidenCad:
            PUSH (r1)

            ld r4, r31, 4 
            ld r5, r31, 8
            or r29, r0, r0
BUCLECOINCI:
            ld.bu r7, r4, r29
            ld.bu r8, r5, r29

            cmp r17, r7, r0     
            bb0 be, r17, FINCOINCI 

            cmp r17, r8, r0     
            bb0 be, r17, FINCOINCI

            cmp r17, r7, r8
            bb1 be, r17, FINCOINCI

            addu r29, r29, 1 

            br BUCLECOINCI

FINCOINCI:

            POP (r1)
            jmp (r1)

PoneBitA1: 
            bsr LeeBit ; Checkeamos si es necesario poner el bit a 1
            cmp r7, r29, 1
            bb1 eq, r7, done_PoneBitA1


            PUSH(r1)
            ld r20, r30, 4 ; r20 = dir bitmap
            ld r10, r30, 8 ; r10 = num bit
            
            divu r2, r10, 8 ; r2 =  byte en el que estamos
            mulu r3, r2, 8 ; r3 = offset desde dir bitmap byte en el que estamos
            subu r4, r10, r3 ; r4 = offset desde el byte en el que estamos
            
            ld.b r21, r20, r2 ; Cargamos el byte donde está el bit a mirar

            or r5, r0, 0x80 ; Cargamos 10000000 en r5
            rot r5, r5, r4 ; Rotar a la  derecha (little endian) el offset dentro del bit

            or r21, r21, r5 ; usamos r5 como máscara para settear un bit a 1.

            st.b r21, r20, r2 ; Guardamos el valor alterado

            POP(r1)
done_PoneBitA1:
            jmp(r1)


Comprime:  ;Comprime( texto, comprdo ) ((M=1, N=4))
            PUSH(r1)
            PUSH(r31)
            or r31, r30, r0

            ;1
            ld r20, r31, 8 ; r20 = dir texto
            PUSH(r20) ; Pasamos r20 como argumento a LongCad
            bsr LongCad
            POP(r20) ; Restauramos r20 = dir texto
            
            ;2
            PUSH(r29) ; Variable local 1w con longitud original (para almacenar en los 5 bytes iniciales)
            divu r2, r29, 4
            mulu r2, r2, 4
            PUSH(r2) ;Variable local con la longitud de pilaZona3 ajustada a palabra (para desplazarnos por la pila)
            subu r30, r30, r2 ;reservamos espacio para pilaZona3 (ajustado por exceso a palabra) (inicio = r31-12, final r31 - 12 - longitudPilaZona3 * 4)

            ;3
            PUSH(r0) ; Variable local desplazamiento a lo largo del texto (bits) (inicia en 8*8*M, pero eso va en el apartado 4) 
            PUSH(r0) ; Variable local contador de bytes ya tratados en zona3 (inicia en 8*M, pero eso va en el apartado 4)
            PUSH(r0) ; Variable local numero del bit del campo de bits a modificar (0, 8*M no cuentan)

            ;4
            or r1, r0, 8  ; r1 = 8*M
            or r2, r0, r0 ; r2 = Comprime_loop4 contador (0 inicial)
            or r3, r0, r0 ; r3 = Desplazamiento de bits (0 inicial)
            subu r21, r31, 12 ; r21 = dir pilaZona3

loop4_comprime:
            cmp r7, r1, r2
            bb1 eq, r7, done4_comprime ; Son iguales? (hemos hecho 8 iteraciones?), terminamos
            ;Si no:

            ld r10, r20, r3 ; r10 = Cargamos el caracter del texto con desplazamiento it*8
            st r10, r21, r3 ; Escribimos r10 (caracter del texto con desplazamiento it*8) a r21 (dir pilaZona3) con desplazamiento it*8

            ; Avanzamos iteración
            addu r2, r2, 1
            addu r3, r3, 8
            br loop4_comprime

            ;Actualizamos las variables locales, en el paso 5 se llaman subrutinas

            st r3, r30, 12 ; Almacenamos el desplazamiento (bits) (r3 = 8*8*M al final del bucle)
            st r2, r30,  8 ; Almacenamos el contado de bytes ya tratados (r2 = 8*M al final del bucle) 

done4_comprime:
            ;5
            
            ; Variables pre bucle
            ; r2 = chars procesados en texto pasado
            ; r3 = desplazamiento en bits resultado
            
            ; r20 = dir texto
            ; r21 = dir pilaZona3
            
            ;PUSH(r21); dir pilaZona3
            PUSH(r0) ; Espacio de memoria donde almacenar L
            PUSH(r20); Primer argumento de func (dir texto)
            PUSH(r2) ; Único argumento que cambia (desplazamiento)
            addu r7, r31, 12 
            PUSH(r7) ; Tercer argumento, dir donde almacenar L

loop5_comprime:
            ld r4, r30, 0 ; r4 = longitud texto
            cmp r7, r4, r2
            bb1 eq, r7, done5_comprime ; Son iguales? (hemos terminado con el texto?), terminamos
            ;Si no:

            ld r4, r30, 16 ; r4 = desplazamiento mapa de bits
            addu r4, r4, 1 ; pensamos en el bit de esta iteración, por lo que preincremento para el check
            and r5, r4, 7  ; div entre 8?
            cmp r7, r5, 0
            bb1 ne, r7, noExpandeMapaBits ; Es el bit del mapa bits actual múltiplo de 8? Si no, saltamos
            ;Si si:

            divu r4, r4, 8
            mulu r4, r4, 8

            ld r22, r30, 12 ; r22 = dir comprdo
            subu r9, r9, 5 ; r22+=5 (espacio cabecera)
            subu r9, r9, r4
            st r0, r9, 0

noExpandeMapaBits:

            bsr BuscaMax

            
            addu r21, r30, 28 ; r21 = dir pilaZona3
            ld r6, r30, 24 ; r6 = desplazamiento pilaZona3 (bits)
            cmp r7, r29, 4
            bb1 ge, r7, COMPRIME5_comprime ; Es la coincidencia mayor que 4?, este se comprime
            ;Si no:
            
            ld r20, r31, 8 ; r20 es dir texto
            ld r2, r30, 20 ; r2  es contChartexto
            ld r4, r30, 16 ; r4 = desplazamiento mapa de bits

            ld.b r5, r20, r2
            st.b r5, r21, r6

            addu r6, r6, 1
            addu r20, r20, 1
            addu r4, r4, 1 ; Aumentamos bits Zona bits
            st r4, r30, 16 ; Actualizamos contador zona bits
            st r6, r30, 24 ; Almacenamos el desplazamiento pilaZona3
            st r2, r30, 20 ; Almacenamos el contado de bytes ya tratados

            br nextloop5_comprime

COMPRIME5_comprime:


            ;addu r21, r30, 28 ; r21 = dir pilaZona3
            ;ld r6, r30, 24 ; r6 = desplazamiento pilaZona3 (bits)
            ld r5, r30, 12 ; r5 = *ff
            and r7, r5, 0xFF ; primer byte
            st.b r7, r21, r6 ; escribimos primer byte
            addu r6, r6, 1   ; aumentamos cuenta desplazamiento pilaZona3
            or r9, r0, 8
            rot r7, r5, r9    ; Sacamos el segundo byte desplazando 8 bits a la derecha el numero
            st.b r7, r21, r6 ; lo escribimos
            addu r6, r6, 1   ; Aumentamos cuenta desplazamiento pilaZona3
            st.b r29, r21, r6; escribimos la longitud (el r29 devuelto)
            
            ld r2, r30, 20 ; r2  es contChartexto
            addu r2, r2, r29 ; avanzamos los bytes leidos del texto dado que se han comprimido

            st r6, r30, 24 ; Almacenamos el desplazamiento pilaZona3
            st r2, r30, 20 ; Almacenamos el contado de bytes ya tratados

            ; Sacamos posición a escribir bit de bitmap
            ld r22, r30, 12 ; r9 = dir comprdo
            subu r22, r22, 5 ; r9+=5 (espacio cabecera)
            ld r4, r30, 16 ; r4 = desplazamiento mapa de bits

            PUSH(r4)
            PUSH(r22)
            
            bsr PoneBitA1 ; Ponemos el bit del bitmap a 1

            POP(r22)
            POP(r4)
            addu r4, r4, 1 ; Aumentamos bits Zona bits
            st r4, r30, 16 ; Actualizamos contador zona bits


nextloop5_comprime:
            
            ld r2, r30, 20 ; Cargamos el cont de chars de texto
            st r2, r30, 4  ; Lo escribimos en el argumento de la siguiente iteración buscaMax


            br loop5_comprime

done5_comprime:

            addu r30, r30, 20 ; Olvidamos los 3 argumentos de buscaMax y la dirección para guardar su ff

            ;6
            
            ld r4, r31, -4 ; r4 = longitud texto
            ld r9, r31, 12 ; r9 = dir comprdo
            and r7, r4, 0xFF ; primer byte
            st.b r7, r30, 0 ; escribimos primer byte
            or r2, r0, 8
            rot r7, r4, r2    ; Sacamos el segundo byte desplazando 8 bits a la derecha el numero
            st.b r7, r21, 1 ; lo escribimos

            ;7

            ld r2, r0, 1
            st.b r2, r9, 2

            ;8

            ld r4, r31, 0 ; r4 = longitud mapa bits
            ld r9, r30, 12 ; r9 = dir comprdo
            and r7, r4, 0xFF ; primer byte
            st.b r7, r30, 0 ; escribimos primer byte
            or r2, r0, 8
            rot r7, r4, r2    ; Sacamos el segundo byte desplazando 8 bits a la derecha el numero
            st.b r7, r21, 1 ; lo escribimos

            ;9
            
            ld r5, r31,-4
            or r2, r0, r0
            ld r9, r31, 12 ; r9 = dir comprdo
            mulu r4, r4, 8
            divu r4, r4, 8
            addu r9, r9, 5
            addu r9, r9, r4
loop9_comprime:
            
            cmp r7, r5, r2
            bb1 eq, r7, done9_comprime
            
            mulu r6, r2, 4
            addu r7, r2, 12
            ld r3, r30, r7
            st r3, r9, r6

            addu r2,r2,1
            ;copia

done9_comprime:

            ;10

            addu r29, r1, 5
            addu r5, r5, r4
            addu r29, r1, r5

            ;Terminación

            or r30, r31, r0
            POP(r31)
            POP(r1)
            jmp(r1)



LeeBit: 
            PUSH(r1)
            ld r20, r30, 4 ; r20 = dir bitmap
            ld r10, r30, 8 ; r10 = num bit
            divu r2, r10, 8 ; r2 =  byte en el que estamos
            mulu r3, r2, 8 ; r3 = offset desde dir bitmap byte en el que estamos
            subu r4, r10, r3 ; r4 = offset desde el byte en el que estamos
            ld.b r21, r20, r2 ; Cargamos el byte donde está el bit a mirar
            or r5, r0, 0x80 ; r5 = 10000000, base de la máscara
            rot r5, r5, r4 ; Desplazamos el byte tantas posiciones a la derecha como offset del byte en el que estamos
            and r6, r21, r5 ; Aislamos el bit
            cmp r7, r6, 0
            bb1 ne, r7, es_LeeBit
            or r29, r0, r0
            br done
es_LeeBit:
            or r29, r0, 1
done:
            POP(r1)
            jmp(r1)

Descomprime:
            PUSH (r1)
            PUSH (r31)
            or r31, r30, r0
            subu r30, r30, 12
            ld r20, r31, 8
            ld r21, r31, 12
            or r10, r0, r0
            st r10, r31, -12
            ld.h r11, r21, 3
            divu r12, r11, 8
            mulu r12, r12, 8
            ld.bu r13, r21, 2
            addu r17, r21, 5
            PUSH (r17)

            mulu r2, r13, 8
            addu r21, r12, 5

BucComp:
            cmp r7, r2, r0
            bb1 eq, r7, DesComp

            ld r3, r21, r0
            st r3, r20, r0
            addu r20, r20, 1
            addu r21, r21, 1
            st r20, r31, -4
            st r21, r31, -8
            br BucComp

DesComp: 
            ld r11, r31, 12
            ld.h r12, r14, 3
            ld r10, r31, -12
            subu r2, r12, r10
            cmp r7, r2, r0
            bb1 eq, r7, FinDesc

            bsr LeeBit

            cmp r7, r29, r0
            ld r20, r31, -4
            ld r21, r31, -8
            ld r10, r31, -12
            bb0 eq, r7, NoCero

            ld r2, r21, r0
            st r2, r20, r0
            addu r20, r20, 1
            addu r21, r21, 1
            addu r10, r10, 1
            st r20, r31, -4
            st r21, r31, -8
            st r10, r31, -12
            br DesComp

NoCero:
            ld.h r22, r21, r0
            ld.b r23, r21, 2

BucNoCero:
            cmp r7, r23, r0
            bb1 eq, r7, SalBucNo

            ld r2, r22, r0
            st r2, r21, r0
            addu r20, r20, 1
            addu r22, r22, 1
            br BucNoCero

SalBucNo:
            addu r10, r10, 1
            addu r21, r21, 3
            st r20, r31, -4
            st r21, r31, -8
            st r10, r31, -12
            br DesComp

FinDesc:
            st r0, r20, r0
            ld r2, r31, 8
            subu r29, r20, r2
            or r30, r31, r0
            POP(r31)
            POP(r1)
            jmp(r1)







Verifica: bsr END


;
; Debe incorporar este fichero con TODAS sus líneas, sin modificar
; ninguna de ellas, al final de su archivo CDV24.ens
;
; Este aviso se refiere también a las líneas de comentario
; 
;
;; Grupo:    230071 - Thu Oct 23 23:57:29 CEST 2025

BuscaMax:
	PUSH (r1)
	PUSH (r31)
	or   r31, r30, 0
	or   r28, r0, 0x30EE
	PUSH (r28)

	ld   r10, r31, 8;  REF
	ld   r11, r31, 12; MAX
	ld   r12, r31, 16; Dir(JJ)

	sub  r5, r0, 1		; guarda -1 en *JJ por si no se
	st   r5, r12, 0		; encuentran coincidencias

	addu r27, r0, r0  ; P
	addu r28, r0, r0  ; L

BucBM:
	ld.bu r20, r10, r11	; C=REF(max)

				; Reserva registros que
				; necesita conservar
	PUSH (r28) 	    	; L
	PUSH (r11)	    	; MAX

	     		    	; Parámetros de BuscaCar
	PUSH (r27)	    	; P
	PUSH (r10)	    	; REF
	PUSH (r20)	   	; C
	bsr  BuscaCar
	POP  (r20)
	POP  (r10)
	POP  (r27)

	POP  (r11)		; Recupera registros
	POP  (r28)	        ; salvaguardados

	cmp  r5, r29, r11	; nuevo P es >= MAX ??
	bb1  hs, r5, finBM
	addu r27, r29, r0	; P = nuevo P
	
	addu r13, r10, r27	; *REF(P)
	addu r14, r10, r11 	; *REF(max)	

	PUSH (r11)     		; Reserva registros que
	PUSH (r10)		; necesita conservar
	PUSH (r28)
	PUSH (r27)
	
	PUSH (r14)		; Parámetros de CoincidenCad
	PUSH (r13)
	bsr  CoincidenCad
	POP  (r13)
	POP  (r14)
	
	POP  (r27)		; Recupera registros
	POP  (r28)		; salvaguardados
	POP  (r10)
	POP  (r11)

	cmp r5, r29, r28	; Comprueba si longitud > L
	bb1 le, r5, contBM	; Si no lo es, continúa
	cmp r5, r29, 255	; Comprueba si longitud > 255
	bb1 le, r5, noLimBM	; Si no lo es, continúa
	addu r29, r0, 255	; Si lo es, limita su valor a 255
	
noLimBM:
	addu r28, r29, r0	; actualiza L
	ld   r12, r31, 16	; Dir(JJ)
	st   r27, r12, r0	; actualiza P en *JJ
	bb1 ge, r5, finBM	; Si coincidencia >= 255 termina
contBM: 
	addu r27, r27, 1	; Pasa al siguiente carácter
	cmp  r5, r27, r11	; Es P>=max ?
	bb1  hs, r5, finBM
	
	br   BucBM   		; Nueva búsqueda del primer carácter

finBM:
	addu r29, r28, r0	; asigna L al valor de retorno r29
	  
	or   r27, r0, 0x79D
	POP  (r28)

	or   r30, r31, 0
	POP  (r31)
	POP  (r1)
	jmp  (r1)
;; Grupo:    230071
