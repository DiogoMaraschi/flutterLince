abstract class Repository<T> {
  Future<int> salvar(T objeto);
  Future<List<T>> buscar();
  Future<void> deletar(int id);
  Future<void> atualizar(T objeto);
}
