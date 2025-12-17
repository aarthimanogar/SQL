create database project;
use project;

create table teams(
teamid int primary key,
teamname varchar(20),
city varchar(20),
datefounded date,
coachid int,
homestadium varchar(20)
);

INSERT INTO teams (teamid, teamname, city, datefounded, coachid, homestadium) VALUES
(1, 'Thunder Hawks', 'Mumbai', '2001-05-14', 101, 'Hawk Arena'),
(2, 'Royal Strikers', 'Delhi', '1998-11-22', 102, 'Royal Stadium'),
(3, 'Desert Warriors', 'Jaipur', '2005-03-09', 103, 'Warrior Field'),
(4, 'Coastal Kings', 'Chennai', '1992-07-18', 104, 'King Dome'),
(5, 'Steel Giants', 'Pune', '2003-02-25', 105, 'Giant Stadium'),
(6, 'Northern Eagles', 'Chandigarh', '1999-09-12', 106, 'Eagle Nest Arena'),
(7, 'Metro Lions', 'Kolkata', '2004-06-01', 107, 'Lion Ground'),
(8, 'Valley Rangers', 'Bengaluru', '2010-12-17', 108, 'Ranger Stadium'),
(9, 'Skyline Troops', 'Hyderabad', '2008-08-05', 109, 'Sky Field'),
(10, 'Unity Tigers', 'Ahmedabad', '1993-04-10', 110, 'Tiger Den'),

(11, 'Crimson Knights', 'Lucknow', '2007-10-30', 111, 'Knight Arena'),
(12, 'Blue Sharks', 'Visakhapatnam', '2000-03-19', 112, 'Shark Bay Stadium'),
(13, 'Forest Panthers', 'Bhopal', '1996-01-27', 113, 'Panther Park'),
(14, 'Silver Foxes', 'Surat', '2009-09-03', 114, 'Fox Field'),
(15, 'Golden Falcons', 'Nagpur', '2002-11-11', 115, 'Falcon Arena'),
(16, 'Rapid Bulls', 'Patna', '2011-07-22', 116, 'Bull Ring'),
(17, 'Storm Chasers', 'Coimbatore', '1995-02-14', 117, 'Storm Arena'),
(18, 'Mighty Wolves', 'Indore', '2013-05-29', 118, 'Wolf Stadium'),
(19, 'Iron Rhinos', 'Vadodara', '2006-04-04', 119, 'Rhino Ground'),
(20, 'Emerald Dragons', 'Mysuru', '1997-12-08', 120, 'Dragon Park'),

(21, 'Swift Cobras', 'Thiruvananthapuram', '2004-10-12', 121, 'Cobra Pit'),
(22, 'Rising Suns', 'Guwahati', '1991-08-15', 122, 'Sunrise Stadium'),
(23, 'Shadow Ninjas', 'Ranchi', '2014-03-23', 123, 'Ninja Dome'),
(24, 'Blue Meteors', 'Goa', '1990-06-21', 124, 'Meteor Field'),
(25, 'Crater Spartans', 'Nashik', '2001-01-05', 125, 'Spartan Ground'),
(26, 'Echo Pirates', 'Puducherry', '2012-02-16', 126, 'Pirate Bay'),
(27, 'Solar Eagles', 'Noida', '1994-07-09', 127, 'Solar Arena'),
(28, 'Tropical Bears', 'Mangalore', '2006-11-26', 128, 'Bear Field'),
(29, 'Scarlet Vipers', 'Kanpur', '2008-05-07', 129, 'Viper Stadium'),
(30, 'Quantum Titans', 'Jodhpur', '2010-10-14', 130, 'Titan Dome'),

(31, 'Glacier Falcons', 'Shimla', '1999-12-01', 131, 'Glacier Arena'),
(32, 'Amber Dolphins', 'Kochi', '2005-09-18', 132, 'Dolphin Stadium'),
(33, 'Steel Panthers', 'Amritsar', '2003-03-07', 133, 'Steel Park'),
(34, 'Cyber Wolves', 'Gurgaon', '2016-04-22', 134, 'Cyber Arena'),
(35, 'Nova Knights', 'Trichy', '2018-08-11', 135, 'Nova Stadium');


create table players(
playerid int primary key,
teamid int,
foreign key(teamid) references teams(teamid),
fname varchar(20),
lname varchar(20),
dob date,
jerseynum int,
position varchar(10),					
nationality varchar(10),
contractenddate date,
salary int
);

INSERT INTO players (
    playerid, teamid, fname, lname, dob, jerseynum, position, nationality, contractenddate, salary
) VALUES
(1, 1, 'Arjun', 'Mehta', '1998-04-12', 9, 'Forward', 'Indian', '2027-06-30', 45000),
(2, 2, 'Rohan', 'Singh', '1996-01-25', 11, 'Midfield', 'Indian', '2026-12-31', 42000),
(3, 3, 'Kiran', 'Reddy', '1999-09-10', 7, 'Forward', 'Indian', '2028-05-20', 50000),
(4, 4, 'Sahil', 'Khan', '1995-07-04', 4, 'Defender', 'Indian', '2027-03-11', 39000),
(5, 5, 'Vikram', 'Patel', '2000-10-18', 10, 'Forward', 'Indian', '2029-09-01', 52000),
(6, 6, 'Yusuf', 'Ali', '1997-12-02', 6, 'Midfield', 'Indian', '2026-07-15', 41000),
(7, 7, 'Harsh', 'Agarwal', '1998-02-23', 3, 'Defender', 'Indian', '2027-01-30', 38000),
(8, 8, 'Mohit', 'Sharma', '1994-11-19', 5, 'Goalkeep', 'Indian', '2026-10-21', 55000),
(9, 9, 'Pranav', 'Desai', '2001-04-27', 17, 'Forward', 'Indian', '2028-08-18', 46000),
(10, 10, 'Aman', 'Gill', '1996-09-14', 8, 'Midfield', 'Indian', '2027-05-31', 43000),

