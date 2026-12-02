-- Created a database
CREATE DATABASE Spotify_Clone;
USE Spotify_Clone;

-- Created Table name user which contains user info
CREATE TABLE Users (
	User_ID INT AUTO_INCREMENT PRIMARY KEY ,
	User_Name VARCHAR(100) UNIQUE NOT NULL,
 Email VARCHAR(100) UNIQUE NOT NULL,
 PWD VARCHAR(100) NOT NULL,
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

-- Created Table name Artist which contains artist info
CREATE TABLE Artist (
	Artist_ID INT AUTO_INCREMENT PRIMARY KEY,
    Artist_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PWD VARCHAR(100) NOT NULL 
    );

-- Created Table name Songs which contains song info
CREATE TABLE Songs (
	Song_ID INT AUTO_INCREMENT PRIMARY KEY,
    Song_Name VARCHAR(100) NOT NULL,
    Duration TIME ,
	Artist_ID INT NOT NULL,
    CONSTRAINT FK_Songs_Artist FOREIGN KEY (Artist_ID) 
        REFERENCES Artist(Artist_ID) 
        ON DELETE CASCADE
);

-- Created Table name Playlist which contains playlist info
CREATE TABLE Playlist (
	Playlist_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    User_ID INT NOT NULL,
    CONSTRAINT FK_User_Playlist FOREIGN KEY (User_ID)
    REFERENCES Users(User_ID) 
    ON DELETE CASCADE,
    Is_Private BOOL NOT NULL 
);

-- Create the Junction Table to resolve M:N (Songs (relation) Playlists)
CREATE TABLE Playlist_Songs (
    Playlist_ID INT NOT NULL,
    Song_ID INT NOT NULL,
    PRIMARY KEY (Playlist_ID, Song_ID), -- Composite Primary Key
    CONSTRAINT FK_Junction_Playlist FOREIGN KEY (Playlist_ID) 
        REFERENCES Playlist(Playlist_ID) 
        ON DELETE CASCADE,
    CONSTRAINT FK_Junction_Song FOREIGN KEY (Song_ID) 
        REFERENCES Songs(Song_ID) 
        ON DELETE CASCADE
);
