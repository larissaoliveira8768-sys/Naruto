
extends CharacterBody2D

var chakra: int = 0

signal chakra_atualizado(valor)

func adicionar_chakra(quantidade: int):
	chakra += quantidade
	chakra_atualizado.emit(chakra)

func chakra_pequeno():
	adicionar_chakra(20)

func chakra_medio():
	adicionar_chakra(30)

func chakra_grande():
	adicionar_chakra(50)

func chakra_click():
	adicionar_chakra(10)