(11, 11, 'Suresh', 'Nair', '1997-03-07', 2, 'Defender', 'Indian', '2026-11-15', 37000),
(12, 12, 'Jatin', 'Varma', '1999-12-29', 14, 'Midfield', 'Indian', '2028-02-28', 46000),
(13, 13, 'Aditya', 'Pillai', '1998-08-17', 1, 'Goalkeep', 'Indian', '2027-12-20', 53000),
(14, 14, 'Farhan', 'Sheikh', '1995-05-05', 19, 'Forward', 'Indian', '2029-06-15', 48000),
(15, 15, 'Karthik', 'Iyer', '2000-06-30', 12, 'Midfield', 'Indian', '2027-03-04', 40000),
(16, 16, 'Ritesh', 'Gopal', '1997-10-01', 18, 'Forward', 'Indian', '2028-09-13', 47000),
(17, 17, 'Dinesh', 'Joshi', '1994-01-21', 22, 'Defender', 'Indian', '2026-12-11', 36000),
(18, 18, 'Raghav', 'Verma', '1996-04-09', 15, 'Midfield', 'Indian', '2027-07-22', 42000),
(19, 19, 'Prem', 'Yadav', '1998-03-14', 20, 'Defender', 'Indian', '2028-06-09', 39000),
(20, 20, 'Naveen', 'Saxena', '2001-11-25', 23, 'Forward', 'Indian', '2029-05-01', 52000),

(21, 21, 'Sumit', 'Bora', '1997-07-08', 9, 'Forward', 'Indian', '2027-10-30', 45000),
(22, 22, 'Imran', 'Ansari', '1998-05-13', 13, 'Defender', 'Indian', '2026-09-15', 37000),
(23, 23, 'Rehan', 'Qureshi', '1995-02-16', 16, 'Midfield', 'Indian', '2027-02-27', 43000),
(24, 24, 'Lokesh', 'Kapoor', '1999-01-30', 4, 'Goalkeep', 'Indian', '2028-04-05', 56000),
(25, 25, 'Chetan', 'Malik', '1997-06-20', 7, 'Forward', 'Indian', '2026-12-01', 49000),
(26, 26, 'Ankit', 'Jain', '1998-10-03', 11, 'Midfield', 'Indian', '2027-08-16', 42000),
(27, 27, 'Dev', 'Solanki', '2000-03-19', 6, 'Defender', 'Indian', '2029-07-25', 39000),
(28, 28, 'Ravi', 'Chauhan', '1994-12-11', 10, 'Forward', 'Indian', '2026-10-12', 46000),
(29, 29, 'Nikhil', 'Bhatia', '1996-06-06', 2, 'Defender', 'Indian', '2028-01-31', 37000),
(30, 30, 'Tarun', 'Mishra', '1997-08-28', 8, 'Midfield', 'Indian', '2027-11-19', 41000),

(31, 31, 'Krish', 'Pandey', '1999-09-21', 12, 'Forward', 'Indian', '2028-07-07', 48000),
(32, 32, 'Varun', 'Sami', '1995-03-03', 5, 'Defender', 'Indian', '2026-05-12', 36000),
(33, 33, 'Shivam', 'Garg', '1998-07-10', 14, 'Midfield', 'Indian', '2027-09-28', 43000),
(34, 34, 'Neil', 'Francis', '2001-02-18', 3, 'Goalkeep', 'Indian', '2029-03-21', 57000),
(35, 35, 'Aryan', 'Thomas', '1996-11-09', 21, 'Forward', 'Indian', '2028-08-15', 50000);



create table staff(
staffid int primary key,
teamid int,
foreign key(teamid) references teams(teamid),
sfname varchar(20),
slname varchar(20),
role varchar(10),
datehired date
);

INSERT INTO staff (
    staffid, teamid, sfname, slname, role, datehired
) VALUES
(101, 1, 'Rahul', 'Sharma', 'Coach', '2018-03-12'),
(102, 2, 'Sanjay', 'Verma', 'Physio', '2019-06-25'),
(103, 3, 'Anoop', 'Nair', 'Manager', '2017-02-10'),
(104, 4, 'Vikas', 'Goyal', 'Coach', '2020-01-15'),
(105, 5, 'Deepak', 'Sethi', 'Trainer', '2018-09-18'),
(106, 6, 'Harish', 'Rana', 'Coach', '2016-07-04'),
(107, 7, 'Manoj', 'Jain', 'Analyst', '2021-11-20'),
(108, 8, 'Rakesh', 'Bose', 'Physio', '2019-05-30'),
(109, 9, 'Sunil', 'Chatterjee', 'Coach', '2017-12-11'),
(110, 10, 'Anil', 'Gill', 'Trainer', '2018-08-14'),

(111, 11, 'Rohan', 'Khanna', 'Manager', '2020-10-01'),
(112, 12, 'Suresh', 'Pillai', 'Coach', '2016-03-22'),
(113, 13, 'Mahesh', 'Desai', 'Analyst', '2021-02-05'),
(114, 14, 'Ajay', 'Khan', 'Physio', '2019-04-12'),
(115, 15, 'Imran', 'Hussain', 'Coach', '2017-09-28'),
(116, 16, 'Roshan', 'Mali', 'Trainer', '2020-12-19'),
(117, 17, 'Sagar', 'Borse', 'Coach', '2018-06-07'),
(118, 18, 'Naveen', 'Solanki', 'Analyst', '2022-02-24'),
(119, 19, 'Pawan', 'Yadav', 'Physio', '2019-08-03'),
(120, 20, 'Akhil', 'Saxena', 'Coach', '2017-01-14'),

