
# Recipe Browser
A UIKit app to browse recipes by category, read the full recipe and save
favorites.
**Author:** Lina
## API
needed)
## Screens
[TheMealDB](https://themealdb.com/documentation) (free test key, no account
11 / 38
| List | Loading | Error |
| --- | --- | --- |
| ![](Screenshots/list.png) | ![](Screenshots/loading.png) | ![]
(Screenshots/error.png) |
| Detail | Filter | Favorites |
| --- | --- | --- |
| ![](Screenshots/detail.png) | ![](Screenshots/filter.png) | ![]
(Screenshots/favorites.png) |
## Swift packages
- **Kingfisher**: downloads and caches recipe photos, and cancels old
downloads
when a cell is reused, so no wrong image shows after scrolling.
## Topics used
UITabBarController, UINavigationController, modal Filter screen, custom
delegate,
URLSession + Codable with CodingKeys, custom UITableViewCell, Auto Layout
with
stack views (Storyboard only), loading and error states, SPM.
