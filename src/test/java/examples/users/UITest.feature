Feature: browser automation 1

Background:
	* def session = { capabilities: { browserName: 'chrome' }, desiredCapabilities: { browserName: 'chrome' } }
	* configure driver = { type: 'chromedriver', webDriverSession: '#(session)', start: false, webDriverUrl: '#(hub)' }

Scenario: add an item to the sample to-do app

  Given driver 'https://www.testmuai.com/selenium-playground/todo-app/'
  And click('input[name=li1]')
  And click('input[name=li2]')
  And input('#sampletodotext', 'Yey, Lets add it to list')
  When click('#addbutton')
  Then waitForText('input[name=li6] + span', 'Yey, Lets add it to list')
