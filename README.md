# Cafeteria

Aplicativo Flutter para cadastrar, listar, editar e excluir bebidas. Os registros ficam em memória enquanto o aplicativo está aberto.

## Executar

Com Flutter e Chrome instalados, abra um terminal na pasta do projeto e rode:

```sh
flutter pub get
flutter run -d chrome
```

## Conferir o funcionamento

1. Clique em **Nova bebida**, preencha **Cappuccino**, **Médio** e **Integral**, e salve.
2. Confira o nome da bebida como título e o tamanho e tipo de leite abaixo.
3. Clique no registro, mude o tamanho para **Grande** e salve. A lista deve continuar com um registro.
4. Tente salvar um campo com apenas espaços. O formulário deve exibir a mensagem de campo obrigatório.
5. Volte à lista e clique na lixeira. O registro deve sumir imediatamente.
