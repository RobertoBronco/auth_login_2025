import '../../domain/models/adventure_entity.dart';
import 'package:signals_flutter/signals_flutter.dart';



/// Estado reativo da sessão de autenticação
/// Mantém status, sessão atual e mensagens de erro/aviso
class AdventuresListStateVM {
  
  /// A lista de aventuras é o estado principal
  final adventures = signal<List<Adventure>>([]);

  /// Mensagem de erro ou aviso, inicializada como nula
  final message = signal<String?>(null);

  // ----------------------------------------------------------
  // Computed properties
  
  // ----------------------------------------------------------
  // Métodos auxiliares 
  // ----------------------------------------------------------
  /// Limpa qualquer mensagem de erro ou aviso
  void clearMessage() => message.value = null;

  /// Define uma mensagem de erro ou aviso
  void setMessage(String msg) => message.value = msg;
}
