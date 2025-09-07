<script setup lang="ts">
import { onMounted, ref } from "vue";
import Typed from "typed.js";

const props = defineProps<{
  texts: string[];
  typeSpeed?: number;
  backSpeed?: number;
  loop?: boolean;
}>();

const el = ref<HTMLElement | null>(null);

onMounted(() => {
  if (el.value) {
    new Typed(el.value, {
      strings: props.texts,
      typeSpeed: props.typeSpeed,     // kecepatan ngetik
      backSpeed: props.backSpeed,     // kecepatan hapus
      loop: props.loop,
      backDelay: 8000,
      onLastStringBackspaced: () => {
        // kasih jeda tambahan tiap cycle terakhir
        setTimeout(() => {}, 5000);
      }
    });
  }
});
</script>

<template>
  <span ref="el"></span>
</template>
