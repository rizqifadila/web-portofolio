<script setup lang="ts">
  import { AnimationTypedText } from '#components';
</script>

<template>
  <div class="w-7xl mx-auto flex flex-col justify-center px-2 lg:px-8">
    <span class="text-gray-400 text-2xl lg:text-2xl font-bold md:ps-1 animate__bounce">
      Hi ,
    </span>

    <h1 class="text-sekundren animate__animated animate__rollIn roll-delay font-black text-2xl sm:text-3xl md:text-5xl lg:text-6xl mb-1">
      I'm Rizqi Fadila
    </h1>

    <span class="text-gray-400 text-lg sm:text-2xl md:text-3xl">
      Web Developer
    </span>

    <AnimationTypedText
      class="text-gray-400 text-sm sm:text-base md:text-lg lg:text-xl"
        :texts="['Turning designs into modern web apps — frontend first, backend later ☕💻']"
        :type-speed="30"
        :back-speed="40"
        :loop="true"
      />
  </div>
</template>
