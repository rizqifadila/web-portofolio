<script setup lang="ts">
const items = [
  { 
    title: "Enigmacamp - Portal Registraton",
    subTitle: 'Frontend Developer',
    stack: 'Angular, Nest JS, Moodle',
    timeline: 'March 2022 - March 2025',
    description: "Contributed as a frontend developer to the creaton of a student-facing online learning portal integrated with Moodle LMS at Enigmacamp. I was responsble for translating UI/UX designs into responsve and interactve web interfaces, implementng features such as digital classroom access, progress tracking, and material viewing. I collaborated closely with the backend team to ensure seamless API integraton with Moodle, maintaned clean and scalable code using Angular, and followed best practices for accessbilty and performance optimizaton." 
  },
  { 
    title: "Enigmacamp - Portal Backoffice",
    subTitle: 'Frontend Developer',
    stack: 'Angular, Nest JS, Moodle',
    timeline: 'March 2022 - March 2025',
    description: "Developed and maintaned the frontend for a backoffce applicaton used to manage the end-to-end candidate lifecycle at Enigmacamp from registraton to acceptance as a trainee. The system allowed admnis to vew and manage candidate data, monitor applicaton progress, assign batches, and update tranee statuses. I implemented dynamc data tables, filters, form validatons, and responsive layouts using Angular, ensuring a smooth and effcent admin experence. I also collaborated with backend developers to integrate secure APIs and ensured proper handling of user roles and access permissions." 
  },
  { 
    title: "PMMP - HRIS Backoffce",
    subTitle: 'Frontend Developer',
    stack: 'Angular, Nest JS',
    timeline: 'June 2022 - December 2022',
    description: "Contributed to the development of an HRIS backoffce applicaton for PMMP, a company specializing in shrmp processing. The core function of the system s to record and monitor workers' productivity and working hours across the producton line. The applicaton allows users to input daily work logs including working hours, product types, and production quantites. The system then calculates total work output and total working hours, which are used to automatically generate indvdual payslips per worker for a given perod. Bonus calculations are dynamcally linked to production targets, enabling accurate performance-based compensation. This solution helps the company mantain a transparent and efficent workflow for tracking labor performance and payroll processing" 
  },
  { 
    title: "Pegadaian PRIME Applcatons",
    subTitle: 'Frontend Developer',
    stack: 'Vue.js, Java Springboot',
    timeline: 'January 2023 - December 2024',
    description: "Contrbuted as a frontend engineer n the development of PRIME, an internal applicaton used by Pegadaian staff to manage and process loan applcations. Built wth Vue.js, the app was designed to streamline daily operations such as customer data input, loan verificaton, and transaction tracking. I was responsible for implementing responsive UI components, ensuring a seamless user experence across devices, and collaborating closely with backend teams to integrate real-time data flow" 
  },
  { 
    title: "Enigmacamp - Company Profle",
    subTitle: 'Frontend Developer',
    stack: 'Next.js, strapi',
    timeline: 'November 2023 - March 2025',
    description: "Built the company profile website for Enigmacamp usng Next.js with a strong emphasis on server-side rendering (SSR) to improve search engine visiblty. The project amed to present the company’s servces, traning programs, testimonals, and blog content n a professonal and SEO-frendly format. I implemented dynamc routng, metadata optmzaton (Open Graph, structured data), and ntegrated content from a headless CMS to ensure easy content management. The result was a fast, responsve, and Google-frendly website with improved indexng performance and shareablty." 
  },
  { 
    title: "Engmacamp - Finance Project",
    subTitle: 'Frontend Developer',
    stack: 'Angular, Nest.js',
    timeline: 'Aprl 2024 - March 2025',
    description: "Designed and developed a finance applicaton aimed at digitizing the end-to-end process of submitting operational and procurement funding requests. Ths system allows users to create funding requests which go through a multi-level approval flow from divison head, to the related BOD, finance team, and finally to disbursement. The platform includes features such as submission forms with validaton, approval history tracking, and notifcaton flows. It also provides a financal dashboard that summarizes expenses per month, year, or custom period, presented n tabular format and bar charts. Users can export financal summares and reports as PDF files, making the process transparent, trackable, and efficent for both requesters and finance personnel." 
  },
];
</script>

<template>
  <div class="w-7xl mx-auto flex flex-col justify-start items-start px-2 lg:px-8">
    <span class="text-xl text-white font-inter mb-8">
      My <span class="text-sekundren font-bold text-4xl">Projects</span>
    </span>
    <ClientOnly>
      <Accordion :items="items" class="mt-7"/>
    </ClientOnly>
  </div>
</template>