(121, 21, 'Dev', 'Chauhan', 'Trainer', '2020-05-29'),
(122, 22, 'Tarun', 'Reddy', 'Coach', '2018-02-12'),
(123, 23, 'Mahavir', 'Joshi', 'Manager', '2016-11-30'),
(124, 24, 'Zubair', 'Qureshi', 'Coach', '2021-03-09'),
(125, 25, 'Prakash', 'Kapoor', 'Physio', '2019-12-27'),
(126, 26, 'Ritik', 'Patel', 'Trainer', '2020-04-16'),
(127, 27, 'Lalit', 'Bhatia', 'Coach', '2017-07-01'),
(128, 28, 'Kishore', 'Kumar', 'Analyst', '2022-01-10'),
(129, 29, 'Gopal', 'Mishra', 'Physio', '2018-10-22'),
(130, 30, 'Sharad', 'Francis', 'Coach', '2016-05-18'),

(131, 31, 'Ketan', 'Pandey', 'Trainer', '2021-09-14'),
(132, 32, 'Nirmal', 'Sami', 'Coach', '2017-04-09'),
(133, 33, 'Vivek', 'Garg', 'Analyst', '2019-03-11'),
(134, 34, 'Marcus', 'Silva', 'Physio', '2020-06-23'),
(135, 35, 'Arvind', 'Thomas', 'Coach', '2018-01-05');


create table matches(
matchid int primary key,
hometeamid int,
awayteamid int,
foreign key(hometeamid) references teams(teamid),
foreign key(awayteamid) references teams(teamid),
matchdate date,
matchtime time,
stadium varchar(20),
result int,  							
competitionname varchar(30)
);

INSERT INTO matches (
    matchid, hometeamid, awayteamid, matchdate, matchtime, stadium, result, competitionname
) VALUES
(1, 1, 5, '2024-01-12', '16:00:00', 'Hawk Arena', 2, 'Premier League'),
(2, 2, 8, '2024-01-18', '19:30:00', 'Royal Stadium', 1, 'Premier League'),
(3, 3, 10, '2024-02-03', '18:15:00', 'Warrior Field', 0, 'Super Cup'),
(4, 4, 7, '2024-02-10', '20:00:00', 'King Dome', 3, 'Premier League'),
(5, 5, 1, '2024-02-19', '17:00:00', 'Giant Stadium', 1, 'League Cup'),
(6, 6, 9, '2024-03-01', '15:30:00', 'Eagle Nest Arena', 2, 'Premier League'),
(7, 7, 12, '2024-03-11', '19:45:00', 'Lion Ground', 1, 'Super Cup'),
(8, 8, 14, '2024-03-25', '18:00:00', 'Ranger Stadium', 2, 'Premier League'),
(9, 9, 16, '2024-04-06', '20:00:00', 'Sky Field', 3, 'Championship'),
(10, 10, 3, '2024-04-18', '19:00:00', 'Tiger Den', 0, 'Premier League'),

(11, 11, 6, '2024-05-02', '17:30:00', 'Knight Arena', 2, 'League Cup'),
(12, 12, 2, '2024-05-09', '18:45:00', 'Shark Bay Stadium', 1, 'Premier League'),
(13, 13, 4, '2024-05-17', '20:00:00', 'Panther Park', 3, 'Super Cup'),
(14, 14, 18, '2024-05-28', '16:30:00', 'Fox Field', 2, 'League Cup'),
(15, 15, 21, '2024-06-04', '19:15:00', 'Falcon Arena', 1, 'Premier League'),
(16, 16, 11, '2024-06-15', '18:00:00', 'Bull Ring', 0, 'Super Cup'),
(17, 17, 20, '2024-06-21', '16:00:00', 'Storm Arena', 3, 'Premier League'),
(18, 18, 24, '2024-07-03', '20:00:00', 'Wolf Stadium', 2, 'Championship'),
(19, 19, 26, '2024-07-14', '17:30:00', 'Rhino Ground', 1, 'League Cup'),
(20, 20, 13, '2024-07-25', '19:00:00', 'Dragon Park', 3, 'Premier League'),

(21, 21, 28, '2024-08-09', '18:00:00', 'Cobra Pit', 2, 'Super Cup'),
(22, 22, 15, '2024-08-19', '20:00:00', 'Sunrise Stadium', 1, 'Premier League'),
(23, 23, 17, '2024-08-28', '19:45:00', 'Ninja Dome', 0, 'League Cup'),
(24, 24, 29, '2024-09-05', '16:00:00', 'Meteor Field', 3, 'Championship'),
(25, 25, 27, '2024-09-12', '17:15:00', 'Spartan Ground', 1, 'Premier League'),
(26, 26, 22, '2024-09-20', '18:30:00', 'Pirate Bay', 2, 'Super Cup'),
(27, 27, 31, '2024-10-01', '20:00:00', 'Solar Arena', 0, 'League Cup'),
(28, 28, 33, '2024-10-11', '19:00:00', 'Bear Field', 1, 'Premier League'),
(29, 29, 30, '2024-10-22', '16:30:00', 'Viper Stadium', 3, 'Championship'),
(30, 30, 32, '2024-11-02', '18:45:00', 'Titan Dome', 2, 'Premier League'),

(31, 31, 19, '2024-11-14', '19:30:00', 'Glacier Arena', 1, 'League Cup'),
(32, 32, 23, '2024-11-26', '20:00:00', 'Dolphin Stadium', 0, 'Super Cup'),
(33, 33, 25, '2024-12-03', '17:00:00', 'Steel Park', 2, 'Premier League'),
(34, 34, 1, '2024-12-15', '18:00:00', 'Cyber Arena', 3, 'Championship'),
(35, 35, 9, '2024-12-28', '20:00:00', 'Nova Stadium', 1, 'Premier League');


