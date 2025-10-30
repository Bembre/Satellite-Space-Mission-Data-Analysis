create database space_project;
use space_project;

-- Agencies Table
CREATE TABLE Agencies(agency_id INT PRIMARY KEY,name VARCHAR(50),country VARCHAR(50),founded_year INT);
INSERT INTO Agencies(agency_id, name, country, founded_year) VALUES 
(1,'NASA','USA',1958),
(2,'ESA','EU',1975),
(3,'ISRO','India',1969),
(4,'Roscosmos','Russia',1992),
(5,'CNSA','China',1993),
(6,'JAXA','Japan',1969),
(7,'CSA','Canada',1989),
(8,'DLR','Germany',1969),
(9,'UKSA','UK',1985),
(10,'AEB','Brazil',1994),
(11,'SpaceX','USA',2002),
(12,'Blue Origin','USA',2000),
(13,'Rocket Lab','New Zealand',2006),
(14,'Virgin Galactic','USA',2004),
(15,'Northrop Grumman','USA',1939),
(16,'Sierra Nevada','USA',2002),
(17,'Lockheed Martin','USA',1995),
(18,'Boeing','USA',1916),
(19,'North American Aviation','USA',1928),
(20,'Orbital Sciences','USA',1982),
(21,'Mitsubishi Heavy Industries','Japan',1884),
(22,'Thales Alenia Space','France',2007),
(23,'Arianespace','France',1980),
(24,'Avio','Italy',1908),
(25,'RUAG Space','Switzerland',1999),
(26,'Telespazio','Italy',1961),
(27,'SSL','USA',1965),
(28,'L3Harris','USA',2019),
(29,'Mazagon Dock','India',1934),
(30,'Hughes Network Systems','USA',1985),
(31,'Airbus Defence','EU',2000),
(32,'Comtech','USA',1960),
(33,'Maxar','Canada',1969),
(34,'Rocketdyne','USA',1955),
(35,'ULA','USA',2006),
(36,'Astra','USA',2016),
(37,'Firefly Aerospace','USA',2014),
(38,'Momentus','USA',2017),
(39,'Relativity Space','USA',2015),
(40,'Made In Space','USA',2010),
(41,'Planet Labs','USA',2010),
(42,'OneWeb','UK',2012),
(43,'Spire Global','USA',2012),
(44,'ICEYE','Finland',2014),
(45,'Satellogic','Argentina',2010),
(46,'Capella Space','USA',2016),
(47,'LeoLabs','USA',2016),
(48,'Rocket Lab Europe','EU',2018),
(49,'Swarm Technologies','USA',2016),
(50,'Redwire','USA',2020);

