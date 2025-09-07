<script setup lang="ts">
  interface AccordionItem {
    title: string;
    subTitle: string;
    stack: string;
    timeline: string;
    description: string;
  }

  const props = defineProps<{
    items: AccordionItem[];
  }>();

  // track index yang terbuka
  const openIndex = ref<number | null>(null);

  const toggle = (index: number) => {
    openIndex.value = openIndex.value === index ? null : index;
  }
</script>

<template>
  <ClientOnly>

    <div
      v-for="(item, index) in items"
      :key="index"
      class="w-full py-1 mb-8"
    >
      <div class="w-full p-3 divide-y divide-sekundren" :class="openIndex === index ? '' : 'border-b border-sekundren'">
        <button
          class="flex w-full items-center justify-between text-left text-lg font-medium"
          @click="toggle(index)"
        >
          <div class="flex flex-col pb-3">
            <span class="text-gray-100 font-poppins text-2xl mb-1">{{ item.title }}</span>
            <span class="text-gray-300 font-poppins text-lg">{{ item.subTitle }}</span>
          </div>
          <span
            class="transition-transform duration-200 text-sekundren"
            :class="openIndex === index ? 'rotate-180' : ''"
          >
            ▼
          </span>
        </button>
  
        <transition name="accordion">
          <div
            v-if="openIndex === index"
            class="mt-2 text-gray-100 font-roboto flex flex-col py-2"
          >
            <div class="flex flex-col lg:flex-row">
              <div class="w-full lg:w-1/2 mb-5">
                <span class="text-sekundren font-poppins mb-1 text">Stack: 
                  <span class="text-lg text-gray-200 font-poppins font-bold ms-3">{{ item.stack }}</span>
                </span>
              </div>
              <div class="w-full lg:w-1/2 mb-2 lg:mb-0">
                <span class="text-sekundren font-poppins mb-1 text">Timeline: 
                  <span class="text-lg text-gray-200 font-poppins font-bold ms-3">{{ item.timeline }}</span>
                </span>
              </div>
            </div>
            <span class="text-gray-100 font-poppins mb-1 text-justify">{{ item.description }}</span>
          </div>
        </transition>
      </div> 
    </div>
  </ClientOnly>
</template>

<style scoped>
  .accordion-enter-active,
  .accordion-leave-active {
    transition: all 0.2s ease;
  }
  .accordion-enter-from,
  .accordion-leave-to {
    max-height: 0;
    opacity: 0;
    overflow: hidden;
  }
  .accordion-enter-to,
  .accordion-leave-from {
    max-height: 200px;
    opacity: 1;
  }
</style>