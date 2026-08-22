import { defineStore } from "pinia"
import { useToast } from "vue-toastification";

const toast = useToast();

export const useCartStore = defineStore('cart', {
  state: () => ({ 
    cartItems:[],
   }),
   persist: true,
  getters: {
    doubleCount: (state) => state.count * 2,
  },
  actions: {
    addToCart(item){
        let index = this.cartItems.findIndex(product=> product.color === item.color && product.size === item.size && product.product_id === item.product_id)

        if(index!==-1){
             toast.info(`${item.name} already in your cart!`, {
                timeout: 2000
            });
        }else{
            this.cartItems.push(item);
             toast.success(`${item.name} added in your cart!`, {
                timeout: 2000
            });
        }
    },

    incrementProduct(item){
        let index = this.cartItems.findIndex(product=> product.color === item.color && product.size === item.size && product.product_id === item.product_id)

        if(this.cartItems[index].Qty<item.maxQty){
            this.cartItems[index].Qty +=1;
            toast.success(`${item.name} added in your cart!`, {
                timeout: 2000
            });
        }else{
            toast.success(`Only ${item.maxQty} product available!`, {
                timeout: 2000
            });
        }
    },

    decrementProduct(item){
        let index = this.cartItems.findIndex(product =>product.product_id === item.product_id
            && product.color === item.color && product.size === item.size
        )

        // if product exist 

        if(index !== -1){
            this.cartItems[index].Qty -=1
            if(this.cartItems[index].Qty === 0){
                this.cartItems = this.cartItems.filter(product => product.ref !== item.ref)
            }
        }
    },

    deleteItem(item){
        let index = this.cartItems.findIndex(product=> product.color === item.color && product.size === item.size && product.product_id === item.product_id)

        this.cartItems = this.cartItems.filter(product => product.product_id != this.cartItems[index].product_id);
        toast.success(`${item.name} deleted to your cart!`, {
                timeout: 2000
        });
    },

    emptyTheCart(){
        this.cartItems=[];
        toast.success(`Empty to your cart successfully!`, {
                timeout: 2000
        });
    }


  },
})