create table matchevents(
eventid int primary key,
matchid int,
playerid int,
foreign key(matchid) references matches(matchid),
foreign key(playerid) references players(playerid),
eventtype varchar(20),
eventminute timestamp   			 #datatype check
);

INSERT INTO matchevents (
    eventid, matchid, playerid, eventtype, eventminute
) VALUES
(1, 1, 3, 'Goal', '2024-01-12 16:12:00'),
(2, 2, 7, 'Yellow Card', '2024-01-18 19:41:00'),
(3, 3, 10, 'Goal', '2024-02-03 18:33:00'),
(4, 4, 4, 'Foul', '2024-02-10 20:14:00'),
(5, 5, 1, 'Goal', '2024-02-19 17:05:00'),
(6, 6, 9, 'Assist', '2024-03-01 15:38:00'),
(7, 7, 12, 'Red Card', '2024-03-11 20:01:00'),
(8, 8, 14, 'Goal', '2024-03-25 18:22:00'),
(9, 9, 16, 'Foul', '2024-04-06 20:10:00'),
(10, 10, 3, 'Substitution', '2024-04-18 19:12:00'),

(11, 11, 6, 'Goal', '2024-05-02 17:44:00'),
(12, 12, 2, 'Assist', '2024-05-09 18:50:00'),
(13, 13, 4, 'Yellow Card', '2024-05-17 20:15:00'),
(14, 14, 18, 'Goal', '2024-05-28 16:47:00'),
(15, 15, 21, 'Foul', '2024-06-04 19:28:00'),
(16, 16, 11, 'Substitution', '2024-06-15 18:31:00'),
(17, 17, 20, 'Goal', '2024-06-21 16:22:00'),
(18, 18, 24, 'Assist', '2024-07-03 20:18:00'),
(19, 19, 26, 'Goal', '2024-07-14 17:39:00'),
(20, 20, 13, 'Yellow Card', '2024-07-25 19:21:00'),

(21, 21, 28, 'Goal', '2024-08-09 18:12:00'),
(22, 22, 15, 'Red Card', '2024-08-19 20:30:00'),
(23, 23, 17, 'Substitution', '2024-08-28 19:57:00'),
(24, 24, 29, 'Goal', '2024-09-05 16:14:00'),
(25, 25, 27, 'Foul', '2024-09-12 17:22:00'),
(26, 26, 22, 'Yellow Card', '2024-09-20 18:39:00'),
(27, 27, 31, 'Goal', '2024-10-01 20:10:00'),
(28, 28, 33, 'Assist', '2024-10-11 19:25:00'),
(29, 29, 30, 'Foul', '2024-10-22 16:48:00'),
(30, 30, 32, 'Goal', '2024-11-02 18:58:00'),

(31, 31, 19, 'Yellow Card', '2024-11-14 19:42:00'),
(32, 32, 23, 'Goal', '2024-11-26 20:13:00'),
(33, 33, 25, 'Assist', '2024-12-03 17:31:00'),
(34, 34, 1, 'Foul', '2024-12-15 18:09:00'),
(35, 35, 9, 'Goal', '2024-12-28 20:18:00');


create table trainingsessions(
sessionid int primary key,
teamid int,
foreign key(teamid) references teams(teamid),
sessiondate date,
starttime timestamp,				 #datatype check
endtime timestamp,					 #datatype check
location varchar(20),				 #datatype check
focusarea varchar(20)
);

INSERT INTO trainingsessions (sessionid, teamid, sessiondate, starttime, endtime, location, focusarea
) VALUES
(1, 1, '2024-01-05', '2024-01-05 08:00:00', '2024-01-05 10:00:00', 'Hawk Arena', 'Fitness'),
(2, 2, '2024-01-07', '2024-01-07 09:00:00', '2024-01-07 11:00:00', 'Royal Stadium', 'Strategy'),
(3, 3, '2024-01-10', '2024-01-10 07:30:00', '2024-01-10 09:30:00', 'Warrior Field', 'Passing'),
(4, 4, '2024-01-12', '2024-01-12 08:15:00', '2024-01-12 10:00:00', 'King Dome', 'Defense'),
(5, 5, '2024-01-15', '2024-01-15 09:00:00', '2024-01-15 11:00:00', 'Giant Stadium', 'Shooting'),
(6, 6, '2024-01-18', '2024-01-18 08:00:00', '2024-01-18 09:45:00', 'Eagle Arena', 'Fitness'),
(7, 7, '2024-01-20', '2024-01-20 07:00:00', '2024-01-20 09:00:00', 'Lion Ground', 'Tactics'),
(8, 8, '2024-01-22', '2024-01-22 08:30:00', '2024-01-22 10:30:00', 'Ranger Stadium', 'Dribbling'),
(9, 9, '2024-01-25', '2024-01-25 09:00:00', '2024-01-25 11:00:00', 'Sky Field', 'Pressing'),
(10, 10, '2024-01-28', '2024-01-28 08:00:00', '2024-01-28 10:00:00', 'Tiger Den', 'Defense'),

