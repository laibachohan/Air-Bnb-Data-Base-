create database Airbnb_Project;
use Airbnb_Project;
-------------------------------------------------------------------User Table---------------------------------------------------------------------
create table users (
userID int primary key IDENTITY(1,1),
firstname varchar(225) not null,
lastname varchar(225) not null,
Email varchar(100) unique check (email like '%@%.%'),
Cnic varchar(15) unique check (cnic like '_____-_______-_'),
phoneNo varchar(13) unique check (phoneNo like '03__-_______'),
address varchar(225)
);
-------------------------------------------------------------------------Properties Table----------------------------------------------------------------
create table properties(
propertyID int primary key IDENTITY(1,1), 
hostID int not null,
Title varchar(225) not null,
city varchar(225),
address varchar(225),
price int check (price>0),
status varchar(50) default 'Sold' not null,
foreign key (hostID) references users(UserID)
);
---------------------------------------------------------------PropertyImage Table--------------------------------------------------------------------------
create table propertyimages (
    imageID int primary key IDENTITY(1,1),
    propertyID int not null,
    imageURL varchar(255) not null,
    foreign key (propertyID) references properties(propertyID)
);

---------------------------------------------------------------Reservations Table--------------------------------------------------------------------------
create table reservations (
    reservationID int primary key IDENTITY(1,1),
    guestID int not null,
    propertyID int not null,
	checkIN date,
	checkOUT date,
	price int check (price>0),
    foreign key (guestID) references users(userID),
    foreign key (propertyID) references properties(propertyID)
);
---------------------------------------------------------------Payments Table--------------------------------------------------------------------------
create table payments (
    paymentID int primary key IDENTITY(1,1),
	guestID int not null,
    reservationID int not null,
	paymentType varchar(50) default 'Cash' not null,
    paymentDate date not null,
	status varchar(50) default 'Pending' not null,
    foreign key (reservationID) references reservations(reservationID),

	foreign key (guestID) references users(userID)
);

---------------------------------------------------------------Reviews Table--------------------------------------------------------------------------
create table reviews (
    reviewID int primary key IDENTITY(1,1),
    reservationID int not null,
    rating int check (rating >= 1 and Rating <= 5), -- Assuming rating is 1-5
    foreign key (ReservationID) references Reservations(ReservationID)
);


------------------------------------------------------------Amenities Table---------------------------------------------------
CREATE TABLE Amenities (
    amenityID INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL UNIQUE,
    icon VARCHAR(50) -- Optional: for a "fa-solid fa-wifi" icon class
);

--------------------------------------------------------PropertyAmenities (Join Table)---------------------------------------------------
CREATE TABLE PropertyAmenities (
    propertyID INT NOT NULL,
    amenityID INT NOT NULL,
    
    -- This creates a "composite primary key" to ensure
    -- you can't add the same amenity to the same property twice
    PRIMARY KEY (propertyID, amenityID), 
    
    -- Foreign Keys
    FOREIGN KEY (propertyID) REFERENCES properties(propertyID),
    FOREIGN KEY (amenityID) REFERENCES Amenities(amenityID)
);

--------------------------------------------------------------- Display Data in the selected tables -----------------------------------------------------------------

select * from users;
select * from propertyimages;
select * from properties;
select * from reservations;
select * from payments;
select * from reviews;
select * from Amenities;
select * from PropertyAmenities;

