<ModalFrame
  id="modalSite"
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
    <Text id="modalTitle2" value="### Site to Ignore" verticalAlign="center" />
    <Button
      id="modalCloseButton2"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="4efe6115"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalSite"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextInput
      id="urlValue"
      iconBefore="bold/interface-link"
      label="URL"
      labelWidth="10"
      patternType="url"
      placeholder="xyz.com"
      value="{{suppressSite.value}}"
    >
      <Event
        id="91c624c3"
        event="submit"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="suppress_add"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
  </Body>
  <Footer>
    <Button id="buttonAdd" text="Add">
      <Event
        id="ba3f1666"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="suppress_add"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button3"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="a7c6e62c"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalSite"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