-- Missions Table
CREATE TABLE Missions(mission_id INT PRIMARY KEY,agency_id INT,name VARCHAR(50),start_date DATE,end_date DATE,cost DECIMAL(10,2),success_status VARCHAR(20),FOREIGN KEY (agency_id) REFERENCES Agencies(agency_id));
INSERT INTO Missions (mission_id, agency_id, name, start_date, end_date, cost, success_status) VALUES
(1,1,'Hubble Telescope','1990-04-24','2023-12-31',2500.00,'Success'),
(2,2,'GOCE','2009-03-17','2013-11-11',100.50,'Success'),
(3,3,'Chandrayaan-1','2008-10-22','2009-08-31',80.00,'Success'),
(4,4,'Soyuz MS-10','2018-10-11','2018-10-11',150.00,'Failed'),
(5,5,'Tianwen-1','2020-07-23',NULL,200.00,'Ongoing'),
(6,6,'Hayabusa2','2014-12-03','2020-12-06',180.00,'Success'),
(7,7,'Radarsat Constellation','2019-06-12',NULL,120.00,'Ongoing'),
(8,8,'TerraSAR-X','2007-06-15',NULL,110.00,'Success'),
(9,9,'OneWeb Batch-1','2019-02-27',NULL,90.00,'Ongoing'),
(10,10,'Amazonas-1','2014-09-28',NULL,95.00,'Success'),
(11,11,'Starlink Batch-1','2019-05-24',NULL,250.00,'Ongoing'),
(12,12,'New Shepard Test','2015-11-23','2015-11-23',5.00,'Success'),
(13,13,'Electron Test Flight','2017-05-21','2017-05-21',8.00,'Success'),
(14,14,'Unity 22','2021-07-11','2021-07-11',10.00,'Success'),
(15,15,'NG-15 Cargo Resupply','2020-02-20',NULL,75.00,'Ongoing'),
(16,16,'Dream Chaser Demo','2022-12-01','2022-12-01',20.00,'Success'),
(17,17,'OSIRIS-REx','2016-09-08','2023-05-24',500.00,'Success'),
(18,18,'Starliner Orbital Test','2019-12-20','2019-12-20',90.00,'Failed'),
(19,19,'X-15 Test','1960-06-08','1968-10-24',25.00,'Success'),
(20,20,'Cygnus CRS-1','2013-09-18','2013-09-18',30.00,'Success'),
(21,21,'H-IIA F17','2015-11-19','2015-11-19',60.00,'Success'),
(22,22,'Cosmos-SkyMed','2007-06-08','2008-12-31',70.00,'Success'),
(23,23,'Ariane 5 ECA Flight','2014-07-05','2014-07-05',80.00,'Success'),
(24,24,'Vega VV01','2012-02-13','2012-02-13',50.00,'Success'),
(25,25,'PRISMA','2010-06-15','2010-07-01',45.00,'Success'),
(26,26,'COSMO-SkyMed Second','2010-06-08','2011-06-08',55.00,'Success'),
(27,27,'SSL 1300 Test','2012-08-25','2012-09-01',30.00,'Success'),
(28,28,'L3Harris GeoComm','2020-03-15',NULL,60.00,'Ongoing'),
(29,29,'INS Vikram Launch Support','2021-08-10',NULL,40.00,'Ongoing'),
(30,30,'Hughes 702 Satellite','2016-11-12','2016-12-12',85.00,'Success'),
(31,31,'Airbus OneSat Demo','2018-02-28','2018-03-15',70.00,'Success'),
(32,32,'Comtech GPS Support','2015-04-20','2015-05-20',25.00,'Success'),
(33,33,'Maxar WorldView Launch','2019-03-01',NULL,95.00,'Ongoing'),
(34,34,'Rocketdyne Engine Test','2017-06-11','2017-06-25',15.00,'Success'),
(35,35,'ULA Atlas V Demo','2018-12-12','2018-12-12',100.00,'Success'),
(36,36,'Astra Rocket Test','2020-09-20','2020-09-20',12.00,'Success'),
(37,37,'Firefly Alpha Test','2021-01-15','2021-01-15',8.00,'Success'),
(38,38,'Momentus Vigoride Test','2021-05-05','2021-05-05',10.00,'Success'),
(39,39,'Terran 1 Test Flight','2022-03-10','2022-03-10',18.00,'Success'),
(40,40,'Made In Space Archinaut','2019-08-30','2020-02-15',40.00,'Success'),
(41,41,'Planet Labs Dove Launch','2018-12-01',NULL,35.00,'Ongoing'),
(42,42,'OneWeb Batch-2','2020-01-07',NULL,80.00,'Ongoing'),
(43,43,'Spire Global Lemur','2017-06-20','2017-07-05',15.00,'Success'),
(44,44,'ICEYE X1','2018-01-05','2018-01-05',12.00,'Success'),
(45,45,'Satellogic Aleph-1','2018-05-15','2018-05-30',18.00,'Success'),
(46,46,'Capella Space Test','2020-03-21','2020-04-01',10.00,'Success'),
(47,47,'LeoLabs Sensor Deployment','2019-07-11','2019-07-20',8.00,'Success'),
(48,48,'Rocket Lab Europe Test','2021-02-15','2021-02-28',9.00,'Success'),
(49,49,'Swarm Technologies Demo','2020-08-10','2020-08-20',7.00,'Success'),
(50,50,'Redwire Test Mission','2023-01-01',NULL,50.00,'Ongoing');