--------------------------------------------------------Users Table----------------------------------------------------------
INSERT INTO users (firstname, lastname, Email, Cnic, phoneNo, address) VALUES 
('Ali', 'Khan', 'ali.khan@gmail.com', '35201-1234567-1', '0300-1234567', 'House 12, St 4, Johar Town, Lahore'),
('Sara', 'Ahmed', 'sara.ahmed@yahoo.com', '35202-7654321-2', '0321-7654321', 'Flat 4B, Askari 10, Lahore'),
('Bilal', 'Sheikh', 'bilal.sh@outlook.com', '37405-1122334-3', '0333-1122334', 'Sector F-10, Islamabad'),
('Ayesha', 'Malik', 'ayesha.m@gmail.com', '42101-9988776-4', '0345-9988776', 'Clifton Block 2, Karachi'),
('Usman', 'Ghani', 'usman.g@hotmail.com', '33100-5544332-5', '0312-5544332', 'Canal View, Faisalabad'),
('Fatima', 'Zahra', 'fatima.z@gmail.com', '35201-6677889-6', '0301-6677889', 'DHA Phase 6, Lahore'),
('Hamza', 'Tariq', 'hamza.t@live.com', '61101-2233445-7', '0302-2233445', 'Blue Area, Islamabad'),
('Zainab', 'Riaz', 'zainab.r@gmail.com', '35202-9900112-8', '0303-9900112', 'Wapda Town, Lahore'),
('Omer', 'Farooq', 'omer.f@gmail.com', '36302-4455667-9', '0304-4455667', 'Gulgasht Colony, Multan'),
('Hira', 'Mani', 'hira.mani@yahoo.com', '35201-1231231-0', '0305-1231231', 'Model Town, Lahore'),
('Saad', 'Rafique', 'saad.raf@outlook.com', '31202-3213213-1', '0306-3213213', 'Cantt, Rawalpindi'),
('Mariam', 'Nawaz', 'mariam.n@gmail.com', '35202-4564564-2', '0307-4564564', 'Gulberg III, Lahore'),
('Ahmed', 'Raza', 'ahmed.r@hotmail.com', '42201-7897897-3', '0308-7897897', 'PECHS, Karachi'),
('Sana', 'Mir', 'sana.mir@gmail.com', '34101-1591591-4', '0309-1591591', 'University Road, Peshawar'),
('Fahad', 'Mustafa', 'fahad.mus@gmail.com', '35201-7537537-5', '0310-7537537', 'Bahria Town, Lahore');

--------------------------------------------------------Amenities Table----------------------------------------------------------
INSERT INTO Amenities (name, icon) VALUES 
('WiFi', 'fa-wifi'),
('Air Conditioning', 'fa-snowflake'),
('Swimming Pool', 'fa-water'),
('Parking', 'fa-parking'),
('Kitchen', 'fa-utensils'),
('Gym', 'fa-dumbbell'),
('Washer', 'fa-soap'),
('Dryer', 'fa-wind'),
('TV', 'fa-tv'),
('Heating', 'fa-fire'),
('Iron', 'fa-tshirt'),
('Hair Dryer', 'fa-wind'),
('Workspace', 'fa-laptop'),
('Breakfast', 'fa-coffee'),
('BBQ Grill', 'fa-fire-alt');


--------------------------------------------------------properties Table----------------------------------------------------------
INSERT INTO properties (hostID, Title, city, address, price, status) VALUES 
(1, 'Luxury Apartment with View', 'Lahore', 'Gulberg III', 15000, 'Available'),
(2, 'Cozy Studio near Airport', 'Lahore', 'DHA Phase 8', 8000, 'Rented'),
(3, 'Modern Villa in Hills', 'Islamabad', 'Margalla Town', 25000, 'Available'),
(4, 'Beachside Hut', 'Karachi', 'Hawksbay', 12000, 'Available'),
(5, 'Historical Haveli Room', 'Lahore', 'Walled City', 5000, 'Sold'),
(6, 'Executive Suite', 'Islamabad', 'F-7 Markaz', 18000, 'Rented'),
(7, 'Budget Room for Students', 'Faisalabad', 'D-Ground', 3000, 'Available'),
(8, 'Farmhouse with Pool', 'Lahore', 'Bedian Road', 45000, 'Available'),
(9, 'Mountain View Cottage', 'Murree', 'Mall Road', 10000, 'Rented'),
(10, 'City Center Flat', 'Karachi', 'Saddar', 6000, 'Available'),
(11, 'Shared Space', 'Rawalpindi', 'Satellite Town', 2000, 'Available'),
(12, 'Luxury Penthouse', 'Lahore', 'Mall One', 35000, 'Available'),
(13, 'Family Guest House', 'Multan', 'Cantt', 7000, 'Available'),
(14, 'Lake View Resort', 'Naran', 'Saif-ul-Malook', 15000, 'Sold'),
(15, 'Corporate Loft', 'Karachi', 'Defense', 22000, 'Available');


