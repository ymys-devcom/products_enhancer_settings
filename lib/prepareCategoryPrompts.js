var merged = [];

if (queryCategories.data == null || queryCategoryPrompts.data == null) {
  // categories not loaded, show only a global prompt
  const categories = queryCategories.data || [];
  merged = categories.map(cat => {
    return {
      CategoryID: cat.CategoryID,
      CategoryName: cat.CategoryName,
  
      // Prompt fields (null if not exists)
      PK: null,
      Enabled: cat.CategoryID == 0 ? true : false,
      Prompt: cat.CategoryID == 0 ? promptSearch.value : null,
      UserMessageTemplate: null
    };      
  });
} else {
  const categories = queryCategories.data || [];
  //const promptsResponse = queryCategoryPrompts.data != null ? queryCategoryPrompts.data.Items : null /* || */;
  //const prompts = promptsResponse.Items || promptsResponse; 
  const prompts = queryCategoryPrompts.data != null ? queryCategoryPrompts.data.Items : null;
  // If prompts are already an array, this still works.
  console.log(prompts);
  // Build lookup map from prompts
  const promptMap = {};
  if (prompts != null) {
    prompts.forEach(p => {
      if (!p.PK) return;
    
      const match = p.PK.match(/CATEGORY#(\d+)/);
      if (!match) return;
    
      const categoryId = Number(match[1]);
    
      promptMap[categoryId] = {
        CategoryId: categoryId,
        PK: p.PK,
        Enabled: p.enabled,
        Prompt: p.systemPrompt,
        UserMessageTemplate: p.userMessageTemplate
      };
    });
  }
  // Merge categories with prompts
  merged = categories.map(cat => {
    if (cat.CategoryID == 0) {
      return {
        CategoryID: cat.CategoryID,
        CategoryName: cat.CategoryName,
    
        // Prompt fields (null if not exists)
        PK: null,
        Enabled: true,
        Prompt: promptSearch.value,
        UserMessageTemplate: null
      };      
    } else {
      const prompt = promptMap[cat.CategoryID];
      //console.log(prompt);

      return {
        CategoryID: cat.CategoryID,
        CategoryName: cat.CategoryName,
    
        // Prompt fields (null if not exists)
        PK: prompt?.PK || null,
        Enabled: prompt?.Enabled ?? null,
        Prompt: prompt?.Prompt || null,
        UserMessageTemplate: prompt?.UserMessageTemplate || null
      };
    }
  });
}

await categoryPrompts.setValue(merged);
if (lastEditedCategory.value == null) {
  await lastEditedCategory.setValue(merged[0]);
  listCategories.setValue(0);
} else {
  listCategories.setValue(lastEditedCategory.value.CategoryID);
}
