Feature: End to End file
  Background:
  Scenario Outline: Create Pet flow
    * def id = <id>
    * def Name = '<Name>'
    * def Status = '<Status>'
    * def CategoryId = <CategoryId>
    * def Category = '<Category>'
    * def TagId = <TagId>
    * def TagName = '<TagName>'
    * def photoUrl = '<photoUrl>'
    * def createPetflow = call read('file:src/test/Template.feature@CreateRetrievePet') {'name' : #(Name), 'id': #(id), 'status': #(Status), 'categoryid': #(CategoryId), 'category': #(Category), 'tagid': #(TagId), 'tagname': #(TagName), 'photourl': #(photoUrl) }
    Examples:
      | id  | Name    | Status    | CategoryId | Category | TagId | TagName  | photoUrl                               |
      | 101 | Bruno   | available | 1          | Dog      | 1     | Domestic | https://example.com/photos/bruno.jpg   |
      | 102 | Summers | pending   | 2          | Cat      | 2     | Persian  | https://example.com/photos/summers.jpg |
      | 103 | Snick   | sold      | 3          | Bird     | 3     | Parrot   | https://example.com/photos/snick.jpg   |
      | 104 | Rocky   | available | 4          | Dog      | 4     | Bulldog  | https://example.com/photos/rocky.jpg   |
      | 105 | Lunaa    | pending   | 5          | Cat      | 5     | Siamese  | https://example.com/photos/luna.jpg    |