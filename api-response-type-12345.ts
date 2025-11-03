/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Mensaje descriptivo opcional
   */
  message?: string;
  
  /**
   * Código de estado HTTP
   */
  statusCode: number;
  
  /**
   * Timestamp de cuando se generó la respuesta
   */
  timestamp: string;
  
  /**
   * ID de la solicitud para seguimiento (opcional)
   */
  requestId?: string;
};

export type { ApiResponse };