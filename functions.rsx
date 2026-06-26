<GlobalFunctions>
  <State
    id="promptSearch"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{queryPromptGet.data.Items[0].text}}"
  />
  <State
    id="promptSite"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{querySiteGet.data.Items[0].text}}"
  />
  <State
    id="promptCombine"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{queryCombineGet.data.Items[0].text}}"
  />
  <State
    id="supressSites"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ querySuppressGet.data.Items }}"
  />
  <State
    id="suppressSite"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="null"
  />
  <JavascriptQuery
    id="suppress_add"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/suppress_add.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="saveSearchPrompt"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/saveSearchPrompt.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="savePrompts"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/savePrompts.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <DynamoQuery
    id="queryPromptGet"
    customParameters={
      '{\n\tTableName: "Prompts",\n\tKeyConditionExpression: "PK = :c",\n\tExpressionAttributeValues: {":c": "{{code}}"}\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ code: "sonar-search" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_prompt_get"
    playgroundQueryUuid="795d369e-68ba-4cf6-9836-31b6d83f0f9b"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
  >
    <Event
      id="4736e594"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="prepareCategoryPrompts"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </DynamoQuery>
  <DynamoQuery
    id="querySiteGet"
    customParameters={
      '{\n\tTableName: "Prompts",\n\tKeyConditionExpression: "PK = :c",\n\tExpressionAttributeValues: {":c": "{{code}}"}\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ code: "site" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_prompt_get"
    playgroundQueryUuid="795d369e-68ba-4cf6-9836-31b6d83f0f9b"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <DynamoQuery
    id="queryCombineGet"
    customParameters={
      '{\n\tTableName: "Prompts",\n\tKeyConditionExpression: "PK = :c",\n\tExpressionAttributeValues: {":c": "{{code}}"}\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ code: "combine" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_prompt_get"
    playgroundQueryUuid="795d369e-68ba-4cf6-9836-31b6d83f0f9b"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <DynamoQuery
    id="queryPromptUpdate"
    customParameters={
      '{\n    "TableName" : "Prompts",\n    "Key" : {\n      "PK" : "{{code}}"\n    },\n    "UpdateExpression" : "set #text = :t",\n    "ExpressionAttributeNames": { "#text": "text" },\n    "ExpressionAttributeValues" : { ":t": "{{text}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [{ code: "{{code}}" }, { text: "{{text}}" }],
    }}
    isImported={true}
    method="updateItem"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_prompt_update"
    playgroundQueryUuid="d5957ec1-3e4e-415a-9bbf-cbb9b2fd397c"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
  >
    <Event
      id="d785aa63"
      enabled="false"
      event="success"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "success" },
                { title: "Prompts Saved" },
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
    <Event
      id="7e86f84c"
      enabled="false"
      event="success"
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
  </DynamoQuery>
  <DynamoQuery
    id="_2del_querySiteUpdate"
    customParameters={
      '{\n    "TableName" : "Prompts",\n    "Key" : {\n      "PK" : "{{code}}"\n    },\n    "UpdateExpression" : "set #text = :t",\n    "ExpressionAttributeNames": { "#text": "text" },\n    "ExpressionAttributeValues" : { ":t": "{{text}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [{ code: "site" }, { text: "{{textSite.value}}" }],
    }}
    isImported={true}
    method="updateItem"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_prompt_update"
    playgroundQueryUuid="d5957ec1-3e4e-415a-9bbf-cbb9b2fd397c"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="58ffb4c2"
      event="success"
      method="trigger"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { onSuccess: null },
                { onFailure: null },
                { additionalScope: null },
              ],
            },
          },
        ],
      }}
      pluginId="_2del_queryCombineUpdate"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </DynamoQuery>
  <DynamoQuery
    id="_2del_queryCombineUpdate"
    customParameters={
      '{\n    "TableName" : "Prompts",\n    "Key" : {\n      "PK" : "{{code}}"\n    },\n    "UpdateExpression" : "set #text = :t",\n    "ExpressionAttributeNames": { "#text": "text" },\n    "ExpressionAttributeValues" : { ":t": "{{text}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [{ code: "combine" }, { text: "{{textCombine.value}}" }],
    }}
    isImported={true}
    method="updateItem"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_prompt_update"
    playgroundQueryUuid="d5957ec1-3e4e-415a-9bbf-cbb9b2fd397c"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="d13714f2"
      event="success"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "success" },
                { title: "Prompts Saved" },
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
    <Event
      id="a1667841"
      event="success"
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
  </DynamoQuery>
  <DynamoQuery
    id="querySuppressGet"
    customParameters={
      '{\n\tTableName: "Suppressions",\n\tKeyConditionExpression: "PK = :s",\n\tExpressionAttributeValues: {":s": "site"},\n    ProjectionExpression: "site"\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isImported={true}
    playgroundQueryName="product_publisher_suppressions_get"
    playgroundQueryUuid="a358bdb8-e52d-43b0-a9bb-50e631518a13"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    table="Products"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <DynamoQuery
    id="querySuppressAdd"
    customParameters={
      '{\n    "TableName": "Suppressions",\n    "Item": {\n        "PK": "site",\n        "site": "{{site}}"\n    }\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ site: "{{suppressSite.value}}" }] }}
    isImported={true}
    method="putItem"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_suppressions_add"
    playgroundQueryUuid="463697fe-cba1-444c-ac97-6ae2b50cbef1"
    queryDisabled="{{ suppressSite.value == null }}"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    showUpdateSetValueDynamicallyToggle={false}
    table="Products"
    transformer="// Query results are available as the `data` variable
return data"
    updateSetValueDynamically={true}
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="5567a40a"
      event="success"
      method="setValue"
      params={{ ordered: [{ value: "null" }] }}
      pluginId="suppressSite"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="afeebb29"
      event="success"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "success" },
                { title: "Site added to suppress list" },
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
    <Event
      id="e70d2255"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="querySuppressGet"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </DynamoQuery>
  <DynamoQuery
    id="querySuppressDelete"
    customParameters={
      '{\n    "TableName" : "Suppressions",\n    "Key" : {\n      "PK" : "site",\n      "site": "{{site}}"\n    },\n    "ReturnValues" : "NONE"\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ site: "{{ siteToRemove }}" }] }}
    isImported={true}
    method="deleteItem"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_suppressions_remove"
    playgroundQueryUuid="70a7ebf6-5d67-464b-8940-2dc5c7eb9fa2"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.52.1"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    table="Prompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <SqlQueryUnified
    id="queryCategories"
    enableTransformer={true}
    importedQueryInputs={{ ordered: [{ BrandCode: "1" }] }}
    isImported={true}
    playgroundQueryName="lookup_service_categories"
    playgroundQueryUuid="813266cd-d047-4568-bcb1-c13c222118df"
    query={include("./lib/queryCategories.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    transformer={
      'return [{CategoryID: 0, CategoryName: "ALL CATEGORIES"}].concat(formatDataAsArray(data));'
    }
    warningCodes={[]}
  >
    <Event
      id="b9f24587"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="prepareCategoryPrompts"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <DynamoQuery
    id="queryCategoryPrompts"
    isImported={true}
    method="scan"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_category_promts_get"
    playgroundQueryUuid="6aabd406-26e5-449d-9064-8d0d08167bbc"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.114.13"
    showSuccessToaster={false}
    table="CategoryPrompts"
  >
    <Event
      id="9221a0d5"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="prepareCategoryPrompts"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </DynamoQuery>
  <State id="isSearchPromptEdited" value="false" />
  <State id="lastEditedCategory" value="null" />
  <State id="lastEditedPrompt" value="null" />
  <State id="lastEditedMessageTemplate" value="null" />
  <State id="lastEditedEnabled" value="null" />
  <JavascriptQuery
    id="prepareCategoryPrompts"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/prepareCategoryPrompts.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="categoryPrompts" value="[]" />
  <DynamoQuery
    id="queryCategoryPromptUpdate"
    customParameters={
      '{\n    "TableName" : "CategoryPrompts",\n    "Key" : {\n      "PK" : "{{key}}"\n    },\n    "UpdateExpression" : "set #systemPrompt = :p, #userMessageTemplate = :t, , #enabled = :e",\n    "ExpressionAttributeNames": { "#systemPrompt": "systemPrompt", "#userMessageTemplate": "userMessageTemplate", "#enabled": "enabled"},\n    "ExpressionAttributeValues" : { ":p": "{{systemPrompt}}", ":t": "{{userMessageTemplate}}" , ":e": "{{enabled}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
    }
    enableTransformer={true}
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { key: "{{ key }}" },
        { systemPrompt: "{{ prompt }}" },
        { userMessageTemplate: "{{ messageTemplate }}" },
        { enabled: "{{ enabled }}" },
      ],
    }}
    isImported={true}
    method="updateItem"
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_category_prompt_update"
    playgroundQueryUuid="44ac144e-2363-4800-a6fa-d18b92756a2e"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    table="CategoryPrompts"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
  />
</GlobalFunctions>
