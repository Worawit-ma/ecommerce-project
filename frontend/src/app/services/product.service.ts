import { Injectable } from '@angular/core';
import { ApiService } from './api.service';
import { Observable } from 'rxjs';

export interface Product {
  id: number;
  name: string;
  description: string;
  price: number;
  quantity: number;
  category: string;
  sku: string;
  imageUrl: string;
  rating: number;
  reviewCount: number;
  active: boolean;
}

@Injectable({
  providedIn: 'root'
})
export class ProductService {

  constructor(private api: ApiService) { }

  getProducts(): Observable<Product[]> {
    return this.api.get<Product[]>('/products');
  }

  getProductById(id: number): Observable<Product> {
    return this.api.get<Product>(`/products/${id}`);
  }

  getProductsByCategory(category: string): Observable<Product[]> {
    return this.api.get<Product[]>(`/products/category/${category}`);
  }

  searchProducts(searchTerm: string): Observable<Product[]> {
    return this.api.get<Product[]>(`/products/search?q=${searchTerm}`);
  }

  createProduct(product: Product): Observable<Product> {
    return this.api.post<Product>('/products', product);
  }

  updateProduct(id: number, product: Product): Observable<Product> {
    return this.api.put<Product>(`/products/${id}`, product);
  }

  deleteProduct(id: number): Observable<void> {
    return this.api.delete<void>(`/products/${id}`);
  }
}
