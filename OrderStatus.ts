/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待付款
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 已付款
   */
  PAID = 'PAID',
  
  /**
   * 已发货
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已完成
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 退款中
   */
  REFUND_IN_PROGRESS = 'REFUND_IN_PROGRESS',
  
  /**
   * 已退款
   */
  REFUNDED = 'REFUNDED'
}

// 示例用法
/*
const orderStatus: OrderStatus = OrderStatus.PAID;
console.log(orderStatus); // 输出: PAID

// 使用示例
function handleOrderStatus(status: OrderStatus) {
  switch(status) {
    case OrderStatus.PENDING_PAYMENT:
      console.log('订单待付款');
      break;
    case OrderStatus.PAID:
      console.log('订单已付款');
      break;
    case OrderStatus.SHIPPED:
      console.log('订单已发货');
      break;
    case OrderStatus.COMPLETED:
      console.log('订单已完成');
      break;
    case OrderStatus.CANCELLED:
      console.log('订单已取消');
      break;
    case OrderStatus.REFUND_IN_PROGRESS:
      console.log('订单退款中');
      break;
    case OrderStatus.REFUNDED:
      console.log('订单已退款');
      break;
  }
}
*/