(11, 11, '2024-02-01', '2024-02-01 07:30:00', '2024-02-01 09:30:00', 'Knight Arena', 'Fitness'),
(12, 12, '2024-02-03', '2024-02-03 08:00:00', '2024-02-03 10:00:00', 'Shark Stadium', 'Passing'),
(13, 13, '2024-02-06', '2024-02-06 09:00:00', '2024-02-06 11:00:00', 'Panther Park', 'Shooting'),
(14, 14, '2024-02-08', '2024-02-08 08:15:00', '2024-02-08 10:00:00', 'Fox Field', 'Defense'),
(15, 15, '2024-02-11', '2024-02-11 07:45:00', '2024-02-11 09:45:00', 'Falcon Arena', 'Strategy'),
(16, 16, '2024-02-14', '2024-02-14 09:00:00', '2024-02-14 11:00:00', 'Bull Ring', 'Dribbling'),
(17, 17, '2024-02-16', '2024-02-16 08:00:00', '2024-02-16 09:30:00', 'Storm Arena', 'Fitness'),
(18, 18, '2024-02-18', '2024-02-18 07:30:00', '2024-02-18 09:30:00', 'Wolf Stadium', 'Passing'),
(19, 19, '2024-02-20', '2024-02-20 08:00:00', '2024-02-20 10:00:00', 'Rhino Ground', 'Strategy'),
(20, 20, '2024-02-22', '2024-02-22 09:00:00', '2024-02-22 11:00:00', 'Dragon Park', 'Defense'),

(21, 21, '2024-02-25', '2024-02-25 08:00:00', '2024-02-25 10:00:00', 'Cobra Pit', 'Fitness'),
(22, 22, '2024-02-27', '2024-02-27 07:45:00', '2024-02-27 09:45:00', 'Sunrise Stadium', 'Pressing'),
(23, 23, '2024-03-01', '2024-03-01 08:00:00', '2024-03-01 09:30:00', 'Ninja Dome', 'Dribbling'),
(24, 24, '2024-03-03', '2024-03-03 09:00:00', '2024-03-03 11:00:00', 'Meteor Field', 'Passing'),
(25, 25, '2024-03-06', '2024-03-06 08:15:00', '2024-03-06 10:00:00', 'Spartan Ground', 'Tactics'),
(26, 26, '2024-03-08', '2024-03-08 07:30:00', '2024-03-08 09:30:00', 'Pirate Bay', 'Shooting'),
(27, 27, '2024-03-10', '2024-03-10 08:00:00', '2024-03-10 10:00:00', 'Solar Arena', 'Defense'),
(28, 28, '2024-03-12', '2024-03-12 09:00:00', '2024-03-12 11:00:00', 'Bear Field', 'Passing'),
(29, 29, '2024-03-14', '2024-03-14 08:00:00', '2024-03-14 10:00:00', 'Viper Stadium', 'Fitness'),
(30, 30, '2024-03-16', '2024-03-16 07:45:00', '2024-03-16 09:45:00', 'Titan Dome', 'Strategy'),

(31, 31, '2024-03-18', '2024-03-18 08:30:00', '2024-03-18 10:30:00', 'Glacier Arena', 'Passing'),
(32, 32, '2024-03-20', '2024-03-20 09:00:00', '2024-03-20 11:00:00', 'Dolphin Stadium', 'Dribbling'),
(33, 33, '2024-03-22', '2024-03-22 08:00:00', '2024-03-22 10:00:00', 'Steel Park', 'Defense'),
(34, 34, '2024-03-24', '2024-03-24 07:30:00', '2024-03-24 09:30:00', 'Cyber Arena', 'Shooting'),
(35, 35, '2024-03-26', '2024-03-26 08:00:00', '2024-03-26 10:00:00', 'Nova Stadium', 'Fitness');


create table injuries(
injuryid int primary key,
playerid int,
foreign key(playerid) references players(playerid),
injurytype varchar(20),
dateofinjury date,
ExpectedReturnDate date,
Status varchar(20)
);
 
INSERT INTO injuries (
    injuryid, playerid, injurytype, dateofinjury, ExpectedReturnDate, Status
) VALUES
(1, 1, 'Hamstring', '2024-01-05', '2024-01-20', 'Recovery'),
(2, 2, 'Ankle Sprain', '2024-01-12', '2024-02-02', 'Out'),
(3, 3, 'Knee Ligament', '2024-01-25', '2024-03-15', 'Rehab'),
(4, 4, 'Groin Strain', '2024-02-03', '2024-02-18', 'Recovery'),
(5, 5, 'Shoulder', '2024-02-10', '2024-03-01', 'Out'),
(6, 6, 'Back Pain', '2024-02-17', '2024-02-28', 'Recovery'),
(7, 7, 'Calf Strain', '2024-02-25', '2024-03-10', 'Rehab'),
(8, 8, 'Concussion', '2024-03-04', '2024-03-14', 'Medical Watch'),
(9, 9, 'Knee Sprain', '2024-03-12', '2024-04-05', 'Out'),
(10, 10, 'Thigh Injury', '2024-03-18', '2024-03-30', 'Recovery'),

(11, 11, 'Ankle Fracture', '2024-03-26', '2024-05-20', 'Rehab'),
(12, 12, 'Hamstring', '2024-04-02', '2024-04-16', 'Recovery'),
(13, 13, 'Shoulder Dislocation', '2024-04-11', '2024-05-02', 'Out'),
(14, 14, 'Wrist Injury', '2024-04-19', '2024-05-04', 'Recovery'),
(15, 15, 'Groin Strain', '2024-04-27', '2024-05-15', 'Recovery'),
(16, 16, 'Calf Tear', '2024-05-06', '2024-06-01', 'Rehab'),
(17, 17, 'Foot Injury', '2024-05-15', '2024-05-30', 'Medical Watch'),
(18, 18, 'Back Pain', '2024-05-21', '2024-06-05', 'Recovery'),
(19, 19, 'Knee Ligament', '2024-05-28', '2024-07-10', 'Rehab'),
(20, 20, 'Ankle Sprain', '2024-06-03', '2024-06-20', 'Recovery'),

