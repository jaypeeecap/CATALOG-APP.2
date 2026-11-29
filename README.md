# Catalog App

MOBPROG Lab 02: Responsive Catalog UI

## Layout choices and breakpoints
I used LayoutBuilder to choose the layout based on the available width. Below 600 px, the catalog shows a ListView.builder of ProductTiles, which suits narrow phone screens. From 600 to 839 px, it switches to a two-column GridView.builder of ProductCards, and from 840 px up it shows three columns. These breakpoints follow the Material 3 window size classes. Light and dark themes are built from one seed color using ColorScheme.fromSeed, with a toggle in the AppBar. Every image has a semantic label, and icon buttons have tooltips.

## Screenshots
![List](list.png)
![Two columns](grid2.png)
![Three columns](grid3.png)
![Detail](detail.png)
![Dark mode](dark.png)
