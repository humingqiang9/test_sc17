/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    data class ComDado<T>(val dado: T) : Estado()
}