/**
 * Uma classe selada que representa diferentes estados em um sistema
 */
sealed class State {
    object Loading : State()
    object Success : State()
    object Error : State()
    data class Data(val value: String) : State()
}

// Exemplo de uso da classe selada
fun main() {
    val states = listOf(
        State.Loading,
        State.Success,
        State.Error,
        State.Data("Exemplo de dados")
    )
    
    states.forEach { state ->
        when (state) {
            is State.Loading -> println("Carregando...")
            is State.Success -> println("Operação bem-sucedida!")
            is State.Error -> println("Ocorreu um erro!")
            is State.Data -> println("Dados: ${state.value}")
        }
    }
}