<ModalFrame
  id="modalUnsavedPrompt"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text id="modalTitle3" value="### Unsaved Prompt" verticalAlign="center" />
    <Button
      id="modalCloseButton3"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="901524ce"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalUnsavedPrompt"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text2"
      style={{ ordered: [{ color: "danger" }] }}
      value="**Warning!**"
      verticalAlign="center"
    />
    <Text
      id="text1"
      value={
        'There is an unsaved prompt for the **{{ lastEditedCategory.value == null ? "" : lastEditedCategory.value.CategoryName }}** category.\n\nSave the prompt or discard the changes?'
      }
      verticalAlign="center"
    />
  </Body>
  <Footer>
    <Button id="buttonAdd2" text="Save">
      <Event
        id="84ffa826"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "saveSearchPrompt.trigger({\n  onSuccess: function (data) {\n    queryPromptGet.trigger();\n    queryCategoryPrompts.trigger();\n    lastEditedCategory.setValue(listCategories.selectedItem);\n    lastEditedPrompt.setValue(listCategories.selectedItem.Prompt);\n    lastEditedMessageTemplate.setValue(listCategories.selectedItem.UserMessageTemplate);\n    lastEditedEnabled.setValue(listCategories.selectedItem.Enabled);\n    isSearchPromptEdited.setValue(false);\n    modalUnsavedPrompt.hide();\n  }\n});",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button4"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Discard"
    >
      <Event
        id="d328175b"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalUnsavedPrompt"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="4157e79d"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "lastEditedCategory.setValue(listCategories.selectedItem);\nlastEditedPrompt.setValue(listCategories.selectedItem.Prompt);\nlastEditedMessageTemplate.setValue(listCategories.selectedItem.UserMessageTemplate);\nlastEditedEnabled.setValue(listCategories.selectedItem.Enabled);\nisSearchPromptEdited.setValue(false);",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