(21, 21, 'Muscle Tear', '2024-06-11', '2024-07-01', 'Rehab'),
(22, 22, 'Hamstring', '2024-06-18', '2024-07-04', 'Recovery'),
(23, 23, 'Concussion', '2024-06-27', '2024-07-10', 'Medical Watch'),
(24, 24, 'Shoulder', '2024-07-05', '2024-07-22', 'Out'),
(25, 25, 'Ankle Sprain', '2024-07-12', '2024-07-28', 'Recovery'),
(26, 26, 'Groin Strain', '2024-07-19', '2024-08-05', 'Recovery'),
(27, 27, 'Calf Strain', '2024-07-26', '2024-08-12', 'Rehab'),
(28, 28, 'Knee Sprain', '2024-08-03', '2024-09-01', 'Out'),
(29, 29, 'Foot Injury', '2024-08-11', '2024-08-25', 'Recovery'),
(30, 30, 'Thigh Injury', '2024-08-18', '2024-09-02', 'Recovery'),

(31, 31, 'Back Pain', '2024-08-25', '2024-09-05', 'Recovery'),
(32, 32, 'Shoulder', '2024-09-02', '2024-09-22', 'Out'),
(33, 33, 'Hamstring', '2024-09-10', '2024-09-25', 'Recovery'),
(34, 34, 'Wrist Injury', '2024-09-17', '2024-09-30', 'Recovery'),
(35, 35, 'Calf Tear', '2024-09-25', '2024-10-20', 'Rehab');

drop  table sponsors;
create table sponsors(
sponsorid int primary key,
SponsorName varchar(20),
ContactPerson varchar(30),
ContactEmail varchar(30),
SponsorshipAmt int
);

INSERT INTO sponsors (
    sponsorid, SponsorName, ContactPerson, ContactEmail, SponsorshipAmt
) VALUES
(1, 'Nike', 'Arun Patel', 'arun.patel@nike.com', 500000),
(2, 'Adidas', 'Ravi Kumar', 'ravi.kumar@adidas.com', 450000),
(3, 'Puma', 'Sanjay Mehta', 'sanjay@puma.com', 300000),
(4, 'Honda', 'Priya Sharma', 'priya@honda.com', 350000),
(5, 'Tata Steel', 'Kiran Rao', 'kiran@tatasteel.com', 250000),
(6, 'Reliance', 'Amit Shah', 'amit@ril.com', 600000),
(7, 'CocaCola', 'Deepa Menon', 'deepa@coca.com', 400000),
(8, 'Pepsi', 'Arvind Mishra', 'arvind@pepsi.com', 380000),
(9, 'Samsung', 'Harish Singh', 'harish@samsung.com', 520000),
(10, 'LG', 'Meena Agarwal', 'meena@lg.com', 300000),

(11, 'Hyundai', 'Shruti Verma', 'shruti@hyundai.com', 420000),
(12, 'Vodafone', 'Naveen Rao', 'naveen@vodafone.com', 310000),
(13, 'Airtel', 'Tarun Nair', 'tarun@airtel.com', 330000),
(14, 'Jio', 'Varsha Iyer', 'varsha@jio.com', 470000),
(15, 'IBM', 'Rohan Das', 'rohan@ibm.com', 550000),
(16, 'Infosys', 'Leena Gupta', 'leena@infosys.com', 290000),
(17, 'Wipro', 'Dev Singh', 'dev@wipro.com', 270000),
(18, 'HP', 'Anita Reddy', 'anita@hp.com', 340000),
(19, 'Dell', 'Suresh Yadav', 'suresh@dell.com', 360000),
(20, 'RedBull', 'Vikram Jain', 'vikram@redbull.com', 600000),

(21, 'Toyota', 'Rekha Pillai', 'rekha@toyota.com', 480000),
(22, 'Sony', 'Arun Dev', 'arun@sony.com', 390000),
(23, 'Apple', 'Manoj Pai', 'manoj@apple.com', 750000),
(24, 'Microsoft', 'Sneha Rao', 'sneha@microsoft.com', 720000),
(25, 'Google', 'Vikas Jain', 'vikas@google.com', 680000),
(26, 'Facebook', 'Jai Prasad', 'jai@fb.com', 500000),
(27, 'Amazon', 'Rajesh Menon', 'rajesh@amazon.com', 620000),
(28, 'Flipkart', 'Harini Ravi', 'harini@flipkart.com', 410000),
(29, 'Paytm', 'Mohan Lal', 'mohan@paytm.com', 300000),
(30, 'Swiggy', 'Nisha Rao', 'nisha@swiggy.com', 260000),

(31, 'Zomato', 'Aditya Jain', 'aditya@zomato.com', 280000),
(32, 'Uber', 'Shilpa Reddy', 'shilpa@uber.com', 500000),
(33, 'Ola', 'Karthik Babu', 'karthik@ola.com', 320000),
(34, 'StarSports', 'Girish Pai', 'girish@starsports.com', 550000),
(35, 'Hotstar', 'Anusha Iyer', 'anusha@hotstar.com', 530000);


create table teamsponsorship(
sponsorid int primary key,
teamid int,
foreign key(teamid) references teams(teamid),
StartDate date,
EndDate date
);

INSERT INTO teamsponsorship (
    sponsorid, teamid, StartDate, EndDate
) VALUES
(1, 1, '2023-01-01', '2024-01-01'),
(2, 2, '2023-02-01', '2024-02-01'),
(3, 3, '2023-03-01', '2024-03-01'),
(4, 4, '2023-04-01', '2024-04-01'),
(5, 5, '2023-05-01', '2024-05-01'),
(6, 6, '2023-06-01', '2024-06-01'),
(7, 7, '2023-07-01', '2024-07-01'),
(8, 8, '2023-08-01', '2024-08-01'),
(9, 9, '2023-09-01', '2024-09-01'),
(10, 10, '2023-10-01', '2024-10-01'),

