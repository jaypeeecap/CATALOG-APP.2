# Catalog App

MOBPROG Lab 02: Responsive Catalog UI<img width="294" height="617" alt="Screenshot 2026-11-30 150614" src="https://github.com/user-attachments/assets/af04b000-e37e-4ba8-a8fa-79399154624a" />
<img width="307" height="618" alt="Screenshot 2026-11-30 150543" src="https://github.com/user-attachments/assets/8440d1e0-0b02-4304-855c-305ad95e0dd8" />
<img width="489" height="387" alt="Screenshot 2026-11-30 150603" src="https://github.com/user-attachments/assets/0b784bf4-55a9-4583-8a73-30493d9d7f31" />
<img width="459" height="480" alt="Screenshot 2026-11-30 150554" src="https://github.com/user-attachments/assets/629ccf85-b1f8-4c0a-839c-0284429d865c" />
<img width="301" height="595" alt="Screenshot 2026-11-30 150504" src="https://github.com/user-attachments/assets/20ff8914-664a-4772-b7ef-bb32694fe7be" />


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