--------------------------------------------------------propertyimages Table----------------------------------------------------------

INSERT INTO propertyimages (propertyID, imageURL) VALUES 
(1, 'img/lahore_apt_1.jpg'),
(2, 'img/dha_studio.jpg'),
(3, 'img/isb_villa.jpg'),
(4, 'img/khi_hut.jpg'),
(5, 'img/haveli.jpg'),
(6, 'img/f7_suite.jpg'),
(7, 'img/fsd_room.jpg'),
(8, 'img/bedian_farm.jpg'),
(9, 'img/murree_cottage.jpg'),
(10, 'img/saddar_flat.jpg'),
(11, 'img/pindi_share.jpg'),
(12, 'img/mall_pent.jpg'),
(13, 'img/multan_guest.jpg'),
(14, 'img/naran_resort.jpg'),
(15, 'img/khi_loft.jpg');

--------------------------------------------------------PropertyAmenities Table----------------------------------------------------------

INSERT INTO PropertyAmenities (propertyID, amenityID) VALUES 
(1, 1), (1, 2), -- Property 1 has Wifi & AC
(2, 1), 
(3, 3), (3, 4), -- Property 3 has Pool & Parking
(4, 15),
(5, 10),
(6, 1), (6, 13), -- Workspace
(7, 1),
(8, 3), (8, 15), -- Pool & BBQ
(9, 10), -- Heating
(10, 2),
(11, 1),
(12, 6), -- Gym
(13, 4),
(14, 14), -- Breakfast
(15, 1);


--------------------------------------------------------reservations Table----------------------------------------------------------

INSERT INTO reservations (guestID, propertyID, checkIN, checkOUT, price) VALUES 
(2, 1, '2023-10-01', '2023-10-05', 60000),
(3, 2, '2023-10-02', '2023-10-03', 8000),
(4, 3, '2023-10-10', '2023-10-15', 125000),
(5, 1, '2023-11-01', '2023-11-02', 15000),
(6, 4, '2023-11-05', '2023-11-07', 24000),
(1, 6, '2023-11-10', '2023-11-12', 36000),
(7, 7, '2023-11-15', '2023-11-20', 15000),
(8, 8, '2023-12-01', '2023-12-02', 45000),
(9, 9, '2023-12-05', '2023-12-10', 50000),
(10, 10, '2023-12-12', '2023-12-14', 12000),
(11, 2, '2023-12-20', '2023-12-25', 40000),
(12, 3, '2024-01-01', '2024-01-05', 125000),
(13, 5, '2024-01-10', '2024-01-12', 10000),
(14, 12, '2024-01-15', '2024-01-16', 35000),
(15, 15, '2024-02-01', '2024-02-05', 88000);

--------------------------------------------------------payments Table----------------------------------------------------------


INSERT INTO payments (guestID, reservationID, paymentType, paymentDate, status) VALUES 
(2, 1, 'Credit Card', '2023-10-01', 'Completed'),
(3, 2, 'Cash', '2023-10-02', 'Completed'),
(4, 3, 'Bank Transfer', '2023-10-10', 'Completed'),
(5, 4, 'EasyPaisa', '2023-11-01', 'Completed'),
(6, 5, 'JazzCash', '2023-11-05', 'Completed'),
(1, 6, 'Credit Card', '2023-11-10', 'Pending'),
(7, 7, 'Cash', '2023-11-15', 'Completed'),
(8, 8, 'Credit Card', '2023-12-01', 'Completed'),
(9, 9, 'Cash', '2023-12-05', 'Completed'),
(10, 10, 'EasyPaisa', '2023-12-12', 'Pending'),
(11, 11, 'Bank Transfer', '2023-12-20', 'Completed'),
(12, 12, 'Credit Card', '2024-01-01', 'Completed'),
(13, 13, 'Cash', '2024-01-10', 'Completed'),
(14, 14, 'JazzCash', '2024-01-15', 'Completed'),
(15, 15, 'Credit Card', '2024-02-01', 'Pending');


