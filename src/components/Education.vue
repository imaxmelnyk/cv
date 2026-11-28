<script setup>
import Section from './Section.vue'
import ExperienceItem from './ExperienceItem.vue';
</script>

<template>
  <Section name="Education">
    <ExperienceItem 
      company="Kyiv Polytechnic Institute"
      position="Bachelor in Computer Science"
      location="Kyiv, Ukraine" />

    <ExperienceItem 
      company="Tartu University & Tallinn Tech"
      position="Master in Software Engineering"
      location="Tartu/Tallinn, Estonia" />

    <ExperienceItem 
      company="Sapienza University of Rome"
      position="Master in Software Engineering (Erasmus Exchange)"
      location="Rome, Italy" />
  </Section>
</template>
