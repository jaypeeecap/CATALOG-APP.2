# Catalog App

MOBPROG Lab 02: Responsive Catalog UI

## Layout choices and breakpoints
I used LayoutBuilder to choose the layout based on the available width. Below 600 px, the catalog shows a ListView.builder of ProductTiles, which suits narrow phone screens. From 600 to 839 px, it switches to a two-column GridView.builder of ProductCards, and from 840 px up it shows three columns. These breakpoints follow the Material 3 window size classes. Light and dark themes are built from one seed color using ColorScheme.fromSeed, with a toggle in the AppBar. Every image has a semantic label, and icon buttons have tooltips.

## Screenshots

**List layout**
![List](Screenshot%202026-11-30%20150504.png)

**Two-column grid**
![Two columns](Screenshot%202026-11-30%20150554.png)

**Three-column grid**
![Three columns](Screenshot%202026-11-30%20150603.png)

**Detail screen**
![Detail](Screenshot%202026-11-30%20150543.png)

**Dark mode**
![Dark mode](Screenshot%202026-11-30%20150614.png)