--------------------------------------------------------reviews Table----------------------------------------------------------

INSERT INTO reviews (reservationID, rating) VALUES 
(1, 5),
(2, 4),
(3, 5),
(4, 3),
(5, 5),
(6, 4),
(7, 2),
(8, 5),
(9, 4),
(10, 3),
(11, 5),
(12, 5),
(13, 4),
(14, 5),
(15, 4);

--------------------------------------------------------------------------------------------------------------------------------------------
-- 1. Get all users, showing their first name, last name, and email.
SELECT firstname, lastname, Email 
FROM users;

-- 2. Get all available properties in Lahore, showing their title and price.
SELECT Title, price 
FROM properties
WHERE city = 'Lahore' AND status = 'Available';

-- 3. Get the URL of all images for property with ID 1.
SELECT imageURL 
FROM propertyimages
WHERE propertyID = 1;

-- 4. Get all reservations made by the guest with userID 104, including check-in and check-out dates.
SELECT reservationID, propertyID, checkIN, checkOUT 
FROM reservations
WHERE guestID = 104;

-- 5. Get all payments that are still pending.
SELECT paymentID, reservationID, paymentDate 
FROM payments
WHERE status = 'Pending';

-- 6. Get all reviews with a perfect rating of 5.
SELECT reviewID, reservationID
FROM reviews
WHERE rating = 5;

--- Sample User & Validation Queries

-- 7. Get users whose CNIC starts with '42101' (e.g., from Karachi division).
SELECT firstname, lastname, Cnic
FROM users
WHERE Cnic LIKE '42101%';

-- 8. Get users who do NOT have a 'gmail.com' or 'hotmail.com' email (using pattern matching).
SELECT firstname, lastname, Email
FROM users
WHERE Email NOT LIKE '%@gmail.com' AND Email NOT LIKE '%@hotmail.com';

-- 9. Find users whose first name is 'Ali' OR last name is 'Malik'.
SELECT *
FROM users
WHERE firstname = 'Ali' OR lastname = 'Malik';

--- Property & Financial Queries

-- 10. Find properties with a price between 5,000,000 and 10,000,000 (exclusive).
SELECT Title, city, price
FROM properties
WHERE price > 5000000 AND price < 10000000;

-- 11. Get properties that are NOT 'Available' (i.e., 'Sold' or any other status).
SELECT Title, status
FROM properties
WHERE status != 'Available';

-- 12. Find all properties located in 'Lahore' or 'Islamabad'.
SELECT Title, city, address
FROM properties
WHERE city IN ('Lahore', 'Islamabad');

--- Reservation & Time-Based Queries

-- Find reservations that check in during the month of November 2024.
SELECT reservationID, guestID, checkIN
FROM reservations
WHERE checkIN >= '2024-11-01' AND checkIN < '2024-12-01';

-- Find all reservations where the price is exactly 70000 OR 150000.
SELECT reservationID, guestID, price
FROM reservations
WHERE price IN (70000, 150000);

-- Find reservations that are longer than 5 days (assuming checkOUT is exclusive of checkIN).
SELECT reservationID, checkIN, checkOUT, (checkOUT - checkIN) AS Duration_Days
FROM reservations
WHERE (checkOUT - checkIN) > 5;

--- Payment & Review Queries

-- Find payments made using 'Cash' OR 'Bank Transfer'.
SELECT paymentID, paymentType, status
FROM payments
WHERE paymentType IN ('Cash', 'Bank Transfer');

-- Find payments that were completed on a specific date (e.g., '2024-10-20').
SELECT paymentID, reservationID
FROM payments
WHERE paymentDate = '2024-10-20' AND status = 'Completed';

-- Find reviews where the rating is less than 3 (i.e., 1 or 2).
SELECT reviewID, reservationID, rating
FROM reviews
WHERE rating < 3;

--- Simple Single-Column Ordering

-- List all users, ordered alphabetically by last name (A-Z).
SELECT firstname, lastname, Email
FROM users
ORDER BY lastname ASC;

-- List all properties, starting with the most expensive.
SELECT Title, city, price
FROM properties
ORDER BY price DESC;

