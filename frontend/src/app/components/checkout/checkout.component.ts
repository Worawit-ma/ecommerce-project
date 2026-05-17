import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule, Router } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { CartService, Cart } from '../../services/cart.service';
import { OrderService } from '../../services/order.service';

@Component({
  selector: 'app-checkout',
  standalone: true,
  imports: [CommonModule, RouterModule, FormsModule],
  templateUrl: './checkout.component.html',
  styleUrls: ['./checkout.component.scss']
})
export class CheckoutComponent implements OnInit {
  cart: Cart | null = null;
  total = 0;
  loading = false;

  shippingForm = {
    address: '',
    city: '',
    state: '',
    zipCode: '',
    country: 'Thailand',
    notes: ''
  };

  constructor(
    private cartService: CartService,
    private orderService: OrderService,
    private router: Router
  ) { }

  ngOnInit(): void {
    this.cartService.cart$.subscribe(cart => {
      if (!cart || !cart.items || cart.items.length === 0) {
        this.router.navigate(['/cart']);
      } else {
        this.cart = cart;
        this.total = this.cartService.getCartTotal(cart);
      }
    });
  }

  placeOrder(): void {
    if (!this.shippingForm.address || !this.shippingForm.city || !this.shippingForm.state || !this.shippingForm.zipCode) {
      alert('Please fill in all shipping details');
      return;
    }

    this.loading = true;
    this.orderService.createOrder({
      shippingAddress: this.shippingForm.address,
      shippingCity: this.shippingForm.city,
      shippingState: this.shippingForm.state,
      shippingZipCode: this.shippingForm.zipCode,
      shippingCountry: this.shippingForm.country,
      notes: this.shippingForm.notes
    }).subscribe({
      next: (order) => {
        alert(`Order ${order.orderNumber} placed successfully!`);
        this.router.navigate(['/orders']);
      },
      error: (err) => {
        console.error(err);
        alert('Error placing order');
        this.loading = false;
      }
    });
  }
}
