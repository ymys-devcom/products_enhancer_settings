if (urlValue.value.trim().length == 0) {
  utils.showNotification({title: "URL cannot be empty. Please fill in the value and try again.", notificationType: "warning" });
} else {
  await suppressSite.setValue(urlValue.value.trim());
  querySuppressAdd.trigger();
  modalSite.hide();
} 