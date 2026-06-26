await textSearchPrompt.validate();
await textUserMessageTemplate.validate();
if (textSearchPrompt.invalid || textUserMessageTemplate.invalid) {
  return
}

if (lastEditedCategory.value.CategoryID == 0) {
  // global search
  
  queryPromptUpdate.trigger({
    additionalScope: {
      code: "sonar-search",
      text: lastEditedPrompt.value
    },
    onSuccess: function(data) {
      isSearchPromptEdited.setValue(false);
      queryPromptGet.trigger();
      utils.showNotification({
        title: "Prompts saved successfully",
        notificationType: 'success'
      });
      //utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2");
    },
    onFailure: function (error) {
      utils.showNotification({
        title: "Prompts failed to save.",
        description: "Prompts failed to save. Please try again later of try contacting a support team. Error details: " + error.message,
        notificationType: error,
        duration: 10      
      });
    }
  })
} else {
  queryCategoryPromptUpdate.trigger({
    additionalScope: {
      key: "CATEGORY#" + lastEditedCategory.value.CategoryID,
      prompt: lastEditedPrompt.value,
      messageTemplate: lastEditedMessageTemplate.value,
      enabled: lastEditedEnabled.value
    },
    onSuccess: function(data) {
      isSearchPromptEdited.setValue(false);
      queryCategoryPrompts.trigger();
      queryPromptGet.trigger();
      utils.showNotification({
        title: "Prompts saved successfully",
        notificationType: 'success'
      });
    },
    onFailure: function (error) {
      utils.showNotification({
        title: "Prompts failed to save.",
        description: "Prompts failed to save. Please try again later of try contacting a support team. Error details: " + error.message,
        notificationType: error,
        duration: 10      
      });
    }
  })
  
}