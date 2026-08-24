<template>
  <div class="row my-5">
    <!-- Here the spinner-->
    <Spinner :isLoading="authStore.isLoading" />
    <div class="col-md-6 mx-auto">
      <RenderValidationErrors
        :formValidationErrors="authStore.validationErrors"
      />
      <div class="card rounded-0 shadow-sm">
        <div class="card-header bg-white">
          <h5 class="text-center mt-2">Register</h5>
        </div>
        <div class="card-body">
          <form @submit.prevent="registerNewUser">
            <div class="mb-3">
              <label for="name" class="form-label">Name*</label>
              <input
                type="text"
                class="form-control"
                name="name"
                id="name"
                aria-describedby="helpId"
                placeholder="Enter the name"
                v-model="data.user.name"
              />
            </div>
            <div class="mb-3">
              <label for="email" class="form-label">E-mail*</label>
              <input
                type="email"
                class="form-control"
                name="email"
                id="email"
                aria-describedby="helpId"
                placeholder="Enter the email"
                v-model="data.user.email"
              />
            </div>
            <div class="mb-3">
              <label for="password" class="form-label">Password*</label>
              <input
                type="password"
                class="form-control"
                name="password"
                id="password"
                aria-describedby="helpId"
                placeholder="Enter the password"
                v-model="data.user.password"
              />
            </div>
            <div class="mb-3">
              <button class="btn btn-success" type="submit">Submit</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { BASE_URL } from "@/helpers/config";
import { useAuthStore } from "@/stores/useAuthStore";
import axios from "axios";
import { reactive } from "vue";
import { useRouter } from "vue-router";
import { useToast } from "vue-toastification";
import Spinner from "../layouts/Spinner.vue";
import RenderValidationErrors from "../layouts/RenderValidationErrors.vue";

const authStore = useAuthStore();

// define the router

const router = useRouter();

const data = reactive({
  user: {
    name: "",
    email: "",
    password: "",
  },
});

const toast = useToast();

const registerNewUser = async () => {
  authStore.clearValidationErrors();
  authStore.isLoading = true;

  try {
    const response = await axios.post(
      `${BASE_URL}/api/user/register`,
      data.user
    );
    authStore.isLoading = false;
    toast.success(response.data.message, {
      timeout: 2000,
    });
    router.push("/login");
  } catch (error) {
    authStore.isLoading = false;
    if (error.response.status === 422) {
      authStore.setValidationErrors(error.response.data.errors);
    }
    console.log(error);
  }
};
</script>

<style scoped>
</style>