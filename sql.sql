USE NetflixDB;

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    PSWDS VARCHAR(15) NOT NULL,
    EMAIL_ID VARCHAR(50) UNIQUE NOT NULL,
    SUBSCRIPTION_PLAN VARCHAR(10)
);
INSERT INTO Users VALUES (101, 'pass123', 'aakash@mail.com', 'Basic');
INSERT INTO Users VALUES (102, 'word321', 'neha@mail.com', 'Standard');
INSERT INTO Users VALUES (103, 'secure22', 'rahul@mail.com', 'Premium');
INSERT INTO Users VALUES (104, 'pwd456', 'meena@mail.com', 'Basic');
INSERT INTO Users VALUES (105, 'key789', 'arjun@mail.com', 'Standard');

SELECT * FROM USERS;


CREATE TABLE Content (
    ContentID INT PRIMARY KEY,
    Title VARCHAR(50) NOT NULL,
    Genre VARCHAR(20),
    Rating VARCHAR(5)
);

INSERT INTO Content VALUES (201, 'Inception', 'SciFi', '5*');
INSERT INTO Content VALUES (202, 'Friends', 'Comedy', '4*');
INSERT INTO Content VALUES (203, 'Dangal', 'Drama', '5*');
INSERT INTO Content VALUES (204, 'Avengers', 'Action', '5*');
INSERT INTO Content VALUES (205, 'Frozen', 'Kids', '4*');

DROP TABLE CONTENT;
DROP TABLE USERS;

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    PSWDS VARCHAR(15),
    EMAIL_ID VARCHAR(50) UNIQUE,
    SUBSCRIPTION_PLAN VARCHAR(10)
);

INSERT INTO Users VALUES 
(1, 'pass123', 'user1@mail.com', 'Basic'),
(2, 'abc456', 'user2@mail.com', 'Premium'),
(3, 'qwerty', 'user3@mail.com', 'Standard'),
(4, 'hello22', 'user4@mail.com', 'Basic'),
(5, 'world99', 'user5@mail.com', 'Premium');

CREATE TABLE Content (
    ContentID INT PRIMARY KEY,
    Title VARCHAR(50) NOT NULL,
    Genre VARCHAR(20),
    Rating VARCHAR(5)
);

INSERT INTO Content VALUES
(101, 'Inception', 'Sci-Fi', 'PG-13'),
(102, 'Titanic', 'Romance', 'PG-13'),
(103, 'The Dark Knight', 'Action', 'PG-13'),
(104, 'Interstellar', 'Sci-Fi', 'PG-13'),
(105, 'Avengers', 'Action', 'PG-13');

CREATE TABLE Interaction (
    IID INT PRIMARY KEY,
    UserID INT,
    ContentID INT,
    Interest VARCHAR(15),
    IDate DATE
);

INSERT INTO Interaction VALUES
(1001, 1, 101, 'Watched', '2025-08-01'),
(1002, 2, 103, 'Liked', '2025-08-02'),
(1003, 3, 102, 'Watched', '2025-08-05'),
(1004, 1, 104, 'Liked', '2025-08-07'),
(1005, 5, 105, 'Watched', '2025-08-09');

CREATE TABLE Watchlist (
    WID INT PRIMARY KEY,
    UserID INT,
    ContentID INT,
    Added_Date DATE
);

INSERT INTO Watchlist VALUES
(2001, 1, 102, '2025-08-01'),
(2002, 2, 101, '2025-08-02'),
(2003, 3, 105, '2025-08-05'),
(2004, 4, 104, '2025-08-07'),
(2005, 5, 103, '2025-08-09');

ALTER TABLE Interaction
ADD CONSTRAINT fk_interaction_user
FOREIGN KEY (UserID) REFERENCES Users(UserID);

ALTER TABLE Interaction
ADD CONSTRAINT fk_interaction_content
FOREIGN KEY (ContentID) REFERENCES Content(ContentID);

ALTER TABLE Watchlist
ADD CONSTRAINT fk_watchlist_user
FOREIGN KEY (UserID) REFERENCES Users(UserID);


ALTER TABLE Watchlist
ADD CONSTRAINT fk_watchlist_content
FOREIGN KEY (ContentID) REFERENCES Content(ContentID);


# 1) -Get all users with their watchlist content

SELECT u.UserID, u.EMAIL_ID, c.Title, w.Added_Date
FROM Watchlist w
JOIN Users u ON w.UserID = u.UserID
JOIN `Content` c ON w.ContentID = c.ContentID;

# 2)Show all interactions (who watched/liked which movie)

SELECT i.IID, u.EMAIL_ID, c.Title, i.Interest, i.IDate
FROM Interaction i
JOIN Users u ON i.UserID = u.UserID
JOIN `Content` c ON i.ContentID = c.ContentID;

# 3)Get users who liked "Sci-Fi" movies
SELECT DISTINCT u.UserID, u.EMAIL_ID, c.Title
FROM Interaction i
JOIN Users u ON i.UserID = u.UserID
JOIN `Content` c ON i.ContentID = c.ContentID
WHERE i.Interest = 'Liked' AND c.Genre = 'Sci-Fi';