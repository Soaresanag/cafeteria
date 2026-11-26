import 'package:flutter/material.dart';

void main() => runApp(const CafeteriaApp());

class Bebida {
  const Bebida(this.nome, this.tamanho, this.tipoLeite);

  final String nome;
  final String tamanho;
  final String tipoLeite;
}

class CafeteriaApp extends StatelessWidget {
  const CafeteriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cafeteria',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF795548)),
        useMaterial3: true,
      ),
      home: const ListaBebidas(),
    );
  }
}

class ListaBebidas extends StatefulWidget {
  const ListaBebidas({super.key});

  @override
  State<ListaBebidas> createState() => _ListaBebidasState();
}

class _ListaBebidasState extends State<ListaBebidas> {
  final List<Bebida> _bebidas = [];

  Future<void> _abrirFormulario([int? indice]) async {
    final bebida = await Navigator.of(context).push<Bebida>(
      MaterialPageRoute<Bebida>(
        builder: (_) => FormularioBebida(
          bebida: indice == null ? null : _bebidas[indice],
        ),
      ),
    );

    if (!mounted || bebida == null) return;

    setState(() {
      if (indice == null) {
        _bebidas.add(bebida);
      } else {
        _bebidas[indice] = bebida;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cafeteria')),
      body: _bebidas.isEmpty
          ? const Center(child: Text('Nenhuma bebida cadastrada.'))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
              itemCount: _bebidas.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, indice) {
                final bebida = _bebidas[indice];

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.local_cafe_outlined),
                    title: Text(bebida.nome),
                    subtitle: Text(
                      'Tamanho: ${bebida.tamanho}\n'
                      'Tipo de leite: ${bebida.tipoLeite}',
                    ),
                    isThreeLine: true,
                    onTap: () => _abrirFormulario(indice),
                    trailing: IconButton(
                      tooltip: 'Excluir ${bebida.nome}',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        setState(() => _bebidas.removeAt(indice));
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Nova bebida'),
      ),
    );
  }
}

class FormularioBebida extends StatefulWidget {
  const FormularioBebida({super.key, this.bebida});

  final Bebida? bebida;

  @override
  State<FormularioBebida> createState() => _FormularioBebidaState();
}

class _FormularioBebidaState extends State<FormularioBebida> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nome;
  late final TextEditingController _tamanho;
  late final TextEditingController _tipoLeite;

  @override
  void initState() {
    super.initState();
    final bebida = widget.bebida;
    _nome = TextEditingController(text: bebida?.nome);
    _tamanho = TextEditingController(text: bebida?.tamanho);
    _tipoLeite = TextEditingController(text: bebida?.tipoLeite);
  }

  @override
  void dispose() {
    _nome.dispose();
    _tamanho.dispose();
    _tipoLeite.dispose();
    super.dispose();
  }

  String? _validarObrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Preencha este campo.';
    }
    return null;
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      Bebida(_nome.text.trim(), _tamanho.text.trim(), _tipoLeite.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titulo = widget.bebida == null ? 'Nova bebida' : 'Editar bebida';

    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nome,
              decoration: const InputDecoration(labelText: 'Bebida'),
              textInputAction: TextInputAction.next,
              validator: _validarObrigatorio,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _tamanho,
              decoration: const InputDecoration(labelText: 'Tamanho'),
              textInputAction: TextInputAction.next,
              validator: _validarObrigatorio,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _tipoLeite,
              decoration: const InputDecoration(labelText: 'Tipo de leite'),
              textInputAction: TextInputAction.done,
              validator: _validarObrigatorio,
              onFieldSubmitted: (_) => _salvar(),
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _salvar, child: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
