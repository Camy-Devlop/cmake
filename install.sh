#!/usr/bin/env bash

set -e

if [ -d ~/build ]
	echo "cree le repertoire\n"
rm -rf build
if [ ! -d ~/build ]
	echo "le repertoire n'est pas cree'"


# --- 1. creation alias---------------------------------------------------------
#if [ "$SHELL" = /bin/zsh ]
#	echo "alias build=\"~/build \" "
#elif

#fi		
