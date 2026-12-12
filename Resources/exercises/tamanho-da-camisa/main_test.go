package main

import "testing"

// Os tamanhos como vêm
func TestExatos(t *testing.T) {
	for texto, quero := range map[string]Tamanho{"P": P, "M": M, "G": G, "GG": GG} {
		got, err := LerTamanho(texto)
		confira(t, "LerTamanho(\""+texto+"\")", got, quero)
		confira(t, "o erro de LerTamanho(\""+texto+"\") é nil", err == nil, true)
	}
}

// Minúsculas e espaços
func TestNormaliza(t *testing.T) {
	got, err := LerTamanho("  gg ")
	confira(t, `LerTamanho("  gg ")`, got, GG)
	confira(t, `o erro de LerTamanho("  gg ") é nil`, err == nil, true)
}

// Um tamanho que não existe
func TestDesconhecido(t *testing.T) {
	got, err := LerTamanho("XG")
	confira(t, `LerTamanho("XG")`, got, Indefinido)
	confira(t, `o erro de LerTamanho("XG") existe`, err != nil, true)
	if err != nil {
		confira(t, "a mensagem", err.Error(), `tamanho desconhecido: "XG"`)
	}
}

// Texto vazio
func TestVazio(t *testing.T) {
	_, err := LerTamanho("")
	confira(t, `o erro de LerTamanho("") existe`, err != nil, true)
}
