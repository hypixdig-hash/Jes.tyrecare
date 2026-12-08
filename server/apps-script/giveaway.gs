function doPost(event) {
  const properties = PropertiesService.getScriptProperties();
  const secret = properties.getProperty('GIVEAWAY_SHARED_SECRET');
  let lock;

  try {
    const entry = JSON.parse(event.postData.contents);
    if (!secret || entry.secret !== secret) return json({ok: false});

    const key = typeof entry.requestId === 'string' &&
      /^(\d{13})-[a-f0-9-]{36}$/.exec(entry.requestId);
    if (!key) return json({ok: false});
    const started = Number(key[1]);
    const age = Date.now() - started;
    const clockTolerance = 5 * 60 * 1000;
    if (age < -clockTolerance || age > 24 * 60 * 60 * 1000) return json({ok: false});

    lock = LockService.getScriptLock();
    if (!lock.tryLock(1000)) return json({ok: false});

    const form = FormApp.openById(properties.getProperty('GIVEAWAY_FORM_ID'));
    const nameItem = form.getItemById(Number(properties.getProperty('GIVEAWAY_NAME_ITEM_ID')));
    const phoneItem = form.getItemById(Number(properties.getProperty('GIVEAWAY_PHONE_ITEM_ID')));
    const remarksItem = form.getItemById(Number(properties.getProperty('GIVEAWAY_REMARKS_ITEM_ID')));
    const marker = ' | Entry reference: ' + entry.requestId;

    // The marker is saved with the entry, even if PHP never receives the reply.
    const existing = form.getResponses(new Date(started - clockTolerance)).find(response => {
      const remarks = response.getResponseForItem(remarksItem);
      return remarks && String(remarks.getResponse()).endsWith(marker);
    });
    if (existing) return json({ok: true, responseId: existing.getId()});
    if (!form.isAcceptingResponses()) return json({ok: false});

    const saved = form.createResponse()
      .withItemResponse(textResponse(nameItem, entry.name))
      .withItemResponse(textResponse(phoneItem, entry.mobileNumber))
      .withItemResponse(textResponse(remarksItem, entry.remarks + marker))
      .submit();
    const responseId = saved.getId();
    return json(responseId ? {ok: true, responseId} : {ok: false});
  } catch (error) {
    return json({ok: false});
  } finally {
    if (lock && lock.hasLock()) lock.releaseLock();
  }
}

function textResponse(item, value) {
  if (item.getType() === FormApp.ItemType.PARAGRAPH_TEXT) {
    return item.asParagraphTextItem().createResponse(value);
  }
  return item.asTextItem().createResponse(value);
}

function json(body) {
  return ContentService.createTextOutput(JSON.stringify(body))
    .setMimeType(ContentService.MimeType.JSON);
}

// Run from the Apps Script editor to find the FormApp item IDs.
function listGiveawayFormItems() {
  const formId = PropertiesService.getScriptProperties().getProperty('GIVEAWAY_FORM_ID');
  FormApp.openById(formId).getItems().forEach(item => {
    console.log(item.getId() + ' ' + item.getType() + ' ' + item.getTitle());
  });
}
