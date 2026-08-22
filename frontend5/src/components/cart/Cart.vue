<template>
  <div class="mt-3 card">
    <div class="p-3" v-if="cartStore.cartItems.length">
      <table class="table table-responsive table-bordered">
        <thead>
          <tr class="text-center">
            <th>*</th>
            <th>Product</th>
            <th>Color</th>
            <th>Size</th>
            <th>Quantity</th>
            <th>Price</th>
            <th>Subtotal</th>
            <th>
              <i
                class="bi bi-trash text-danger"
                @click="cartStore.emptyTheCart()"
                style="cursor: pointer"
              ></i>
            </th>
          </tr>
        </thead>
        <tbody>
          <tr
            class="text-center"
            v-for="(product, index) in cartStore.cartItems"
            :key="product.product_id"
          >
            <td>{{ (index += 1) }}</td>
            <td>
              <img :src="`${BASE_URL}/` + product.thumbnail" width="60" />
            </td>
            <td>{{ product.color }}</td>
            <td>{{ product.size }}</td>
            <td>
              <i
                class="bi bi-caret-up-fill"
                @click="cartStore.incrementProduct(product)"
                style="cursor: pointer"
              ></i>
              {{ product.Qty }}
              <i
                class="bi bi-caret-down-fill"
                @click="cartStore.decrementProduct(product)"
                style="cursor: pointer"
              ></i>
            </td>
            <td>${{ product.price }}</td>
            <td>${{ (product.price * product.Qty).toFixed(2) }}</td>
            <td>
              <i
                class="bi bi-trash"
                @click="cartStore.deleteItem(product)"
                style="cursor: pointer"
              ></i>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    <div class="p-3 alert alert-primary text-center" v-else>
      <h4><i class="bi bi-exclamation-triangle"></i> Your cart is empty</h4>
    </div>
  </div>
</template>

<script setup>
import { BASE_URL } from "@/helpers/config";
import { useCartStore } from "@/stores/useCartStore";

const cartStore = useCartStore();
</script>

<style scoped>
</style>