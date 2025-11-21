SHELL := /bin/bash
compilador=88110e
emulador=em88110
config=./serie
target=COMPILADO
src=./CVD25.asm
inicio=INIT
flags=-ml

all:
	$(compilador) -e $(inicio) $(flags) -o $(target) $(src) 


run: all #set_env
	$(emulador) -c $(config) $(target)

#set_env:
#	@echo "IF EMULATOR CRASHES SET LC_ALL TO C (export LC_ALL=C), this part of the Makefile is underconstruction, but i really gotta get with it."
	
#old:	if [ -z $(LC_ALL) ]; then; 				
	# 	LC_ALL=C; 											
	# fi 															
