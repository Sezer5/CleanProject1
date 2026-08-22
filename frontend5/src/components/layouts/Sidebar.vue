<template>
  <div
    class="flex-shrink-0 p-3 bg-white border shadow rounded-3"
    style="width: 280px; margin-right: 30px"
  >
    <!-- Başlık -->
    <a
      href="/"
      class="d-flex align-items-center pb-3 mb-3 link-dark text-decoration-none border-bottom"
    >
      <svg class="bi me-2" width="30" height="24">
        <use xlink:href="#bootstrap"></use>
      </svg>
      <span class="fs-5 fw-semibold">Categories</span>
    </a>

    <!-- Arama Alanı (Eklendi) -->
    <div class="mb-3">
      <div class="input-group">
        <input
          type="text"
          v-model="searchQuery"
          class="form-control form-control-sm"
          placeholder="Search products..."
          @keyup.enter="handleSearch"
        />
        <button
          class="btn btn-primary btn-sm d-flex align-items-center justify-content-center"
          type="button"
          @click="handleSearch"
        >
          <i class="bi bi-search"></i>
        </button>
      </div>
    </div>

    <!-- Filtre Listesi -->
    <ul class="list-unstyled ps-0">
      <!-- Colors -->
      <li class="mb-1">
        <button
          class="btn btn-toggle align-items-center rounded collapsed w-100 text-start"
          data-bs-toggle="collapse"
          data-bs-target="#colors-collapse"
          aria-expanded="true"
        >
          Colors
        </button>
        <div class="collapse show" id="colors-collapse">
          <ul class="btn-toggle-nav list-unstyled fw-normal pb-1 small">
            <li
              v-for="color in productStore.colors"
              :key="color.id"
              class="d-flex justify-content-between align-items-center cursor-pointer py-1"
              @click="productStore.fetchProductsByColor(color.slug)"
            >
              <a
                href="#"
                class="link-dark rounded w-75 text-decoration-none"
                @click.prevent
                >{{ color.name }}</a
              >
              <div
                :style="{
                  backgroundColor: color.name,
                  width: '18px',
                  height: '18px',
                  borderRadius: '50%',
                  border: '1px solid rgba(0,0,0,0.1)',
                }"
              ></div>
            </li>
          </ul>
        </div>
      </li>

      <!-- Sizes -->
      <li class="mb-1">
        <button
          class="btn btn-toggle align-items-center rounded collapsed w-100 text-start"
          data-bs-toggle="collapse"
          data-bs-target="#sizes-collapse"
          aria-expanded="false"
        >
          Sizes
        </button>
        <div class="collapse" id="sizes-collapse">
          <ul class="btn-toggle-nav list-unstyled fw-normal pb-1 small">
            <li
              v-for="size in productStore.sizes"
              :key="size.id"
              class="cursor-pointer py-1"
              @click="productStore.fetchProductsBySize(size.slug)"
            >
              <a
                href="#"
                class="link-dark rounded text-decoration-none"
                @click.prevent
                >{{ size.name }}</a
              >
            </li>
          </ul>
        </div>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { ref } from "vue";
import { useProductStore } from "@/stores/useProductStore";

const productStore = useProductStore();
const searchQuery = ref("");

const handleSearch = () => {
  if (searchQuery.value.trim() !== "") {
    // Pinia store'unuzdaki arama metodunu çağırır
    productStore.fetchProductsByTerm(searchQuery.value.trim());
  }
};
</script>

<style scoped>
.cursor-pointer {
  cursor: pointer;
}

body {
  min-height: 100vh;
  min-height: -webkit-fill-available;
}

html {
  height: -webkit-fill-available;
}

main {
  display: flex;
  flex-wrap: nowrap;
  height: 100vh;
  height: -webkit-fill-available;
  max-height: 100vh;
  overflow-x: auto;
  overflow-y: hidden;
}

.b-example-divider {
  flex-shrink: 0;
  width: 1.5rem;
  height: 100vh;
  background-color: rgba(0, 0, 0, 0.1);
  border: solid rgba(0, 0, 0, 0.15);
  border-width: 1px 0;
  box-shadow: inset 0 0.5em 1.5em rgba(0, 0, 0, 0.1),
    inset 0 0.125em 0.5em rgba(0, 0, 0, 0.15);
}

.bi {
  vertical-align: -0.125em;
  pointer-events: none;
  fill: currentColor;
}

.dropdown-toggle {
  outline: 0;
}

.nav-flush .nav-link {
  border-radius: 0;
}

.btn-toggle {
  display: inline-flex;
  align-items: center;
  padding: 0.25rem 0.5rem;
  font-weight: 600;
  color: rgba(0, 0, 0, 0.65);
  background-color: transparent;
  border: 0;
}
.btn-toggle:hover,
.btn-toggle:focus {
  color: rgba(0, 0, 0, 0.85);
  background-color: #d2f4ea;
}

.btn-toggle::before {
  width: 1.25em;
  line-height: 0;
  content: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='rgba%280,0,0,.5%29' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M5 14l6-6-6-6'/%3e%3c/svg%3e");
  transition: transform 0.35s ease;
  transform-origin: 0.5em 50%;
}

.btn-toggle[aria-expanded="true"] {
  color: rgba(0, 0, 0, 0.85);
}
.btn-toggle[aria-expanded="true"]::before {
  transform: rotate(90deg);
}

.btn-toggle-nav a {
  display: inline-flex;
  padding: 0.1875rem 0.5rem;
  margin-top: 0.125rem;
  margin-left: 1.25rem;
  text-decoration: none;
}
.btn-toggle-nav a:hover,
.btn-toggle-nav a:focus {
  background-color: #d2f4ea;
}

.scrollarea {
  overflow-y: auto;
}

.fw-semibold {
  font-weight: 600;
}
.lh-tight {
  line-height: 1.25;
}
</style>