-- List all reviews, ordered from the lowest rating to the highest.
SELECT reviewID, reservationID, rating
FROM reviews
ORDER BY rating ASC;

--- Multi-Column Ordering

-- List all properties, ordered first by city (A-Z), and then by price (lowest to highest) within each city.
SELECT Title, city, price
FROM properties
ORDER BY city ASC, price ASC;

-- List all payments, ordered by status (Completed first, then Pending, etc.) and then by payment date (oldest first).
SELECT paymentID, status, paymentDate
FROM payments
ORDER BY status DESC, paymentDate ASC;
-- Note: Sorting 'Completed' before 'Pending' depends on the alphabetical order of the status strings.

-- List all reservations, ordered by check-in date (newest first), and then by price (highest first) for the same date.
SELECT reservationID, checkIN, checkOUT, price
FROM reservations
ORDER BY checkIN DESC, price DESC;

--- Ordering with Calculations

-- List all reservations, ordered by the length of stay (longest first).
SELECT reservationID, guestID, checkIN, checkOUT, (checkOUT - checkIN) AS Duration_Days
FROM reservations
ORDER BY Duration_Days DESC;

-- List property images, ordered by their associated propertyID (to group images for the same property).
SELECT propertyID, imageURL
FROM propertyimages
ORDER BY propertyID ASC, imageID ASC;
------------------------------------------------Create a Procedure to "Add a New User":----------------------------------------------------------
CREATE PROCEDURE sp_RegisterUser
    @fname varchar(225),
    @lname varchar(225),
    @email varchar(100),
    @cnic varchar(15),
    @phone varchar(13),
    @addr varchar(225)
AS
BEGIN
    -- Check if Email already exists
    IF EXISTS (SELECT 1 FROM users WHERE Email = @email)
    BEGIN
        PRINT 'Error: Email already exists.'
        RETURN
    END

    -- Insert new user
    INSERT INTO users (firstname, lastname, Email, Cnic, phoneNo, address)
    VALUES (@fname, @lname, @email, @cnic, @phone, @addr);

    PRINT 'User registered successfully!'
END;
---------------------------------------------Execute------------------------------------------------------------------------
EXEC sp_RegisterUser 'Imran', 'Khan', 'imran.k@newmail.com', '35202-1111111-1', '0300-9999999', 'Zaman Park, Lahore';


---------------------------------------------------------Execute----------------------------------------------------------------------

---------------------------------------------------------Simple INSERT (Add a new Review)----------------------------------------------------------------------
CREATE PROCEDURE sp_AddSimpleReview
    @reservationID INT,
    @rating INT
AS
BEGIN
    INSERT INTO reviews (reservationID, rating)
    VALUES (@reservationID, @rating);
END;

---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_AddSimpleReview 5, 5;

---------------------------------------------------------Simple SELECT (Find properties by City)----------------------------------------------------------------------
CREATE PROCEDURE sp_FindPropertiesByCity
    @cityName VARCHAR(225)
AS
BEGIN
    SELECT * FROM properties 
    WHERE city = @cityName;
END;

---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_FindPropertiesByCity 'Lahore';
---------------------------------------------------------UPDATE (Change User Phone Number)----------------------------------------------------------------------
CREATE PROCEDURE sp_UpdatePhone
    @userID INT,
    @newPhone VARCHAR(13)
AS
BEGIN
    UPDATE users
    SET phoneNo = @newPhone
    WHERE userID = @userID;
END;

---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_UpdatePhone 1, '0300-5555555';
---------------------------------------------------------DELETE (Remove an Amenity)----------------------------------------------------------------------
CREATE PROCEDURE sp_DeleteAmenity
    @amenityID INT
AS
BEGIN
    DELETE FROM Amenities
    WHERE amenityID = @amenityID;
END;
---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_DeleteAmenity 15;
---------------------------------------------------------Get User Details----------------------------------------------------------------------
CREATE PROCEDURE sp_GetUserDetails
    @userID INT
AS
BEGIN
    SELECT firstname, lastname, Email, phoneNo, address 
    FROM users 
    WHERE userID = @userID;