(11, 11, '2023-01-15', '2024-01-15'),
(12, 12, '2023-02-15', '2024-02-15'),
(13, 13, '2023-03-15', '2024-03-15'),
(14, 14, '2023-04-15', '2024-04-15'),
(15, 15, '2023-05-15', '2024-05-15'),
(16, 16, '2023-06-15', '2024-06-15'),
(17, 17, '2023-07-15', '2024-07-15'),
(18, 18, '2023-08-15', '2024-08-15'),
(19, 19, '2023-09-15', '2024-09-15'),
(20, 20, '2023-10-15', '2024-10-15'),

(21, 21, '2023-01-20', '2024-01-20'),
(22, 22, '2023-02-20', '2024-02-20'),
(23, 23, '2023-03-20', '2024-03-20'),
(24, 24, '2023-04-20', '2024-04-20'),
(25, 25, '2023-05-20', '2024-05-20'),
(26, 26, '2023-06-20', '2024-06-20'),
(27, 27, '2023-07-20', '2024-07-20'),
(28, 28, '2023-08-20', '2024-08-20'),
(29, 29, '2023-09-20', '2024-09-20'),
(30, 30, '2023-10-20', '2024-10-20'),

(31, 31, '2023-01-25', '2024-01-25'),
(32, 32, '2023-02-25', '2024-02-25'),
(33, 33, '2023-03-25', '2024-03-25'),
(34, 34, '2023-04-25', '2024-04-25'),
(35, 35, '2023-05-25', '2024-05-25');

drop table finanerecord;
create table financerecord(
recordid int primary key,
teamid int,
foreign key(teamid) references teams(teamid),
RecordDate date,
TransactionType varchar(20),
Amount int,
Description varchar(50)
);

INSERT INTO financerecord (
    recordid, teamid, RecordDate, TransactionType, Amount, Description
) VALUES
(1, 1, '2024-01-05', 'Income', 500000, 'Sponsorship from Nike'),
(2, 2, '2024-01-10', 'Expense', 120000, 'Player salary payout'),
(3, 3, '2024-01-12', 'Income', 300000, 'Match ticket sales'),
(4, 4, '2024-01-18', 'Expense', 45000, 'Training equipment purchase'),
(5, 5, '2024-01-22', 'Income', 200000, 'Broadcast revenue'),
(6, 6, '2024-01-25', 'Expense', 75000, 'Stadium maintenance'),
(7, 7, '2024-02-01', 'Income', 600000, 'New sponsorship deal'),
(8, 8, '2024-02-03', 'Expense', 50000, 'Medical staff payment'),
(9, 9, '2024-02-08', 'Income', 350000, 'Merchandise sales'),
(10, 10, '2024-02-14', 'Expense', 30000, 'Travel expenses'),

(11, 11, '2024-02-20', 'Income', 420000, 'Kit sponsorship'),
(12, 12, '2024-02-25', 'Expense', 95000, 'Youth academy funding'),
(13, 13, '2024-03-01', 'Expense', 110000, 'Player rehabilitation'),
(14, 14, '2024-03-05', 'Income', 275000, 'Matchday hospitality'),
(15, 15, '2024-03-09', 'Income', 150000, 'Fan club membership'),
(16, 16, '2024-03-11', 'Expense', 65000, 'Coaching staff salary'),
(17, 17, '2024-03-18', 'Income', 800000, 'Major sponsorship deal'),
(18, 18, '2024-03-22', 'Expense', 34000, 'Press conference setup'),
(19, 19, '2024-03-27', 'Income', 50000, 'Training ground rent'),
(20, 20, '2024-04-01', 'Expense', 130000, 'New player signing'),

(21, 21, '2024-04-04', 'Income', 280000, 'Stadium advertising'),
(22, 22, '2024-04-09', 'Expense', 48000, 'Team logistics'),
(23, 23, '2024-04-15', 'Income', 360000, 'Tournament bonus'),
(24, 24, '2024-04-18', 'Expense', 42000, 'Matchday operations'),
(25, 25, '2024-04-25', 'Income', 520000, 'VIP box sales'),
(26, 26, '2024-04-30', 'Expense', 70000, 'Fitness equipment'),
(27, 27, '2024-05-03', 'Income', 410000, 'Brand partnership'),
(28, 28, '2024-05-10', 'Expense', 55000, 'Player travel'),
(29, 29, '2024-05-16', 'Income', 470000, 'Licensing revenue'),
(30, 30, '2024-05-20', 'Expense', 90000, 'Sports science team'),

(31, 31, '2024-05-25', 'Income', 250000, 'Academy player sale'),
(32, 32, '2024-06-01', 'Expense', 31000, 'Uniform production'),
(33, 33, '2024-06-05', 'Income', 600000, 'League prize money'),
(34, 34, '2024-06-10', 'Expense', 125000, 'Player contract renewal'),
(35, 35, '2024-06-15', 'Income', 490000, 'Digital media rights');


#Query for scenarios

#1. select all players and their team names
SELECT P.fName, P.lName, T.teamname
FROM players P
JOIN teams T ON P.teamid = T.teamid;

	#select playerid from injuries where playerid not in(select injuryid from players);
	#Set foreign_key_checks=0;

#2. insert a new injury record
INSERT INTO Injuries (injuryid,playeriD, injurytype, dateofinjury, ExpectedReturnDate, Status)
VALUES (37,37, 'Hamstring Strain', '2025-10-20', '2025-11-15', 'Active');

#3. update a player's salary
 UPDATE players
SET salary = 1200000.00
WHERE playerid = 21;

#4. delete a past training session
DELETE FROM trainingsessions WHERE sessionid = 5;

#5. select all staff members whose role is 'Coach'
SELECT *FROM staff WHERE role = 'Coach';

#6. Count the number of players in each team
SELECT T.teamname, COUNT(P.playerid) AS TotalPlayers
FROM teams T
JOIN players P ON T.teamid = P.teamid
GROUP BY T.teamname;