-- Satellite Table
CREATE TABLE Satellites(satellite_id INT PRIMARY KEY,mission_id INT,name VARCHAR(50),orbit_type VARCHAR(20),launch_vehicle VARCHAR(50),fuel_capacity DECIMAL(5,2),FOREIGN KEY (mission_id) REFERENCES Missions(mission_id));
INSERT INTO Satellites (satellite_id, mission_id, name, orbit_type, launch_vehicle, fuel_capacity) VALUES
(1,1,'HST','LEO','Space Shuttle',100.00),
(2,2,'GOCE Satellite','LEO','Rockot',50.00),
(3,3,'Chandrayaan-1 Orbiter','MEO','PSLV',70.00),
(4,4,'JWST','L2','Ariane 5',200.00),
(5,5,'Soyuz MS-10 Capsule','LEO','Soyuz',40.00),
(6,6,'Tianwen-1 Orbiter','MEO','Long March 5',150.00),
(7,7,'Hayabusa2','HEO','H-IIA',120.00),
(8,8,'Radarsat Constellation-1','LEO','Falcon 9',60.00),
(9,9,'TerraSAR-X','LEO','Rockot',55.00),
(10,10,'Amazonas-1','GEO','Ariane 5',80.00),
(11,11,'Starlink-101','LEO','Falcon 9',50.00),
(12,12,'New Shepard Capsule','Suborbital','New Shepard',20.00),
(13,13,'Electron Test Sat','LEO','Electron',15.00),
(14,14,'Unity 22 Spaceplane','Suborbital','VSS Unity',10.00),
(15,15,'NG-15 Cargo Module','LEO','Antares',70.00),
(16,16,'Dream Chaser','LEO','Atlas V',65.00),
(17,17,'OSIRIS-REx','HEO','Atlas V',120.00),
(18,18,'Starliner Capsule','LEO','Atlas V',80.00),
(19,19,'X-15 Rocketplane','Suborbital','X-15',25.00),
(20,20,'Cygnus CRS-1','LEO','Antares',55.00),
(21,21,'H-IIA F17 Satellite','LEO','H-IIA',90.00),
(22,22,'Cosmos-SkyMed 2','LEO','Soyuz',75.00),
(23,23,'Ariane 5 ECA Sat','GTO','Ariane 5',110.00),
(24,24,'Vega VV01 Payload','LEO','Vega',60.00),
(25,25,'PRISMA Sat','LEO','Rockot',40.00),
(26,26,'COSMO-SkyMed 3','LEO','Soyuz',75.00),
(27,27,'SSL 1300 Test Sat','GEO','Atlas V',100.00),
(28,28,'L3Harris GeoComm','GEO','Falcon 9',85.00),
(29,29,'INS Vikram Support Sat','LEO','PSLV',50.00),
(30,30,'Hughes 702 Satellite','GEO','Ariane 5',90.00),
(31,31,'Airbus OneSat','LEO','Vega',60.00),
(32,32,'Comtech GPS Support Sat','LEO','Atlas V',55.00),
(33,33,'Maxar WorldView','LEO','Falcon 9',70.00),
(34,34,'Rocketdyne Engine Test Sat','LEO','Atlas V',45.00),
(35,35,'ULA Atlas V Demo Sat','GTO','Atlas V',100.00),
(36,36,'Astra Rocket Test Sat','LEO','Astra',15.00),
(37,37,'Firefly Alpha Test Sat','LEO','Firefly Alpha',12.00),
(38,38,'Momentus Vigoride','LEO','Falcon 9','20.00'),
(39,39,'Relativity Terran 1 Sat','LEO','Terran 1','18.00'),
(40,40,'Archinaut Space Module','LEO','Falcon 9','80.00'),
(41,41,'Planet Labs Dove','LEO','Falcon 9','12.00'),
(42,42,'OneWeb Sat Batch2','LEO','Soyuz','50.00'),
(43,43,'Spire Global Lemur','LEO','Falcon 9','10.00'),
(44,44,'ICEYE X1','LEO','Dnepr','8.00'),
(45,45,'Satellogic Aleph-1','LEO','Falcon 9','15.00'),
(46,46,'Capella Space Sat','LEO','Falcon 9','10.00'),
(47,47,'LeoLabs Sensor','LEO','Falcon 9','5.00'),
(48,48,'Rocket Lab Europe Test Sat','LEO','Electron','8.00'),
(49,49,'Swarm Technologies Demo Sat','LEO','Falcon 9','7.00'),
(50,50,'Redwire Test Sat','LEO','Electron','12.00');

