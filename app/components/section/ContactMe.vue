<script setup lang="ts">
  import { NuxtLink } from '#components';
import animationData from '~/assets/animation/ngoding.json';
</script>
<template>
  <div class="w-7xl mx-auto flex flex-col justify-center items-center px-2 lg:px-8 mb-0 md:mb-30 lg:mb-10">
    <div class="flex flex-col lg:flex-row w-full p-3 justify-center">
      <div class="w-full lg:w-1/3 mb-5 lg:mb-0 flex justify-center">
        <ClientOnly>
          <Vue3Lottie :animationData="animationData" class="h-[350px] md:h-[400px] w-[350px] md:w-[400px]" />
        </ClientOnly>
      </div>
      <div class="w-full lg:w-2/3 flex flex-col justify-center p-0 lg:p-20">
        <div class="flex justify-center max-w-80 mx-auto">
            <span class="text-4xl font-bold text-sekundren text-center mb-5 mt-10">
              Got an idea? <br />
              <span class="text-2xl text-white">Let's connect and build something great together.</span>
            </span>
          </div>
          <div class="flex flex-row gap-2 mt-4 shadow-xl rounded">
            <NuxtLink href="mailto:muhamadrizqifadila@gmail.com" target="_blank" class="w-1/4 p-1 rounded flex flex-col justify-center items-center px-3 bg-sekundren transition delay-150 duration-300 ease-in-out hover:-translate-y-1 hover:scale-110 cursor-pointer">
              <img src="~/assets/images/email.svg" alt="email" class="mb-2 w-[20px] md:w-1/3" />
              <span class="text-sm md:text-2xl mb-1 text-brand-primary font-semibold">
                Gmail
              </span>
            </NuxtLink>

            <NuxtLink href="https://github.com/rizqifadila" target="_blank" class="w-1/4 p-1 rounded flex flex-col justify-center items-center px-3 bg-sekundren transition delay-150 duration-300 ease-in-out hover:-translate-y-1 hover:scale-110 cursor-pointer">
              <img src="~/assets/images/github.svg" alt="github" class="mb-2 w-[20px] md:w-1/3" />
              <span class="text-sm md:text-2xl mb-1 text-brand-primary font-semibold">
                Github
              </span>
            </NuxtLink>

            <NuxtLink href="https://www.linkedin.com/in/muhamad-rizqi-fadila-33a792210/" target="_blank" class="w-1/4 p-1 rounded flex flex-col justify-center items-center px-3 bg-sekundren transition delay-150 duration-300 ease-in-out hover:-translate-y-1 hover:scale-110 cursor-pointer">
              <img src="~/assets/images/linkedin.svg" alt="linkedin" class="mb-2 w-[20px] md:w-1/3" />
              <span class="text-sm md:text-2xl mb-1 text-brand-primary font-semibold">
                LinkedIn
              </span>
            </NuxtLink>
            
            <NuxtLink href="https://glints.com/id/profile/public/595f9d0c-fdbb-4e2e-a114-f1234df0c7d6" target="_blank" class="w-1/4 p-1 rounded flex flex-col justify-center items-center px-3 bg-sekundren transition delay-150 duration-300 ease-in-out hover:-translate-y-1 hover:scale-110 cursor-pointer">
              <img src="~/assets/images/glints.svg" alt="glints" class="mb-2 w-[20px] md:w-1/3" />
              <span class="text-sm md:text-2xl mb-1 text-brand-primary font-semibold">
                Glints
              </span>
            </NuxtLink>
          </div>
      </div>
    </div>
  </div>
</template>