#7. Find the average salary of players per position
 SELECT position, AVG(salary) AS AverageSalary FROM players GROUP BY position;
#8. List teams that have more than 2 staff members(Excluding the head coach)
SELECT T.teamname, COUNT(S.staffid) AS OtherStaffCount
FROM teams T
JOIN staff S ON T.teamid = S.teamid
WHERE S.role != 'Coach'
GROUP BY T.teamname
HAVING COUNT(S.staffid) > 2;

#9. Calculate the total amount of all active sponsorships
use project;
select * from sponsors;
select * from teamsponsorship ;
SELECT SUM(S.sponsorshipAmt) AS TotalSponsorshipValue
FROM sponsors S
JOIN teamsponsorship AS TS ON S.sponsorid = TS.sponsorid
WHERE TS.enddate >= CURDATE();

#10. Find the total number of goals scored in each match
SELECT matchid, COUNT(eventid) AS TotalGoals
FROM matchevents
WHERE eventtype = 'Goal'
GROUP BY matchid;

#11. Identity the player with the highest salary
SELECT fname, lname, salary FROM players ORDER BY salary DESC LIMIT 1;

#12. Calculate the total income and total expense for a specific team(Teamid=1)
SELECT
    SUM(CASE WHEN transactiontype = 'Income' THEN amt ELSE 0 END) AS TotalIncome,
    SUM(CASE WHEN transactiontype = 'Expense' THEN amt ELSE 0 END) AS TotalExpense
FROM financialrecords
WHERE teamid = 1;

#13. Count the number of different injury types recorded
SELECT injurytype, COUNT(injuryid) AS Frequency
FROM injuries
GROUP BY injurytype
ORDER BY Frequency DESC;
#14. Find the number of matches hosted at each stadium
SELECT stadium, COUNT(matchid) AS MatchesPlayed
FROM matches
GROUP BY stadium;
#15. Determine the most common event type(Goal,Card,Sub)
SELECT eventtype, COUNT(eventid) AS EventCount
FROM matchevents
GROUP BY eventtype
ORDER BY EventCount DESC
LIMIT 1;
#16. List all players who have a contract expiring in the next 6 months
select * from players;

SELECT fname, lname, contractenddate
FROM players
WHERE contractenddate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 6 MONTH);
#17. Find all players who played in a match where they got a "yellow card"
SELECT DISTINCT P.fname, P.lname
FROM Players P
JOIN matchevents ME ON P.playerid = ME.playerid 
WHERE ME.eventtype = 'Yellow Card';
#18. List all upcoming training sessions for a specific team(Teamid=2)
SELECT sessiondate, starttime, location, focusarea
FROM trainingsessions
WHERE teamid = 2 AND sessiondate >= CURDATE()
ORDER BY sessiondate ;
#19. Retrive the match result where team A (Teamid=1) was the home team
select * from matches;
select * from teams;

SELECT M.matchdate, T_Away.teamname AS AwayTeam, M.result
FROM matches M
JOIN teams AS T_Away ON M.awayteamid = T_Away.teamid
WHERE M.hometeamid = 1;

#20. Find staff members who are NOT assigned as a main coach for any team
SELECT S.fname, S.lname, Srole
FROM staff S
LEFT JOIN teams T ON S.staffid = T.coachid
WHERE T.teamid IS NULL AND S.role = 'Coach';
#21. Identify players who are currently injured and their expected return date
SELECT P.fname, P.lname, I.injurytype, I.expectedreturndate
FROM players P
JOIN injuries I ON P.playerid = I.playerid
WHERE I.status = 'Active'
ORDER BY I.expectedreturndate;
#22.  Get the details of all matches played in 'The National Cup' competition:
SELECT *FROM matches WHERE competitionname = 'The National Cup';
#23. List all sponsors currently sponsoring Team A (TeamID = 1):
SELECT S.sponsorname, TS.startdate, TS.enddate
FROM sponsors S
JOIN teamsponsorships TS ON S.sponsorid = TS.sponsorid
WHERE TS.teamid = 1 AND TS.enddate >= CURDATE();
#24. Find all players born before the year 2000:
SELECT fname, lname, dateofbirth
FROM players
WHERE dateofbirth < '2000-01-01';
#25. Retrieve the full name of the coach for a specific team (TeamID = 3):
SELECT S.fname, S.lname
FROM teams T
JOIN staff S ON T.coachid = S.staffid
WHERE T.teamid = 3;
#26. Find the names of players who have scored at least one goal:
SELECT fname, lname
FROM players
WHERE playerid IN (
    SELECT DISTINCT playerid
    FROM matchevents
    WHERE eventtype = 'Goal'
);
#27. Identify teams that have had a financial expense greater than $50,000:
SELECT teamname
FROM teams
WHERE teamid IN (
    SELECT teamid
    FROM financialrecords
    WHERE transactiontype = 'Expense' AND amt > 50000
);
#28. Find the names of players who have been injured AND have scored a goal:
select P.fname, P.lname,I.playerid,ME.eventtype from players as P  join injuries as I on P.playerid=I.playerid 
join matchevents as ME on ME.playerid=P.playerid where eventtype='Goal';

select * from matchevents;

/*SELECT fname, lname FROM players WHERE playerid IN (SELECT playerid FROM injuries) 
INTERSECT SELECT fname, lname FROM players 
WHERE playerid IN (SELECT playerid FROM matchevents WHERE eventtype = 'Goal');*/
#29.Find the match with the earliest date:
SELECT * FROM matches WHERE matchdate = (SELECT MIN(matchdate) FROM matches);
#30. List players whose salary is above the average salary of all players:
SELECT fname, lname, salary
FROM players WHERE salary > (SELECT AVG(salary) FROM players);

#Store Procedure