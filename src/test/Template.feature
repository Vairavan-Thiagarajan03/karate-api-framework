Feature: Template feature file

  Background:
    * def req = read('file:src/test/requestBody.json')


  @CreateRetrievePet
  Scenario:
    * set req.id = id
    * set req.name = name
    * set req.status = status
    * set req.category.id = categoryid
    * set req.category.name = category
    * set req.tags[0].id = tagid
    * set req.tags[0].name = tagname
    * set req.photoUrls[0] = photourl
    * def create = call read('file:src/test/Common.feature@Create') { 'req' : #(req) }
    * def receive = call read('file:src/test/Common.feature@Retrieve') { 'id' : #(id) }
    * karate.log(receive.response)

