# Flutter Deck Howest Template

This template can be used for:
1. Students and Teachers at Howest that want to create a presentation with Flutter Deck
2. All Flutter devs, that want to learn how to create templates for Flutter deck

## Getting started
### Styling and templates

The Howest colors and fonts can be found in the `howest_style.dart` file. The preconfigured template slides are found in the `templates` folder. Currently there are 3 types of slides preconfigured:

* A title slide
* A subtitle slide
* A content slide

An unordered list item widget can also be found under templates in case you want to make an unordered list in your slide content. 

### Adding slides

The slides folder will hold your slide content. This is the widget that you will create, customize and pass to one of the templates of your choosing. 

In the `main.dart file`, you can find the FlutterDeckApp widget which has a property named `slides`. This propery expects a `List<Widget>`. Add as many template slides as you want to this list with your own content. 

Some slides have been added as an example. 