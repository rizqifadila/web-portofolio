<script setup lang="ts">
  const isOpen = ref(false);

  const toggleMenu = () => {
    isOpen.value = !isOpen.value;
  };
</script>

<template>

  <div class="h-[50px] border-b border-gray-100">
      <nav class="fixed top-0 left-0 w-full px-3 z-50 shadow-md">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div class="flex h-16 items-center justify-center md:justify-start">
            
            <!-- Logo -->
            <div class="flex items-center space-x-2">
              <a class="text-2xl font-bold text-sekundren" href="#whoiam">Portofolio</a>
            </div>

            <!-- Desktop Menu -->
            <div class="hidden md:flex space-x-8 ms-10 pt-3">
              <a href="#whatido" class="text-gray-700 hover:text-sekundren font-medium transition">What i do</a>
              <a href="#experiences" class="text-gray-700 hover:text-sekundren font-medium transition">Experiences</a>
              <a href="#projects" class="text-gray-700 hover:text-sekundren font-medium transition">Projects</a>
              <a href="#skills" class="text-gray-700 hover:text-sekundren font-medium transition">Skills</a>
              <a href="#contactme" class="text-gray-700 hover:text-sekundren font-medium transition">Contact Me!</a>
            </div>

            <!-- Mobile Button (pojok kanan) -->
            <div class="md:hidden ml-auto">
              <button @click="toggleMenu" class="text-gray-400 focus:outline-none">
                <!-- Icon burger -->
                <svg v-if="!isOpen" class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                    d="M4 6h16M4 12h16M4 18h16" />
                </svg>
                <!-- Icon close -->
                <svg v-else class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                    d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>
          </div>
        </div>

        <!-- Mobile Menu with Transition -->
        <transition name="slide-fade">
          <div 
            v-if="isOpen"
            class="md:hidden flex flex-col px-4 pb-4 pt-2 space-y-2 rounded bg-white shadow-lg"
          >
            <a href="#whatido" class="text-gray-700 hover:text-sekundren font-medium transition">What i do</a>
            <a href="#experiences" class="text-gray-700 hover:text-sekundren font-medium transition">Experiences</a>
            <a href="#projects" class="text-gray-700 hover:text-sekundren font-medium transition">Projects</a>
            <a href="#skills" class="text-gray-700 hover:text-sekundren font-medium transition">Skills</a>
            <a href="#contactme" class="text-gray-700 hover:text-sekundren font-medium transition">Contact Me!</a>
          </div>
        </transition>
      </nav>
    </div>

</template>