--Telemetry Table
CREATE TABLE Telemetry(telemetry_id INT PRIMARY KEY,satellite_id INT,timestamp DATETIME,altitude_km DECIMAL(7,2),velocity_kms DECIMAL(5,2),temperature_c DECIMAL(5,2),battery_level_percent DECIMAL(5,2),FOREIGN KEY (satellite_id) REFERENCES Satellites(satellite_id));
INSERT INTO Telemetry (telemetry_id, satellite_id, timestamp, altitude_km, velocity_kms, temperature_c, battery_level_percent) VALUES
(1,1,'2025-01-01 10:00:00',570.00,7.50,25.00,95.00),
(2,2,'2025-01-01 10:05:00',270.00,7.80,20.00,45.00),
(3,3,'2025-01-01 10:10:00',2000.00,3.50,-5.00,80.00),
(4,4,'2025-01-01 10:15:00',1500000.00,1.50,-150.00,100.00),
(5,5,'2025-01-01 10:20:00',400.00,7.70,22.00,60.00),
(6,6,'2025-01-01 10:25:00',350.00,7.60,18.00,70.00),
(7,7,'2025-01-01 10:30:00',800.00,4.50,10.00,85.00),
(8,8,'2025-01-01 10:35:00',500.00,7.55,21.00,90.00),
(9,9,'2025-01-01 10:40:00',600.00,7.65,23.00,75.00),
(10,10,'2025-01-01 10:45:00',36000.00,3.07,15.00,95.00),
(11,11,'2025-01-01 10:50:00',550.00,7.50,24.00,85.00),
(12,12,'2025-01-01 10:55:00',100.00,1.00,35.00,100.00),
(13,13,'2025-01-01 11:00:00',400.00,7.40,20.00,60.00),
(14,14,'2025-01-01 11:05:00',110.00,0.90,30.00,95.00),
(15,15,'2025-01-01 11:10:00',410.00,7.65,19.00,70.00),
(16,16,'2025-01-01 11:15:00',420.00,7.60,21.00,75.00),
(17,17,'2025-01-01 11:20:00',700.00,4.00,5.00,90.00),
(18,18,'2025-01-01 11:25:00',390.00,7.55,18.00,80.00),
(19,19,'2025-01-01 11:30:00',50.00,2.00,40.00,95.00),
(20,20,'2025-01-01 11:35:00',430.00,7.70,22.00,85.00),
(21,21,'2025-01-01 11:40:00',800.00,4.20,12.00,90.00),
(22,22,'2025-01-01 11:45:00',420.00,7.60,20.00,75.00),
(23,23,'2025-01-01 11:50:00',35786.00,3.08,25.00,95.00),
(24,24,'2025-01-01 11:55:00',410.00,7.55,21.00,80.00),
(25,25,'2025-01-01 12:00:00',415.00,7.60,19.00,85.00),
(26,26,'2025-01-01 12:05:00',425.00,7.65,22.00,80.00),
(27,27,'2025-01-01 12:10:00',36000.00,3.07,28.00,90.00),
(28,28,'2025-01-01 12:15:00',35780.00,3.07,27.00,88.00),
(29,29,'2025-01-01 12:20:00',430.00,7.65,21.00,82.00),
(30,30,'2025-01-01 12:25:00',36000.00,3.07,26.00,90.00),
(31,31,'2025-01-01 12:30:00',400.00,7.50,20.00,75.00),
(32,32,'2025-01-01 12:35:00',420.00,7.60,19.00,80.00),
(33,33,'2025-01-01 12:40:00',550.00,7.50,23.00,90.00),
(34,34,'2025-01-01 12:45:00',410.00,7.45,21.00,78.00),
(35,35,'2025-01-01 12:50:00',35786.00,3.08,24.00,95.00),
(36,36,'2025-01-01 12:55:00',420.00,7.55,20.00,85.00),
(37,37,'2025-01-01 13:00:00',430.00,7.60,22.00,88.00),
(38,38,'2025-01-01 13:05:00',450.00,7.70,19.00,90.00),
(39,39,'2025-01-01 13:10:00',460.00,7.75,21.00,85.00),
(40,40,'2025-01-01 13:15:00',470.00,7.80,20.00,92.00),
(41,41,'2025-01-01 13:20:00',500.00,7.50,23.00,88.00),
(42,42,'2025-01-01 13:25:00',550.00,7.55,24.00,85.00),
(43,43,'2025-01-01 13:30:00',410.00,7.60,21.00,90.00),
(44,44,'2025-01-01 13:35:00',420.00,7.65,20.00,80.00),
(45,45,'2025-01-01 13:40:00',430.00,7.70,22.00,85.00),
(46,46,'2025-01-01 13:45:00',440.00,7.75,19.00,88.00),
(47,47,'2025-01-01 13:50:00',450.00,7.80,21.00,90.00),
(48,48,'2025-01-01 13:55:00',460.00,7.85,20.00,85.00),
(49,49,'2025-01-01 14:00:00',470.00,7.90,23.00,92.00),
(50,50,'2025-01-01 14:05:00',480.00,7.95,22.00,88.00);

