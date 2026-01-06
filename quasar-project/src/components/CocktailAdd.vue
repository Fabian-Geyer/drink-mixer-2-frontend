<template>
  <div>
    <q-btn class="q-btn--add" color="primary" @click="showDialog = true">
      <q-icon left size="3em" name="add" />
    </q-btn>
    
    <q-dialog v-model="showDialog" persistent>
        <q-card style="min-width: none;">
        <q-card-section>
          <div class="text-h6">Cocktailname:</div>
        </q-card-section>

        <q-card-section class="q-pt-none">
          <q-input
            clearable
            dense
            placeholder="Cocktailname"
            v-model="cocktail_name"
            autofocus
            @keyup.enter="prompt = false"
          />
        </q-card-section>
        
        <q-card-actions align="right" class="text-primary">
          <q-btn flat label="Abbrechen" v-close-popup />
          <q-btn
            flat
            label="Rezept hinzufügen"
            v-close-popup
            @click="add_ingredient"
          />
        </q-card-actions>
        </q-card>
    </q-dialog>

  </div>
</template>


<script>
import { ref } from 'vue';
import { useCocktailStore } from 'src/stores/cocktails';

export default {
  name: 'CocktailAdd',
  setup() {
    const cocktailStore = useCocktailStore();
    return {
      cocktailStore,
      showDialog: ref(false),
    }
  },
};
</script>