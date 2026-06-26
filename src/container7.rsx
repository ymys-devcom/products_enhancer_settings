<Container
  id="container7"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  margin="0"
  padding="12px"
  showBody={true}
  showBorder={false}
  showHeader={true}
>
  <Header>
    <Text
      id="containerTitle7"
      value="#### Global & Category-specific Search AI Prompts"
      verticalAlign="center"
    />
  </Header>
  <View id="a8f4e" viewKey="View 1">
    <TextInput
      id="textCategorySearch"
      label="Category"
      labelPosition="top"
      placeholder="Quick Lookup"
      showClear={true}
    />
    <Container
      id="group1"
      _direction="vertical"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "rgba(255, 255, 255, 0)" }] }}
    >
      <View id="3626a" viewKey="View 1">
        <TextArea
          id="textSearchPrompt"
          label="Search Prompt ({{ listCategories.selectedLabel }})"
          labelPosition="top"
          minLines="25"
          placeholder="Enter value"
          required={true}
          value="{{ lastEditedCategory.value.Prompt }}"
        >
          <Event
            id="69e500b2"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "true" }] }}
            pluginId="isSearchPromptEdited"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="a742489c"
            event="blur"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="lastEditedPrompt"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
        </TextArea>
        <TextInput
          id="textUserMessageTemplate"
          disabled="{{ listCategories.value == 0 }}"
          inputTooltip={
            'Use %% to include a property. \nExample: "UPC: %PK%, Product: %name%, Brand: %brand%, Caliber: %caliber%" '
          }
          label="User Message Template"
          labelPosition="top"
          placeholder="Enter value"
          required="{{ lastEditedCategory.value.CategoryID > 0 }}"
          value="{{ lastEditedCategory.value.UserMessageTemplate }}"
        >
          <Event
            id="5b81e3ce"
            event="blur"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="lastEditedMessageTemplate"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="e6a35bf5"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "true" }] }}
            pluginId="isSearchPromptEdited"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
        </TextInput>
        <Checkbox
          id="checkboxEnabled"
          disabled="{{ listCategories.value == 0 }}"
          label="Enabled"
          labelWidth="100"
          value="{{ lastEditedCategory.value.Enabled == true }}"
        >
          <Event
            id="9643275d"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="lastEditedEnabled"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="f4e50a67"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "true" }] }}
            pluginId="isSearchPromptEdited"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
        </Checkbox>
        <Button
          id="buttonSaveSearchPrompt"
          disabled="{{ !isSearchPromptEdited.value || textSearchPrompt.invalid || textUserMessageTemplate.invalid }}"
          hidden={'{{ !current_user.groups.some(g => g.name == "admin") }}'}
          text="Update"
        >
          <Event
            id="ffd5fbc7"
            event="click"
            method="trigger"
            params={{ ordered: [] }}
            pluginId="saveSearchPrompt"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
    <Checkbox
      id="checkboxShowConfigured"
      label="Customized Only"
      labelWidth="100"
      value="true"
    />
    <Listbox
      id="listCategories"
      captionByIndex=""
      colorByIndex={
        '{{ item.Enabled == true ? theme.primary : (item.Enabled == false ? "#ccc" :"") }}'
      }
      data="{{ categoryPrompts.value }}"
      disabled=""
      disabledByIndex=""
      emptyMessage="No options"
      fallbackTextByIndex=""
      hiddenByIndex="{{ (checkboxShowConfigured.value && item.Prompt == null) || (!item.CategoryName.toLowerCase().includes(textCategorySearch.value.trim().toLowerCase())) }}"
      hideLabel={true}
      iconByIndex={
        '{{ item.CategoryID == 0 ? "/icon:bold/programming-web" : (item.Prompt != null ? (item.Enabled == true ? "/icon:bold/interface-validation-check-square-1-alternate" : "/icon:bold/interface-geometric-square-alternate") : "") }}'
      }
      labelPosition="top"
      labels="{{ item.CategoryName }}"
      showSelectionIndicator={true}
      style={{ ordered: [] }}
      value="{{ self.values[0] }}"
      values="{{ item.CategoryID }}"
    >
      <Event
        id="90ad1dbd"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: "if (isSearchPromptEdited.value) {\n    modalUnsavedPrompt.show();\n} else {\n    lastEditedCategory.setValue(listCategories.selectedItem);\n    lastEditedPrompt.setValue(listCategories.selectedItem.Prompt);\n    lastEditedMessageTemplate.setValue(listCategories.selectedItem.UserMessageTemplate);\n    lastEditedEnabled.setValue(listCategories.selectedItem.Enabled);\n    isSearchPromptEdited.setValue(false);\n}",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Listbox>
  </View>
</Container>
