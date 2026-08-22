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
                    cursor: 'pointer',
                    display: 'flex',
                    justifyContent: 'center',
                    alignItems: 'center',
                    color: 'white',
                  }"
                  @click="data.chosenColor = color.name"
                >
                  <i
                    class="bi bi-check-lg"
                    v-if="data.chosenColor === color.name"
                  ></i>
                </div>
              </div>
            </div>

            <div class="sizeHolder text-start w-50">
              <div class="sizeHolderHeader">
                <h5>Size:</h5>
              </div>
              <div class="sizeHolderBody">
                <span
                  :class="
                    data.chosenSize === size.name
                      ? 'bg-dark badge text-white* border'
                      : 'bg-light badge text-dark border'
                  "
                  v-for="size in useProduct.productDetail?.sizes"
                  :key="size.id"
                  style="cursor: pointer"
                  @click="data.chosenSize = size.name"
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
              v-model="data.chosenQty"
              min="1"
              :max="useProduct.productDetail?.quantity"
              style="width: 80px"
            />
          </div>
          <button
            class="btn btn-primary btn-lg mb-3 me-2"
            :disabled="!data.chosenColor || !data.chosenSize"
            @click="
              cartStore.addToCart({
                ref: makeUniqueId(10),
                product_id: useProduct.productDetail?.id,
                name: useProduct.productDetail?.name,
                maxQty: useProduct.productDetail?.quantity,
                Qty: data.chosenQty,
                color: data.chosenColor,
                size: data.chosenSize,
                price: useProduct.productDetail?.price,
                thumbnail: useProduct.productDetail?.thumbnail,
              })
            "
          >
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
import { onMounted, reactive } from "vue";
import { BASE_URL, makeUniqueId } from "@/helpers/config";
import { useCartStore } from "@/stores/useCartStore.js";

const term = useRoute().params.slug;

const useProduct = useProductStore();

const data = reactive({
  chosenColor: null,
  chosenColor: null,
  chosenQty: 1,
});

const cartStore = useCartStore();

onMounted(() => {
  useProduct.fetchProductDetail(term);
});
</script>

<style scoped>
</style>