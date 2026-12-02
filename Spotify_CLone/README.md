# Spotify Clone - Relational Database Design

A simplified SQL database schema representing the backend architecture of a music streaming platform like Spotify. 

## 🛠️ Tech Stack
* **Database:** MySQL
* **Language:** SQL (DDL)

## Entity Relation Diagram 
Here is the Entity-Relationship Diagram (ERD) visualizing how the tables interact:

![Spotify Clone ER Diagram](./ERD_Disagram.png)



## 📐 Database Architecture
This project implements standard relational data integrity constraints including Primary Keys, Foreign Keys (`ON DELETE CASCADE`), and handles a Many-to-Many relationship using a junction table.

### Entities & Relationships
* **Users & Playlists (1:N):** One user can create multiple playlists.
* **Artists & Songs (1:N):** An artist can release multiple tracks.
* **Playlists & Songs (M:N):** A playlist contains many songs, and a song can appear across multiple playlists. Resolved via the `Playlist_Songs` bridge table.