-- List all agencies with their name and country.
select name, country from agencies;

-- Show all missions with their name and start_date.
select name,start_date from missions;

-- Display all satellites with their orbit type and fuel capacity.
select orbit_type, fuel_capacity from satellites;

-- Retrieve telemetry data for satellite_id = 1.
select * from telemetry where satellite_id =1;

-- List missions that are currently ongoing (end_date IS NULL).
select * from missions where end_date is null;

-- Show satellites with fuel capacity greater than 100.
select * from satellites where fuel_capacity > 100;

-- List telemetry entries where battery_level_percent < 50.
select * from telemetry where battery_level_percent < 50;

-- Find agencies founded before the year 1980.
select * from agencies where founded_year<1980;

-- Show satellites in GEO orbit.
select * from satellites where orbit_type = 'GEO';

-- Display telemetry records where temperature_c < 0.
select * from telemetry where temperature_c<0;

-- List all missions with success_status = 'Failed'.
select * from missions where success_status = 'Failed';

-- Retrieve satellite names launched by 'Falcon 9'.
select name from satellites where launch_vehicle='falcon 9';

-- Show missions with cost greater than 100.
select * from missions where cost>100;

-- List all telemetry timestamps for satellite_id = 10.
select timestamp from telemetry where satellite_id=10;

-- Retrieve agency names starting with 'S'.
select * from agencies where name like 'S%';

-- Count total missions per agency.
select count(*) from missions group by agency_id;

-- Count satellites per orbit_type.
select count(*) from satellites group by orbit_type;

-- Calculate average fuel capacity for satellites.
select avg(fuel_capacity) from satellites;

-- Find the maximum cost of missions per agency.
select max(cost),agency_id from missions group by agency_id;

-- Calculate total cost of all missions.
select sum(cost) from missions;

-- Average battery_level_percent per satellite.
select satellite_id, avg(battery_level_percent) as avg_battery from telemetry group by satellite_id;

-- Count telemetry entries per satellite.
select *,count(*) from telemetry group by satellite_id;

-- Maximum altitude per satellite.
select *,max(altitude_km) from telemetry group by satellite_id;

-- Minimum temperature recorded per satellite.
select *,min(temperature_c) from telemetry group by satellite_id;

