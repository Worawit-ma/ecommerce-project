import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { ProductService, Product } from '../../services/product.service';
import { CartService } from '../../services/cart.service';

@Component({
  selector: 'app-product-list',
  standalone: true,
  imports: [CommonModule, RouterModule, FormsModule],
  templateUrl: './product-list.component.html',
  styleUrls: ['./product-list.component.scss']
})
export class ProductListComponent implements OnInit {
  products: Product[] = [];
  categories: string[] = ['Electronics'];
  selectedCategory = '';
  searchTerm = '';
  loading = false;
  selectedQuantities: { [key: number]: number } = {};

  constructor(
    private productService: ProductService,
    private cartService: CartService
  ) { }

  ngOnInit(): void {
    this.loadProducts();
  }

  loadProducts(): void {
    this.loading = true;
    if (this.selectedCategory) {
      this.productService.getProductsByCategory(this.selectedCategory).subscribe({
        next: (products) => {
          this.products = products;
          this.loading = false;
        },
        error: (err) => {
          console.error(err);
          this.loading = false;
        }
      });
    } else {
      this.productService.getProducts().subscribe({
        next: (products) => {
          this.products = products;
          this.loading = false;
        },
        error: (err) => {
          console.error(err);
          this.loading = false;
        }
      });
    }
  }

  onCategoryChange(): void {
    this.loadProducts();
  }

  onSearch(): void {
    if (this.searchTerm.trim()) {
      this.loading = true;
      this.productService.searchProducts(this.searchTerm).subscribe({
        next: (products) => {
          this.products = products;
          this.loading = false;
        },
        error: (err) => {
          console.error(err);
          this.loading = false;
        }
      });
    } else {
      this.loadProducts();
    }
  }

  addToCart(product: Product): void {
    const quantity = this.selectedQuantities[product.id] || 1;
    this.cartService.addToCart(product.id, quantity).subscribe({
      next: () => {
        alert(`${product.name} added to cart!`);
        this.selectedQuantities[product.id] = 1;
      },
      error: (err) => {
        console.error(err);
        alert('Error adding to cart');
      }
    });
  }

  getQuantities(productId: number): void {
    if (!this.selectedQuantities[productId]) {
      this.selectedQuantities[productId] = 1;
    }
  }
}
