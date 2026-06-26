<App>
  <Include src="./functions.rsx" />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <Include src="./src/modalSite.rsx" />
  <Include src="./src/modalUnsavedPrompt.rsx" />
  <Frame
    id="$main"
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Spacer id="spacer1" />
    <Breadcrumbs
      id="breadcrumbs1"
      itemMode="static"
      marginType="normal"
      value="{{ retoolContext.appUuid }}"
    >
      <Option
        id="c9776"
        appTarget="cc50973a-58a9-11ef-9cb0-87e03f65eba2"
        itemType="app"
        label="Product Enhancer Queue"
      >
        <Event
          id="f0260938"
          event="click"
          method="openApp"
          params={{
            ordered: [
              { uuid: "cc50973a-58a9-11ef-9cb0-87e03f65eba2" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Option>
      <Option
        id="b1007"
        appTarget="95d4727c-b0a5-11ef-ac92-47b7eb634059"
        itemType="custom"
        label="Settings"
      />
    </Breadcrumbs>
    <Spacer id="spacer2" />
    <Container
      id="group2"
      _align="center"
      _gap="0px"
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
        <Text
          id="containerTitle3"
          _disclosedFields={{ array: ["color"] }}
          marginType="normal"
          style={{ ordered: [] }}
          value="### Product Enhancer Settigns"
          verticalAlign="center"
        />
        <Button
          id="button1"
          heightType="auto"
          hidden={'{{ !current_user.groups.some(g => g.name == "admin") }}'}
          iconBefore="bold/computer-storage-floppy-disk"
          text="Save"
        >
          <Event
            id="4f2a0f46"
            event="click"
            method="trigger"
            params={{ ordered: [] }}
            pluginId="savePrompts"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
    <Spacer id="spacer3" />
    <Container
      id="tabbedContainer1"
      currentViewKey="{{ self.viewKeys[0] }}"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hoistFetching={true}
      padding="12px"
      showBody={true}
      showHeader={true}
    >
      <Header>
        <Tabs
          id="tabs1"
          itemMode="static"
          navigateContainer={true}
          targetContainerId="tabbedContainer1"
          value="{{ self.values[0] }}"
        >
          <Option id="169af" value="Tab 1" />
          <Option id="7a5d7" value="Tab 2" />
          <Option id="b71b5" value="Tab 3" />
        </Tabs>
      </Header>
      <View
        id="4c201"
        disabled={false}
        hidden={false}
        iconPosition="left"
        viewKey="Search Prompts"
      >
        <Include src="./src/container7.rsx" />
      </View>
      <View id="a767c" viewKey="Processing Prompts">
        <Container
          id="container4"
          _direction="vertical"
          _gap="24px"
          _type="stack"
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
              id="containerTitle4"
              value="#### Product Processing AI Prompts"
              verticalAlign="center"
            />
          </Header>
          <View id="3bf67" viewKey="View 1">
            <TextArea
              id="textSite"
              autoResize={true}
              label="Retrieve the attributes based on the raw product details content"
              labelPosition="top"
              margin="0"
              minLines={2}
              placeholder="Enter value"
              value="{{promptSite.value}}"
            />
            <TextArea
              id="textCombine"
              autoResize={true}
              label="Generate a summarized product based on the previously prepared products"
              labelPosition="top"
              margin="0"
              minLines={2}
              placeholder="Enter value"
              value="{{promptCombine.value}}"
            />
          </View>
        </Container>
      </View>
      <View id="b8b17" viewKey="Suppressed Sites">
        <Container
          id="container6"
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
              id="containerTitle6"
              heightType="fixed"
              value="#### Suppress websites from being considered as a source of information"
              verticalAlign="center"
            />
            <Button
              id="button2"
              iconBefore="bold/interface-add-1"
              style={{ ordered: [] }}
              styleVariant="outline"
              text="Add to Ignore"
            >
              <Event
                id="6cfaf768"
                event="click"
                method="show"
                params={{ ordered: [] }}
                pluginId="modalSite"
                type="widget"
                waitMs="0"
                waitType="debounce"
              />
            </Button>
          </Header>
          <View id="bf3a3" viewKey="View 1">
            <ListViewBeta
              id="listSites"
              _primaryKeys="{{ i }}"
              data="{{ supressSites.value }}"
              heightType="auto"
              itemWidth="200px"
              margin="0"
              maxHeight="100vh"
              numColumns={3}
              padding="0"
            >
              <Container
                id="container5"
                footerPadding="4px 12px"
                headerPadding="4px 12px"
                margin="0"
                padding="0"
                showBody={true}
              >
                <Header>
                  <Text
                    id="containerTitle5"
                    value="#### {{ item }}"
                    verticalAlign="center"
                  />
                </Header>
                <View id="320e0" viewKey="View 1">
                  <ButtonGroup2
                    id="buttonGroup1"
                    alignment="right"
                    heightType="auto"
                    overflowPosition={2}
                  >
                    <ButtonGroup2-Button
                      id="251ce"
                      backgroundColor="{{ theme.surfacePrimary }}"
                      borderColor="{{ theme.surfacePrimary }}"
                      hidden="true"
                      icon="bold/interface-edit-write-1"
                      iconPosition="replace"
                      styleVariant="custom"
                      text="Edit"
                    />
                    <ButtonGroup2-Button
                      id="41166"
                      icon="bold/interface-delete-1"
                      iconPosition="replace"
                      styleVariant="transparent"
                      text="Delete"
                    >
                      <Event
                        id="ee9a9d99"
                        event="click"
                        method="run"
                        params={{
                          ordered: [
                            {
                              src: 'querySuppressDelete.trigger({\n  additionalScope: {\n    siteToRemove: item.site\n  },\n  onSuccess: function(data) {\n    utils.showNotification({title: "Site removed", notificationType: "success"});\n    querySuppressGet.trigger();\n  }\n});',
                            },
                          ],
                        }}
                        pluginId=""
                        type="script"
                        waitMs="0"
                        waitType="debounce"
                      />
                    </ButtonGroup2-Button>
                  </ButtonGroup2>
                  <Link
                    id="link2"
                    iconAfter="bold/interface-link-square-alternate"
                    showUnderline="hover"
                    style={{
                      ordered: [
                        { text: "rgba(0, 0, 0, 1)" },
                        { icon: "primary" },
                        { hoverText: "primary" },
                      ],
                    }}
                    text="{{ item.site }}"
                    textSize="default"
                  >
                    <Event
                      id="5c02c2ad"
                      event="click"
                      method="openUrl"
                      params={{
                        ordered: [
                          {
                            url: '{{ item.site.startsWith("http") ? item.site : "https://" + item.site}}',
                          },
                          {
                            options: {
                              ordered: [
                                { newTab: true },
                                { forceReload: false },
                              ],
                            },
                          },
                        ],
                      }}
                      pluginId=""
                      type="util"
                      waitMs="0"
                      waitType="debounce"
                    />
                  </Link>
                </View>
              </Container>
            </ListViewBeta>
          </View>
        </Container>
      </View>
    </Container>
    <Link
      id="link1"
      marginType="normal"
      text="Cancel and go Back"
      textSize="default"
    >
      <Event
        id="4c63d074"
        event="click"
        method="openApp"
        params={{
          ordered: [
            { uuid: "cc50973a-58a9-11ef-9cb0-87e03f65eba2" },
            {
              options: {
                ordered: [
                  {
                    queryParams: [
                      { ordered: [{ key: "_embed" }, { value: "true" }] },
                    ],
                  },
                ],
              },
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Frame>
</App>