-- Total number of ongoing missions.
select count(*) from missions where end_date is null;

-- List agencies ordered by founded_year ascending.
select * from agencies order by founded_year;

-- Show top 5 most expensive missions.
select * from missions order by cost desc limit 5;

-- Satellites ordered by fuel_capacity descending.
select * from satellites order by fuel_capacity desc;

-- Telemetry entries ordered by timestamp descending.
select * from telemetry order by timestamp desc;

-- Top 3 satellites with highest battery_level_percent.
select * from telemetry order by battery_level_percent desc limit 3;

-- List all satellites with their mission names.
select s.satellite_id,s.mission_id,m.name as mission_name,s.name,s.orbit_type,s.launch_vehicle,s.fuel_capacity from satellites as s left join missions as m on m.mission_id = s.mission_id;

-- List all missions with the agency name.
select m.mission_id,m.agency_id,a.name as agencies_name,m.name as mission_name, m.start_date,m.end_date,m.cost,m.success_status from missions as m left join agencies as a on a.agency_id = m.agency_id;

-- Show telemetry entries with satellite name.
select t.telemetry_id,t.satellite_id,s.name as satellite_name from telemetry as t left join satellites as s on s.satellite_id=t.satellite_id;

-- List satellites with mission name and agency name.
select * from satellites as s
left join missions as m on s.mission_id = m.mission_id
left join agencies as a on m.agency_id = a.agency_id;

-- Show missions and the number of satellites in each.
select *,count(satellites.mission_id) from missions left join satellites on missions.mission_id = satellites.mission_id group by missions.mission_id;

-- Retrieve agencies with total mission cost per agency.
select *,sum(missions.cost) from agencies left join missions on agencies.agency_id=missions.agency_id group by agencies.agency_id;

-- Show satellites with telemetry where battery < 50.
select * from satellites left join telemetry on satellites.satellite_id=telemetry.satellite_id where battery_level_percent<50;

-- List telemetry with mission name and agency name.
select * from telemetry
left join satellites on telemetry.satellite_id = satellites.satellite_id
left join missions on satellites.mission_id = missions.mission_id
left join agencies on missions.agency_id = agencies.agency_id;

-- Find satellites launched by agencies from 'USA'.
select * from satellites
left join missions on satellites.mission_id=missions.mission_id
left join agencies on missions.agency_id = agencies.agency_id where agencies.country ='USA';

-- List missions with satellites in LEO orbit.
select * from missions
left join satellites on missions.mission_id = satellites.mission_id where orbit_type='leo';

-- Find missions with duration (end_date - start_date) in days.
select *,datediff(end_date,start_date) as duration from missions;

-- List satellites with fuel capacity < 50% of maximum fuel capacity.
select * from (select *,(0.5*max(fuel_capacity) over()) as per from satellites) a where fuel_capacity<a.per;

-- Average velocity per orbit_type from telemetry.
select *,avg(telemetry.velocity_kms) from telemetry left join satellites on telemetry.satellite_id=satellites.satellite_id group by orbit_type;

-- Find satellites with maximum altitude per orbit_type.
select *,max(telemetry.altitude_km) from telemetry left join satellites on telemetry.satellite_id=satellites.satellite_id group by orbit_type;

-- List agencies with the highest number of ongoing missions.
select *,count(missions.mission_id) as count_m from agencies
left join missions on agencies.agency_id = missions.agency_id
group by mission_id having count_m>=1;

-- Show telemetry where altitude > 500 km and battery < 50%.
select * from telemetry where altitude_km>500 and battery_level_percent<50;

-- Rank missions by cost using ORDER BY cost DESC.
select *,rank() over(order by cost desc) from missions;

-- Find the average mission duration per agency.
select *,avg(datediff(end_date,start_date)) over(partition by agency_id) as avg_d from missions; 

-- Identify missions that have more than 1 satellite in LEO orbit.
select *,count(satellites.mission_id) over(partition by satellites.mission_id) as count_m from missions
left join satellites on missions.mission_id = satellites.mission_id where orbit_type='leo';