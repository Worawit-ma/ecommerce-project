import { Injectable } from '@angular/core';
import { ApiService } from './api.service';
import { Observable } from 'rxjs';
import { Product } from './product.service';

export interface OrderItem {
  id: number;
  product: Product;
  quantity: number;
  price: number;
  subtotal: number;
}

export interface Order {
  id: number;
  orderNumber: string;
  status: string;
  totalAmount: number;
  shippingCost: number;
  taxAmount: number;
  shippingAddress: string;
  shippingCity: string;
  shippingState: string;
  shippingZipCode: string;
  shippingCountry: string;
  notes: string;
  createdAt: string;
  shippedDate: string;
  deliveredDate: string;
  orderItems: OrderItem[];
}

@Injectable({
  providedIn: 'root'
})
export class OrderService {
  private currentUserId = 1; // Default user ID

  constructor(private api: ApiService) { }

  createOrder(order: any): Observable<Order> {
    return this.api.post<Order>(`/orders/user/${this.currentUserId}`, order);
  }

  getOrderById(id: number): Observable<Order> {
    return this.api.get<Order>(`/orders/${id}`);
  }

  getUserOrders(): Observable<Order[]> {
    return this.api.get<Order[]>(`/orders/user/${this.currentUserId}`);
  }

  updateOrderStatus(id: number, status: string): Observable<Order> {
    return this.api.put<Order>(`/orders/${id}/status?status=${status}`, {});
  }

  cancelOrder(id: number): Observable<Order> {
    return this.api.put<Order>(`/orders/${id}/cancel`, {});
  }
}
