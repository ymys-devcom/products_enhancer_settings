/* queryPromptUpdate.trigger({
  additionalScope: {
    code: "sonar-search",
    text: textSite.value
  },
  onSuccess: function(data) { */ 
    queryPromptUpdate.trigger({
      additionalScope: {
        code: "site",
        text: textSite.value
      },
      onSuccess: function(data) {
        querySiteGet.trigger();
        queryPromptUpdate.trigger({
          additionalScope: {
            code: "combine",
            text: textCombine.value
          },
          onSuccess: function(data) {
            queryCombineGet.trigger();
            if (isSearchPromptEdited.value) {
              saveSearchPrompt.trigger({
                onSuccess: function(data) {
                  queryCategoryPrompts.trigger();
                  queryPromptGet.trigger();
                  //utils.showNotification({
                  //  title: "Prompts saved successfully",
                  //  notificationType: 'success'
                  //});
                  // message is displayed from the script 
                },
                onFailure: function (error) {
                  utils.showNotification({
                    title: "Prompts failed to save.",
                    description: "Prompts failed to save. Please try again later of try contacting a support team. Error details: " + error.message,
                    notificationType: 'error',
                    duration: 10
                  })
                }
              });
            } else {
              utils.showNotification({
                title: "Prompts saved successfully",
                notificationType: 'success'
              });
              //utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2");
            }
          },
          onFailure: function (error) {
            utils.showNotification({
              title: "Prompts failed to save.",
              description: "Prompts failed to save. Please try again later of try contacting a support team. Error details: " + error.message,
              notificationType: 'error',
              duration: 10
            })
          }
        })
      },
      onFailure: function (error) {
        utils.showNotification({
          title: "Prompts failed to save.",
          description: "Prompts failed to save. Please try again later of try contacting a support team. Error details: " + error.message,
          notificationType: error,
          duration: 10        
        })
      }
    })
  /*},
  onFailure: function (error) {
    utils.showNotification({
      title: "Prompts failed to save.",
      description: "Prompts failed to save. Please try again later of try contacting a support team. Error details: " + error.message,
      notificationType: error,
      duration: 10      
    });
  }
})*/