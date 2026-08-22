<template>
  <div class="mt-3">
    <Spinner :isLoading="useProduct.isLoading" />

    <div class="container mt-5">
      <div class="row">
        <!-- Product Images -->
        <div class="col-md-6 mb-4 text-center">
          <img
            :src="`${BASE_URL}/` + useProduct.productDetail?.thumbnail"
            alt="Product"
            class="img-fluid rounded mb-3 product-image"
            id="mainImage"
            width="360"
          />
        </div>

        <!-- Product Details -->
        <div class="col-md-6">
          <h2 class="mb-3">{{ useProduct.productDetail?.name }}</h2>
          <p class="text-muted mb-4">
            SKU: {{ useProduct.productDetail?.slug }}
          </p>
          <div class="mb-3">
            <span class="h4 me-2">${{ useProduct.productDetail?.price }}</span>
          </div>
          <p class="mb-4">
            {{ useProduct.productDetail?.description }}
          </p>
          <div class="mb-4 d-flex justify-content-between">
            <div class="colorHolder text-start w-50">
              <div class="colorHolderHeader">
                <h5>Color:</h5>
              </div>
              <div class="colorHolderBody d-flex">
                <div
                  v-for="color in useProduct.productDetail?.colors"
                  :key="color.id"
                  :style="{
                    backgroundColor: color.name,
                    width: '30px',
                    height: '30px',
                    borderRadius: '30px',
                    marginRight: '10px',
                  }"
                ></div>
              </div>
            </div>

            <div class="sizeHolder text-start w-50">
              <div class="sizeHolderHeader">
                <h5>Size:</h5>
              </div>
              <div class="sizeHolderBody">
                <span
                  class="bg-light badge text-dark border"
                  v-for="size in useProduct.productDetail?.sizes"
                  :key="size.id"
                  >{{ size.name }}</span
                >
              </div>
            </div>
          </div>
          <div class="mb-4">
            <label for="quantity" class="form-label">Quantity:</label>
            <input
              type="number"
              class="form-control"
              id="quantity"
              value="1"
              min="1"
              style="width: 80px"
            />
          </div>
          <button class="btn btn-primary btn-lg mb-3 me-2">
            <i class="bi bi-cart-plus"></i> Add to Cart
          </button>
          <button class="btn btn-outline-secondary btn-lg mb-3">
            <i class="bi bi-heart"></i> Add to Wishlist
          </button>
          <!-- <div class="mt-4">
            <h5>Key Features:</h5>
            <ul>
              <li>Industry-leading noise cancellation</li>
              <li>30-hour battery life</li>
              <li>Touch sensor controls</li>
              <li>Speak-to-chat technology</li>
            </ul>
          </div> -->
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useRoute } from "vue-router";
import Spinner from "../layouts/Spinner.vue";
import { useProductStore } from "@/stores/useProductStore";
import { onMounted } from "vue";
import { BASE_URL } from "@/helpers/config";

const term = useRoute().params.slug;

const useProduct = useProductStore();

onMounted(() => {
  useProduct.fetchProductDetail(term);
});
</script>

<style scoped>
</style>