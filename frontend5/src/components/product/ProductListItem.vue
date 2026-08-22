<template>
  <router-link
    class="card mb-2 shadow"
    style="max-width: 320px; text-decoration: none"
    :to="`/productDetail/` + product.slug"
  >
    <img
      :src="`${BASE_URL}/` + product.thumbnail"
      class="card-img-top"
      alt="Product Image"
    />
    <div class="card-body">
      <h5 class="card-title">{{ product.name }}</h5>
      <p class="card-text">{{ product.description }}</p>
      <div class="d-flex justify-content-between align-items-center">
        <span class="h5 mb-0">$ {{ product.price }}</span>
        <div class="d-flex">
          <div
            v-for="color in product.colors"
            :key="color.id"
            :style="{
              backgroundColor: color.name,
              width: '10px',
              height: '10px',
              borderRadius: '10px',
              marginRight: '5px',
            }"
          ></div>
        </div>
        <div>
          <span
            class="badge bg-secondary"
            v-for="size in product.sizes"
            :key="size.id"
            style="margin-right: 3px"
            >{{ size.name }}</span
          >
        </div>
      </div>
    </div>
    <div class="card-footer d-flex justify-content-between bg-secondary"></div>
  </router-link>
</template>

<script setup>
import { BASE_URL } from "@/helpers/config";

const data = defineProps({
  product: {
    type: Object,
    required: true,
  },
});
</script>

<style scoped>
</style>