END;
---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_GetUserDetails 1;
---------------------------------------------------------Add a Property Image----------------------------------------------------------------------
CREATE PROCEDURE sp_AddPropertyImage
    @propID INT,
    @url VARCHAR(255)
AS
BEGIN
    INSERT INTO propertyimages (propertyID, imageURL)
    VALUES (@propID, @url);
END;
---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_AddPropertyImage 1, 'img/kitchen_view.jpg';

---------------------------------------------------------Update Payment Status----------------------------------------------------------------------
CREATE PROCEDURE sp_UpdatePaymentStatus
    @payID INT,
    @newStatus VARCHAR(50)
AS
BEGIN
    UPDATE payments
    SET status = @newStatus
    WHERE paymentID = @payID;
END;
---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_UpdatePaymentStatus 1, 'Completed';
---------------------------------------------------------Delete an Image----------------------------------------------------------------------
CREATE PROCEDURE sp_DeletePropertyImage
    @imgID INT
AS
BEGIN
    DELETE FROM propertyimages 
    WHERE imageID = @imgID;
END;
---------------------------------------------------------Execute----------------------------------------------------------------------
EXEC sp_DeletePropertyImage 5;


-------------------------------------------------------------Triggers----------------------------------------------------------------------
----------------------------------------------------------The "Auto-Status" Trigger-----------------------------------------------------
CREATE TRIGGER trg_UpdateStatusOnBooking
ON reservations
AFTER INSERT
AS
BEGIN
    -- Get the PropertyID from the new reservation
    DECLARE @propID INT;
    SELECT @propID = propertyID FROM inserted;

    -- Update the property table automatically
    UPDATE properties
    SET status = 'Rented'
    WHERE propertyID = @propID;
    
    PRINT 'Property status automatically changed to Rented!';
END;
----------------------------------------------------The "Safety Lock" Trigger----------------------------------------------------------------------
CREATE TRIGGER trg_PreventUserDelete
ON users
INSTEAD OF DELETE
AS
BEGIN
    PRINT 'Error: You are not allowed to delete users!';
    -- We do NOT write the delete code here, so nothing gets deleted.
END;
----------------------------------------------------The "Price Watch" Trigger------------------------------------------------------------------
CREATE TRIGGER trg_PriceChangeMonitor
ON properties
AFTER UPDATE
AS
BEGIN
    DECLARE @oldPrice INT;
    DECLARE @newPrice INT;

    -- 'deleted' table holds the OLD value (before update)
    SELECT @oldPrice = price FROM deleted;
    
    -- 'inserted' table holds the NEW value (after update)
    SELECT @newPrice = price FROM inserted;

    PRINT 'Price changed from ' + CAST(@oldPrice AS VARCHAR) + ' to ' + CAST(@newPrice AS VARCHAR);
END;
----------------------------------------------------How to test it:------------------------------------------------------------------
UPDATE properties SET price = 20000 WHERE propertyID = 1;


-----------------------------------------------------Create a "View" (For Reporting)-------------------------------------------------
CREATE VIEW HostEarnings AS
SELECT 
    u.firstname + ' ' + u.lastname AS HostName,
    COUNT(r.reservationID) AS TotalBookings,
    SUM(r.price) AS TotalEarnings
FROM users u
JOIN properties p ON u.userID = p.hostID
JOIN reservations r ON p.propertyID = r.propertyID
GROUP BY u.firstname, u.lastname;

------------------------------------------------------------How to use it:-----------------------------------------------------------
SELECT * FROM HostEarnings ORDER BY TotalEarnings DESC;

---------------------------------------------------------------------------------------------------------------------------------------------


SELECT Title, Address, Price 
FROM properties 
WHERE city = 'Lahore' AND status = 'Available';

SELECT 
    r.reservationID,
    u.firstname + ' ' + u.lastname AS GuestName,
    p.Title AS PropertyName,
    r.checkIN,
    r.checkOUT,
    r.price
FROM reservations r
JOIN users u ON r.guestID = u.userID
JOIN properties p ON r.propertyID = p.propertyID;