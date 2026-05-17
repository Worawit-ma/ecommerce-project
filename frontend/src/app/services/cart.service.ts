import { Injectable } from '@angular/core';
import { ApiService } from './api.service';
import { Observable, BehaviorSubject } from 'rxjs';
import { Product } from './product.service';

export interface CartItem {
  id: number;
  product: Product;
  quantity: number;
  price: number;
}

export interface Cart {
  id: number;
  userId: number;
  items: CartItem[];
}

@Injectable({
  providedIn: 'root'
})
export class CartService {
  private currentUserId = 1; // Default user ID
  private cartSubject = new BehaviorSubject<Cart | null>(null);
  public cart$ = this.cartSubject.asObservable();

  constructor(private api: ApiService) {
    this.loadCart();
  }

  loadCart(): void {
    this.getCart(this.currentUserId).subscribe(cart => {
      this.cartSubject.next(cart);
    });
  }

  getCart(userId: number): Observable<Cart> {
    return this.api.get<Cart>(`/cart/${userId}`);
  }

  addToCart(productId: number, quantity: number): Observable<Cart> {
    return this.api.post<Cart>(`/cart/${this.currentUserId}/add?productId=${productId}&quantity=${quantity}`, {});
  }

  removeFromCart(productId: number): Observable<Cart> {
    return this.api.delete<Cart>(`/cart/${this.currentUserId}/remove/${productId}`);
  }

  updateCartItem(productId: number, quantity: number): Observable<Cart> {
    return this.api.put<Cart>(`/cart/${this.currentUserId}/item/${productId}?quantity=${quantity}`, {});
  }

  clearCart(): Observable<void> {
    return this.api.delete<void>(`/cart/${this.currentUserId}/clear`);
  }

  getCartTotal(cart: Cart): number {
    if (!cart || !cart.items) return 0;
    return cart.items.reduce((total, item) => total + (item.price * item.quantity), 0);
  }

  getCartItemCount(cart: Cart): number {
    if (!cart || !cart.items) return 0;
    return cart.items.reduce((count, item) => count + item.quantity, 0);
  }
}
